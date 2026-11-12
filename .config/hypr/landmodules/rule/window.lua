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

hl.window_rule({
  name = "center-floating",
  match = {
    float = true
  },

  center = true,
})
