
-- ==========================================
-- TOKYO NIGHT THEME
-- ==========================================

hl.config({

    -- Window spacing and borders
    general = {
        gaps_in = 5,
        gaps_out = 10,

        border_size = 2,

        -- Tokyo Night colors
        ["col.active_border"] = "#7aa2f7",
        ["col.inactive_border"] = "#414868",
    },

    -- Window decorations
    decoration = {
        rounding = 10,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "#1a1b26",
        },

        blur = {
            enabled = true,
            size = 6,
            passes = 2,
        },
    },

})
