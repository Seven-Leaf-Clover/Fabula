SMODS.Back {
    key = "collector",
    atlas = 'deck_atlas',
    pos = { x = 4, y = 0 },
    config = { vouchers = { 'v_hone' } },
    
    apply = function(self, back)
    -- Increase shop size by 1
        change_shop_size(1)
    -- Banned Booster Packs
    -- Arcana and Celestial Packs
        for _, kind in ipairs({ 'arcana', 'celestial' }) do
            for _, size in ipairs({ 'normal_1', 'normal_2', 'normal_3', 'normal_4', 'jumbo_1', 'jumbo_2', 'mega_1', 'mega_2' }) do
                G.GAME.banned_keys['p_' .. kind .. '_' .. size] = true
            end
        end
    end,
}    
