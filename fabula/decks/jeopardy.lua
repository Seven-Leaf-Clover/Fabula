SMODS.Back {
    key = 'jeopardy',
    atlas = 'deck_atlas',
    pos = { x = 8, y = 0 },
    config = { extra = { fbl_boss_rerolls = 3, size_increase = 0.25, dollar_increase = 2 } },
    
    loc_vars = function(self, info_queue, back)
        local extra = self.config.extra
        return { vars = { extra.fbl_boss_rerolls, extra.size_increase * 100, extra.dollar_increase } }
    end,
    
    calculate = function(self, back, context)
        -- The rerolls (and their bonus) refresh once the Boss Blind is beaten
        if context.end_of_round and context.main_eval and context.beat_boss then
            G.GAME.fbl_boss_rerolls_used = nil
        end
    end
}

-- Returns the deck's reroll values, or nil if this deck isn't being played
function Fabula.get_boss_reroll()
    local back = G.GAME and G.GAME.selected_back
    local extra = back and back.effect and back.effect.config.extra
    if type(extra) == 'table' and extra.fbl_boss_rerolls then return extra end
end

function Fabula.boss_rerolls_left()
    local reroll = Fabula.get_boss_reroll()
    if not reroll then return 0 end
    return reroll.fbl_boss_rerolls - (G.GAME.fbl_boss_rerolls_used or 0)
end

-- Runs func while the Boss Blind has its boosted size and reward, then restores it
function Fabula.with_boss_bonus(blind, func, ...)
    local reroll = Fabula.get_boss_reroll()
    local used = reroll and G.GAME.fbl_boss_rerolls_used or 0
    if used == 0 or not (blind and blind.boss) then return func(...) end

    local mult, dollars = blind.mult, blind.dollars
    blind.mult = mult * (1 + reroll.size_increase * used)
    blind.dollars = dollars + reroll.dollar_increase * used
    local ret = func(...)
    blind.mult, blind.dollars = mult, dollars
    return ret
end

-- Rewards above $5 are written as a number. Use localize('$') .. dollars .. '+' for "$8+"
function Fabula.reward_text(dollars)
    return localize('$') .. dollars .. '+'
end

-- Writes the in-blind reward as a number, straight after the game writes "$$$"
function Fabula.shorten_hud_reward(blind)
    if Fabula.get_boss_reroll() and (blind.dollars or 0) > 5 then
        G.GAME.current_round.dollars_to_be_earned = localize('$') .. blind.dollars
    end
end

-- The actual blind (required score, reward and HUD)
local set_blind_ref = Blind.set_blind
function Blind:set_blind(blind, reset, silent)
    if reset then return set_blind_ref(self, blind, reset, silent) end
    Fabula.with_boss_bonus(blind, set_blind_ref, self, blind, reset, silent)
    Fabula.shorten_hud_reward(self)
end

-- Continuing a saved run writes the reward again
local blind_load_ref = Blind.load
function Blind:load(blindTable)
    blind_load_ref(self, blindTable)
    Fabula.shorten_hud_reward(self)
end

-- Finds the "$$$+" text node in a UI definition and replaces it
local function replace_text(node, old, new)
    if node.config and node.config.text == old then node.config.text = new end
    for _, child in pairs(node.nodes or {}) do replace_text(child, old, new) end
end

-- The preview on the Blind select and Run Info screens
local blind_choice_ref = create_UIBox_blind_choice
function create_UIBox_blind_choice(blind_type, run_info)
    if blind_type ~= 'Boss' or not Fabula.get_boss_reroll() then
        return blind_choice_ref(blind_type, run_info)
    end
    local blind = G.P_BLINDS[G.GAME.round_resets.blind_choices.Boss]
    return Fabula.with_boss_bonus(blind, function()
        local ui = blind_choice_ref(blind_type, run_info)
        if blind.dollars > 5 then
            replace_text(ui, string.rep(localize('$'), blind.dollars) .. '+', Fabula.reward_text(blind.dollars))
        end
        return ui
    end)
end

-- The price shown on the reroll button
Fabula.reroll_label = { price = '' }

function Fabula.update_reroll_price()
    local vouchers = G.GAME.used_vouchers
    local paid = Fabula.boss_rerolls_left() <= 0 and (vouchers.v_directors_cut or vouchers.v_retcon)
    Fabula.reroll_label.price = localize('$') .. (paid and '10' or '0')
end

-- Vanilla only builds the reroll button if you own Director's Cut or Retcon,
-- so pretend to own it while the Blind select prompt is being built.
-- The price is linked to the text here, so the button is laid out with it from the start
local blind_select_ref = create_UIBox_blind_select
function create_UIBox_blind_select(...)
    if not Fabula.get_boss_reroll() then return blind_select_ref(...) end
    Fabula.update_reroll_price()

    local button_ref = UIBox_button
    UIBox_button = function(args)
        local ui = button_ref(args)
        if args.button == 'reroll_boss' then
            local price = ui.nodes[1].nodes[2].nodes[1].config
            price.ref_table, price.ref_value = Fabula.reroll_label, 'price'
        end
        return ui
    end

    local owned = G.GAME.used_vouchers.v_directors_cut
    G.GAME.used_vouchers.v_directors_cut = true
    local ret = blind_select_ref(...)
    G.GAME.used_vouchers.v_directors_cut = owned
    UIBox_button = button_ref
    return ret
end

-- One button: free deck rerolls first, then the normal Director's Cut / Retcon one
local reroll_button_ref = G.FUNCS.reroll_boss_button
G.FUNCS.reroll_boss_button = function(e)
    if not Fabula.get_boss_reroll() then return reroll_button_ref(e) end

    Fabula.update_reroll_price()
    -- Out of deck rerolls: vanilla handles it (greyed out without a voucher)
    if Fabula.boss_rerolls_left() <= 0 then return reroll_button_ref(e) end

    e.config.colour = G.C.RED
    e.config.button = 'fbl_reroll_boss'
    e.children[1].children[1].config.shadow = true
    e.children[2].children[1].config.shadow = true
end

G.FUNCS.fbl_reroll_boss = function(e)
    if Fabula.boss_rerolls_left() <= 0 then return end
    G.GAME.fbl_boss_rerolls_used = (G.GAME.fbl_boss_rerolls_used or 0) + 1

    local boss_rerolled = G.GAME.round_resets.boss_rerolled
    G.from_boss_tag = true -- makes the vanilla reroll free
    G.FUNCS.reroll_boss(e)
    G.GAME.round_resets.boss_rerolled = boss_rerolled -- don't use up Director's Cut
end
