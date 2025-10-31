local wezterm = require 'wezterm'
local config = {}

config.font = wezterm.font 'Hack Nerd Font Mono'
config.color_scheme = 'ForestBlue'
config.window_decorations = "NONE"

config.background = {
  {
    source = {
      File = wezterm.home_dir .. '/Pictures/nordic-wallpapers/wallpapers/gnu-linux.png',
    },
  },
}

return config
