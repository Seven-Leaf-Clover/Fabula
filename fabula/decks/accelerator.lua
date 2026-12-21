SMODS.Back {
    key = "accelerator",
    atlas = 'deck_atlas',
    pos = { x = 2, y = 1 },
    config = { extra = { win_ante = 9 } },
    
    loc_vars = function(self, info_queue, back)
        return { vars = { self.config.extra.win_ante } }
    end,
    
    apply = function(self, back)
        G.GAME.win_ante = self.config.extra.win_ante
    end,    
    
    calculate = function(self, back, context)
        if context.skip_blind then
            if G.GAME.fbl_accelerator_skipped then
        	local editionless_jokers = SMODS.Edition:get_edition_cards(G.jokers, true)
        	if next(editionless_jokers) then
            	    local eligible_card = pseudorandom_element(editionless_jokers, 'acc_fbl')
            	    if eligible_card then
                        eligible_card:set_edition("e_negative")
                    end
                end
                G.GAME.fbl_accelerator_skipped = false
            else
                G.GAME.fbl_accelerator_skipped = true
            end
        end
        if context.setting_blind then
            G.GAME.fbl_accelerator_skipped = false
        end
    end,
}   
