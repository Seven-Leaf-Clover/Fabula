-- Assets
SMODS.Atlas { key = "modicon", path = "modicon.png", px = 32, py = 32 }
SMODS.Atlas { key = "deck_atlas", path = "decks.png", px = 71, py = 95 }



-- Global Table
Fabula = {}

-- Configuration related things
Fabula.config = SMODS.current_mod.config

-- Loads every .lua file inside a folder of the mod, in alphabetical order
function Fabula.load_folder(subdir)
    local files = NFS.getDirectoryItems(SMODS.current_mod.path .. "/" .. subdir)
    table.sort(files)
    for _, filename in ipairs(files) do
        if filename:sub(-4) == ".lua" then
            assert(SMODS.load_file(subdir .. "/" .. filename))()
        end
    end
end


-- Libs
assert(SMODS.load_file('libs/mod_tab.lua'))()


-- Decks
Fabula.load_folder("fabula/decks")
--
