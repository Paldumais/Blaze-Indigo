local active = {
  colors = { "rgba(fe6700ee)", "rgba(eb5a00ee)" },
  angle = 45,
}
local inactive = "rgba(004b57aa)"

hl.config({
  general = {
    gaps_in = 4,
    gaps_out = 8,
    border_size = 2,
    col = { active_border = active, inactive_border = inactive },
  },
  group = {
    col = { border_active = active, border_inactive = inactive },
  },
  decoration = {
    rounding = 10,
    rounding_power = 2.2,
    blur = {
      enabled = true,
      size = 4,
      passes = 2,
      vibrancy = 0.16,
      noise = 0.008,
      xray = false,
    },
    shadow = {
      enabled = true,
      range = 16,
      render_power = 3,
      offset = { 0, 3 },
      color = "rgba(000f1b88)",
    },
  },
  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    background_color = "rgb(001d29)",
  },
})
