local get_hovered = ya.sync(function()
  local hovered = cx.active.current.hovered
  if not hovered then return nil end
  return {
    path = tostring(hovered.url),
    name = hovered.name,
    is_dir = hovered.cha.is_dir,
    length = hovered.cha.len,
  }
end)

local function run(command, ...)
  local status = Command(command):arg({ ... }):status()
  return status and status.success
end

return {
  entry = function()
    local hovered = get_hovered()
    if not hovered then return end

    local initial_value = hovered.name
    if hovered.is_dir then
      initial_value = hovered.name .. "/"
    end

    local value, event = ya.input {
      title = "Rename (add / for folder, remove / for file):",
      value = initial_value,
      pos = {
        "top-center",
        y = 3,
        w = 50
      },
    }
    if event ~= 1 or not value or value == "" or value == initial_value then return end

    local parent = hovered.path:match("^(.*)/[^/]*$") or "."

    if value:sub(-1) == "/" then
      local name = value:gsub("/+$", "")
      if name == "" then return end
      local target = parent .. "/" .. name

      if hovered.is_dir then
        if name == hovered.name then return end
        if not run("mv", "-n", "--", hovered.path, target) then
          return ya.notify {
            title = "smart-rename",
            content = "Rename failed",
            timeout = 5,
            level = "error",
          }
        end
      else
        if hovered.length ~= 0 then
          return ya.notify {
            title = "smart-rename",
            content = "File isn't empty; not converting to a folder",
            timeout = 5,
            level = "error",
          }
        end
        if not (run("rm", "--", hovered.path) and run("mkdir", "--", target)) then
          return ya.notify {
            title = "smart-rename",
            content = "Could not convert file to folder",
            timeout = 5,
            level = "error",
          }
        end
      end
      ya.emit("reveal", { target })
    else
      local target = parent .. "/" .. value

      if hovered.is_dir then
        if value ~= hovered.name and run("test", "-e", target) then
          return ya.notify {
            title = "smart-rename",
            content = "Target already exists",
            timeout = 5,
            level = "error",
          }
        end
        if not run("rmdir", "--", hovered.path) then
          return ya.notify {
            title = "smart-rename",
            content = "Folder isn't empty; not converting to a file",
            timeout = 5,
            level = "error",
          }
        end
        if not run("touch", "--", target) then
          return ya.notify {
            title = "smart-rename",
            content = "Could not create file",
            timeout = 5,
            level = "error",
          }
        end
      elseif not run("mv", "-n", "--", hovered.path, target) then
        return ya.notify {
          title = "smart-rename",
          content = "Rename failed",
          timeout = 5,
          level = "error",
        }
      end
      ya.emit("reveal", { target })
    end
  end,
}
