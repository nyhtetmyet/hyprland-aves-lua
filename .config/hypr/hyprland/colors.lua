-- Color configuration
hl.config({
    general = {
        col = {
            active_border = "rgba(8c909f77)",
            inactive_border = "rgba(42475455)",
        },
    },

    misc = {
        background_color = "rgba(11131aFF)",
    },
})

-- Plugin configuration (hyprbars)
-- Note: Plugin configs may need to be set via hyprctl if they don't work in Lua
-- Uncomment and adjust if the hyprbars plugin is installed:
-- hl.config({
--     plugin = {
--         hyprbars = {
--             bar_text_font = "Google Sans Flex Medium, Rubik, Geist, AR One Sans, Reddit Sans, Inter, Roboto, Ubuntu, Noto Sans, sans-serif",
--             bar_height = 30,
--             bar_padding = 10,
--             bar_button_padding = 5,
--             bar_precedence_over_border = true,
--             bar_part_of_window = true,
--             bar_color = "rgba(11131aFF)",
--             ["col.text"] = "rgba(e1e2ecFF)",
--         },
--     },
-- })

hl.window_rule({
    name = "pinned-border-color",
    match = { pin = true },
    border_color = "rgba(aed282AA) rgba(aed28277)",
})
