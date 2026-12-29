function Fabula.caravan_active()
    local back = G.GAME and G.GAME.selected_back
    return back and back.effect.center.key == 'b_fbl_caravan'
end

SMODS.Back {
    key = "caravan",
    atlas = "deck_atlas",
    pos = { x = 7, y = 0 },
    config = { dollars = 5, shop_bonus = 2 },
    loc_vars = function(self, info_queue, back)
        return { vars = { self.config.dollars, self.config.shop_bonus } }
    end,

    apply = function(self, back)
        G.GAME.fbl_shop_due = true -- Shop opens when the run starts
        change_shop_size(self.config.shop_bonus)
        SMODS.change_booster_limit(self.config.shop_bonus)
        SMODS.change_voucher_limit(self.config.shop_bonus)
    end,

    calculate = function(self, back, context)
        if context.end_of_round and context.main_eval and context.beat_boss then
            G.GAME.fbl_shop_due = true
        end
        if context.ending_shop then
            G.GAME.fbl_shop_due = false
        end
    end
}

-- A new run starts on Blind Select, so send it to the Shop first
local update_blind_select_ref = Game.update_blind_select
function Game:update_blind_select(dt)
    if Fabula.caravan_active() and G.GAME.fbl_shop_due and not G.STATE_COMPLETE then
        G.STATE = G.STATES.SHOP
        return
    end
    return update_blind_select_ref(self, dt)
end

local update_shop_ref = Game.update_shop
function Game:update_shop(dt)
    -- Cashing out normally leads here: skip the Shop unless one is due
    if Fabula.caravan_active() and not G.shop and not G.GAME.fbl_shop_due then
        G.STATE = G.STATES.BLIND_SELECT
        G.STATE_COMPLETE = false
        return
    end
    return update_shop_ref(self, dt)
end
