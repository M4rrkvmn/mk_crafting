Config = {}

Config.Ox_target = true
Config.Webhook = '' -- Log
Config.CraftTable = {
    ['basic'] = {
        propModel = 'prop_tool_bench02_ld',
        propCoords = vector4(537.8356, 73.7208, 96.3063, 51.1390),
        menuTitle = 'Crafting Table',
        jobs = {'police'},
        Recipes = {
            ['Pistol'] = {
                Requirements = {
                    ['Water Bottle'] = {
                        itemName = 'water',
                        count = 10
                    },
                    ['Ball'] = {
                        itemName = 'weapon_ball',
                        count = 10
                    }
                },
                ResultItem = {
                    ['Weapon Pistol'] = {
                        itemName = 'weapon_pistol',
                        count = 1
                    }
                },
                time = 0.1 -- Perc / Minute
            }
        }
    },
    ['ambulance'] = {
        propModel = 'prop_tool_bench02_ld',
        propCoords = vector4(536.0938, 78.5778, 96.3686, 93.5185),
        menuTitle = 'Crafting Table',
        jobs = {'ambulance'},
        Recipes = {
            ['Pistol'] = {
                Requirements = {
                    ['Water Bottle'] = {
                        itemName = 'water',
                        count = 10
                    },
                    ['Ball'] = {
                        itemName = 'weapon_ball',
                        count = 10
                    }
                },
                ResultItem = {
                    ['Weapon Pistol'] = {
                        itemName = 'weapon_pistol',
                        count = 1
                    }
                },
                time = 0.1 -- Perc / Minute
            },
            ['Aszpirin'] = {
                Requirements = {
                    ['Water Bottle'] = {
                        itemName = 'water',
                        count = 10
                    },
                    ['Ball'] = {
                        itemName = 'weapon_ball',
                        count = 10
                    }
                },
                ResultItem = {
                    ['Weapon Pistol'] = {
                        itemName = 'weapon_pistol',
                        count = 1
                    }
                },
                time = 0.1 -- Perc / Minute
            },
            ['Heavy Pistol'] = {
                Requirements = {
                    ['Water Bottle'] = {
                        itemName = 'water',
                        count = 10
                    },
                    ['Ball'] = {
                        itemName = 'weapon_ball',
                        count = 10
                    }
                },
                ResultItem = {
                    ['Weapon Pistol'] = {
                        itemName = 'weapon_pistol',
                        count = 1
                    }
                },
                time = 0.1 -- Perc / Minute
            }
        }
    },
}
