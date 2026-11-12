hl.layer_rule({
  name = "slurp-no-anim",
  match = {
    namespace = "selection"
  },

  no_anim = true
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
