hl.curve("snap", {type = "bezier", points = {{0.16, 1}, {0.3, 1}}})
hl.curve("easy", {type = "spring", mass = 1, stiffness = 420, damping = 36})

hl.animation({leaf = "global", enabled = true, speed = 10, bezier = "default"})

 hl.animation({leaf = "windows", enabled = true, speed = 3, spring = "easy"})
  hl.animation({leaf = "windowsIn", enabled = true, speed = 3, spring = "easy", style = "slide"})
  hl.animation({leaf = "windowsOut", enabled = true, speed = 2, bezier = "snap", style = "slide"})
  hl.animation({leaf = "windowsMove", enabled = true, speed = 3, bezier = "snap"})

 hl.animation({leaf = "layers", enabled = true, speed = 2.5, bezier = "snap"})
  hl.animation({leaf = "layersIn", enabled = true, speed = 3, bezier = "snap", style = "popin 90%"})
  hl.animation({leaf = "layersOut", enabled = true, speed = 2, bezier = "snap", style = "popin 90%"})

 hl.animation({leaf = "workspaces", enabled = true, speed = 3.5, bezier = "snap", style = "slide"})
  hl.animation({leaf = "workspacesIn", enabled = true, speed = 3.5, bezier = "snap", style = "slide"})
  hl.animation({leaf = "workspacesOut", enabled = true, speed = 3.5, bezier = "snap", style = "slide"})

 hl.animation({leaf = "fade", enabled = true, speed = 3, bezier = "snap"})
   hl.animation({leaf = "fadeLayersIn", enabled = true, speed = 3, bezier = "snap"})
   hl.animation({leaf = "fadeLayersOut", enabled = true, speed = 3, bezier = "snap"})
