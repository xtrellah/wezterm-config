local wezterm = require('wezterm')

-- A slightly altered version of catppucchin mocha
-- stylua: ignore
local mocha = {
   rosewater = '#f5e0dc',
   flamingo  = '#f2cdcd',
   pink      = '#f5c2e7',
   mauve     = '#cba6f7',
   red       = '#f38ba8',
   maroon    = '#eba0ac',
   peach     = '#fab387',
   yellow    = '#f9e2af',
   green     = '#a6e3a1',
   teal      = '#94e2d5',
   sky       = '#89dceb',
   sapphire  = '#74c7ec',
   blue      = '#89b4fa',
   lavender  = '#b4befe',
   text      = '#cdd6f4',
   subtext1  = '#bac2de',
   subtext0  = '#a6adc8',
   overlay2  = '#9399b2',
   overlay1  = '#7f849c',
   overlay0  = '#6c7086',
   surface2  = '#585b70',
   surface1  = '#45475a',
   surface0  = '#313244',
   base      = '#1f1f28',
   mantle    = '#181825',
   crust     = '#11111b',
}

local monokai_pro = {
   rosewater = '#FFD866', -- warm highlight
   flamingo  = '#FF6188', -- pink/red
   pink      = '#FF6188',
   mauve     = '#AB9DF2', -- purple
   red       = '#FF6188',
   maroon    = '#FC9867', -- orange-red
   peach     = '#FC9867', -- orange
   yellow    = '#FFD866',
   green     = '#A9DC76',
   teal      = '#78DCE8',
   sky       = '#78DCE8',
   sapphire  = '#78DCE8',
   blue      = '#78DCE8',
   lavender  = '#AB9DF2',

   text      = '#FCFCFA',
   subtext1  = '#E6E6E6',
   subtext0  = '#CFCFC2',
   overlay2  = '#939391',
   overlay1  = '#727072',
   overlay0  = '#5B595C',

   surface2  = '#4C4A4F',
   surface1  = '#403E41',
   surface0  = '#2D2A2E',

   base      = '#2D2A2E',
   mantle    = '#221F22',
   crust     = '#19181A',
}

local custom = monokai_pro

local colorscheme = {
   foreground = custom.text,
   background = custom.base,
   cursor_bg = custom.rosewater,
   cursor_border = custom.rosewater,
   cursor_fg = custom.crust,
   selection_bg = custom.surface2,
   selection_fg = custom.text,
   ansi = {
      custom.surface1, -- black
      custom.red,      -- red
      custom.green,    -- green
      custom.yellow,   -- yellow
      custom.blue,     -- blue
      custom.pink,     -- magenta/purple
      custom.teal,     -- cyan
      custom.subtext1, -- white
   },
   brights = {
      custom.surface2, -- black
      custom.red,      -- red
      custom.green,    -- green
      custom.yellow,   -- yellow
      custom.blue,     -- blue
      custom.pink,     -- magenta/purple
      custom.teal,     -- cyan
      custom.text,     -- white
   },
   tab_bar = {
      background = 'rgba(0, 0, 0, 0.0)',
      active_tab = {
         bg_color = custom.green,
         fg_color = custom.crust,
      },
      inactive_tab = {
         bg_color = wezterm.color.parse(custom.green):darken(0.55),
         fg_color = custom.subtext1,
      },
      inactive_tab_hover = {
         bg_color = wezterm.color.parse(custom.green):darken(0.3),
         fg_color = custom.text,
      },
      new_tab = {
         bg_color = custom.yellow,
         fg_color = custom.lavender,
      },
      new_tab_hover = {
         bg_color = custom.mantle,
         fg_color = custom.text,
         italic = true,
      },
   },
   visual_bell = custom.red,
   indexed = {
      [16] = custom.peach,
      [17] = custom.rosewater,
   },
   scrollbar_thumb = custom.surface2,
   split = custom.overlay0,
   compose_cursor = custom.flamingo,
}

return colorscheme
