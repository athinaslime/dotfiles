hl.window_rule({
  name = "fix-xwayland-drags",
  match = {
    class = "^$",
    title = "^$",
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },

  no_focus = true
})


hl.window_rule({
  name  = "suppress-maximize-events",
  match = {
    class = ".*"
  },

  suppress_event = "maximize"
})

hl.window_rule({
  name = "picture-in-picture",
  match = {
    title = "Picture-in-Picture"
  },

  float = true,
  pin = true,
  keep_aspect_ratio = true,
  border_size = 0
})

hl.layer_rule({
  name = "slurp-no-anim",
  match = {
    namespace = "selection"
  },

  no_anim = true
})

hl.window_rule({
  name = "center-floating",
  match = {
    float = true
  },

  center = true,
})

for i = 1, 5 do
  hl.workspace_rule({
    workspace = i,
    monitor = "DP-1",
    default = true
  })
end

for i = 6, 10 do
  hl.workspace_rule({
    workspace = i,
    monitor = "HDMI-A-2",
    default = true
  })
end
