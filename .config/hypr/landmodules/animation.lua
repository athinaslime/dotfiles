hl.curve("springy", {type = "bezier", points = {{0.22, 1.35}, {0.36, 1}}})

hl.animation({leaf = "windows", enabled = true, speed = 4.95, bezier = "springy", style = "slide"})
