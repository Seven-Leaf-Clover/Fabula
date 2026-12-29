return {
    descriptions = {
     -- Fabula's Decks   
         Back={
             b_fbl_glitched = {
                 name = "Glitched Deck",
                 text = {
                     '{C:attention}+#1#{} Joker slot',
                     'After defeating each {C:attention}Boss Blind{}',
                     'randomize {C:attention}rank{} and {C:attention}suit{} of',
                     '{C:attention}all playing cards{} in the deck'
                 },
             },
             b_fbl_embarrassed = {
                 name = "Temporarily Embarrassed Deck",
                 text = {
                     'Start run with',
                     '{C:attention,T:v_seed_money}Seed Money{},',
                     'a {C:attention,T:tag_coupon}Coupon Tag{}',
                     'and {C:red}-$5{} into {C:attention}debt{}'
                 },
             },
             b_fbl_seance = {
                 name = "Séance Deck",
                 text = {
                     '{C:attention}+2{} Shop slots and',
                     '{C:red}-2{} Booster Packs in shop',
                     '{C:spectral}Spectral{} cards may',
                     'appear in the shop'   
                 },
             },
             b_fbl_terror = {
                 name = "Terror Deck",
                 text = {
                     'After each {C:attention}Boss Blind{}',
                     '{C:attention}fill{} consumable slots',
                     'with {C:tarot,T:c_hanged_man}The Hanged Man{}.',
                     '{C:dark_edition}Editioned{} cards and',
                     '{C:tarot}Tarots{} no longer appear'
                 },
             },
             b_fbl_collector = {
                 name = "Collector's Deck",
                 text = {
                     'Start run with {C:attention,T:v_hone}Hone{}',
                     'and {C:attention}+1{} Shop slot.',
                     '{C:planet}Celestial{} and {C:tarot}Arcana{}',
                     'Packs no longer appear'
                 },
             },
             b_fbl_roller = {
                 name = "Roller Deck",
                 text = {
                     'Start run with',
                     '{C:attention,T:v_reroll_surplus}Reroll Surplus{}.',
                     '{C:red}-1{} Booster Pack in shop'
                 },
             },
             b_fbl_star = {
                 name = "Highway Star Deck",
                 text = {
                     '{C:red}-1{} Consumable slot and',
                     '{C:red}-1{} Booster Pack in shop',
                     'When {C:attention}Skipping{} a {C:attention}Blind{}',
                     'level up {C:attention}5{} random poker hands'
                 },
             },
             b_fbl_gambler = {
                 name = "Gambler's Deck",
                 text = {
                     '{C:red}-1{} Consumable slot',
                     'When {C:attention}Selecting{} or {C:attention}Skipping{}',
                     'a {C:attention}Blind{} create a',
                     '{C:tarot,T:c_wheel_of_fortune}The Wheel of Fortune',
                     '{C:inactive,s:0.8}(Must have room)'
                 },
             },
             b_fbl_devil = {
                 name = "Devil's Deal Deck",
                 text = {
                     'Go up to {C:red}-#1#{} in debt.',
                     'Get a {C:dark_edition}Negative{} {C:spectral,T:c_wraith}Wraith{}',
                     'every {C:attention}#2#{} ante changes.',
                     'Money is {C:red}harder{} to find',
                 },
             },
             b_fbl_accelerator = {
                 name = "Accelerator Deck",
                 text = {
                     'Whenever you {C:attention}Skip{} a',
                     '{C:attention}Blind{} twice in a row add',
                     '{C:dark_edition}Negative{} to a random {C:attention}Joker{}',
                     'Win on ante {C:attention}#1#{}',
                 },
             },
             b_fbl_caravan = {
                 name = "Caravan Deck",
                 text = {
                     "Start with extra {C:money}$#1#{}",
                     "The {C:attention}Shop{} only opens at",
                     "the start of each {C:attention}Ante{}",
                     "with {C:attention}+#2#{} of each item",
                 },
             },
             b_fbl_jeopardy = {
                name = "Jeopardy Deck",
                text = {
                    "{C:attention}Boss Blinds{} can be",
                    "rerolled up to {C:attention}#1#{} times.",
                    "Each reroll adds {C:red}+#2#%{}",
                    "Blind size and {C:money}$#3#{} reward",
                },
            },
         },
         Mod = {
            Fabula = {
                name = "Fabula", 
                text = {
                    "{C:c7b06f,s:1.8}Fabula",
                    "",
                    "{s:1.1}Slightly complex and flavorful decks",
                    "{s:1.1}Made with a lot of luck and love {}{C:dark_edition,E:1,s:1.1}<3{}",
                },
            },
        },    
    },
    misc = {
        dictionary = {
            fbl_highway = "5 Hands",
           -- Credits Tab
            fbl_credits_title = "Fabula",
	    fbl_credits_clover = "Design and Code: {C:green,E:1}Clover{}!",
	    fbl_credits_art = {
	     		   "Art: {C:green,E:1}Clover{} with a lot of image",
	     		   "{C:edition,E:2}sampling{} from the internet!",
	    },
	    fbl_credits_thanks = { 
	     		       "Thanks for playing! {C:dark_edition,E:1}<3{}",
	    },		  	 	            
        },   
    },    
}    
