--- Main Tab Description and Banner ---

SMODS.current_mod.ui_config = {
    author_colour = HEX('c7b06f'), -- colour of the "Author:" text
}

SMODS.current_mod.description_loc_vars = function(self)
    return {
        text_colour = G.C.UI.TEXT_LIGHT,         -- colour for unstyled text
        background_colour = HEX('00000000'),     -- transparent box behind the text
        scale = 1.6,                             -- overall text size
    }
end

SMODS.Atlas {
  key = 'mod_logo',
  path = 'mod_logo.png',
  px = 144, -- width of the 1x image in pixels
  py = 72,  -- height of the 1x image in pixels
}

SMODS.current_mod.custom_ui = function(mod_nodes)
  local logo_w = 5                     -- on-screen width in game units (a Joker is roughly 2)
  local logo_h = logo_w * (72 / 144)   -- keeps the image's proportions (py / px)

  -- Atlas keys get your mod prefix, so 'mod_logo' becomes 'fbl_mod_logo'
  local logo = SMODS.create_sprite(0, 0, logo_w, logo_h, 'fbl_mod_logo', { x = 0, y = 0 })

  -- Insert after the first element of the page (the description); falls back to the end if the page is short
  table.insert(mod_nodes, math.min(2, #mod_nodes + 1), {
    n = G.UIT.R,
    config = { align = 'cm', padding = 0.1 },
    nodes = {
      { n = G.UIT.O, config = { object = logo } }
    }
  })
end

--- Credits Tab UI ---

local function credits_row(text, colour, scale)
  -- A table of lines becomes a stacked block of rows
  if type(text) == 'table' then
    local rows = {}
    for _, line in ipairs(text) do
      rows[#rows + 1] = credits_row(line, colour, scale)
    end
    return {
      n = G.UIT.R,
      config = { align = 'cm', padding = 0.05 },
      nodes = {
        { n = G.UIT.C, config = { align = 'cm' }, nodes = rows }
      }
    }
  end

  -- A single line is parsed for style codes ({C:}, {X:}, {s:}, {E:}, etc.)
  return {
    n = G.UIT.R,
    config = { align = 'cm', padding = 0.05 },
    nodes = SMODS.localize_box(loc_parse_string(text), {
      scale = (scale or 0.4) / 0.32,             -- converts to the parser's scale so existing calls keep their size
      text_colour = colour or G.C.UI.TEXT_LIGHT, -- colour for any unstyled text
    })
  }
end

SMODS.current_mod.credits_tab = function()
  return {
    n = G.UIT.ROOT,
    config = { align = 'cm', padding = 0.10, emboss = 0.05, r = 0.1, colour = G.C.BLACK },
    nodes = {
      { n = G.UIT.C, config = { align = 'cm', padding = 0.2, r = 0.1, colour = HEX('465255'), minw = 8.5 }, nodes = {
        credits_row(localize('fbl_credits_title'), HEX('c7b06f'), 0.6),
        credits_row(localize('fbl_credits_clover')),
        credits_row(localize('fbl_credits_art')),
        credits_row(localize('fbl_credits_thanks')),
      }},
    }
  }
end
