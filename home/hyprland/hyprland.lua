hl.monitor({
    output = "Virtual-1",
    mode = "1920x1080@60",
    position = "0x0",
    scale = 1,
})

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
    },
})

hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("ghostty"))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + M", hl.dsp.exit())

hl.bind("SUPER + D", hl.dsp.exec_cmd("fuzzel"))

