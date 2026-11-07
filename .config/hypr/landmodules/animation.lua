hl.curve("springy", {type = "bezier", points = {{0.22, 1.35}, {0.36, 1}}})
hl.curve("easeOutQuint", {type = "bezier", points = {{0.23, 1}, {0.32, 1}}})
hl.curve("linear", {type = "bezier", points = {{0, 0}, {1, 1}}})

hl.animation({leaf = "windows", enabled = true, speed = 4.95, bezier = "springy", style = "slide"})
hl.animation({leaf = "workspaces", enabled = true, speed = 2.15, bezier = "easeOutQuint", style = "slide"})

hl.animation({leaf = "layers", enabled = true, speed = 2.00, bezier = "easeOutQuint", style = "popin 90%"})
hl.animation({leaf = "layersOut", enabled = true, speed = 0.1, bezier = "linear"})

hl.animation({leaf = "fadeLayersIn", enabled = false})
hl.animation({leaf = "fadeLayersOut", enabled = false})
