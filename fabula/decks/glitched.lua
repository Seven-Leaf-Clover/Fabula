SMODS.Back {
    key = "glitched",
    atlas = 'deck_atlas',
    pos = { x = 0, y = 0 },
    config = { joker_slot = 1 },
    
    loc_vars = function(self, info_queue, back)
        return { vars = { self.config.joker_slot } }
    end,
    
    calculate = function(self, back, context)
        if context.round_eval and G.GAME.last_blind and G.GAME.last_blind.boss then
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound('cardFan2', 0.9, 3.2)
                    return true
                end
            }))
            for _, target in ipairs(G.playing_cards) do
                local _suit = pseudorandom_element(SMODS.Suits, pseudoseed('tfl_fortunae_1'))
                local _rank = pseudorandom_element(SMODS.Ranks, pseudoseed('tfl_fortunae_2'))
                G.E_MANAGER:add_event(Event({
                    func = function()
                        assert(SMODS.change_base(target, _suit.key, _rank.key))
                        target:juice_up(0.3, 0.3)
                        return true
                    end
                }))
            end
        end
    end,
    
    apply = function(self)
        G.GAME.banned_keys['j_pl_painterly_joker'] = true
    end
}    
