local util = require("util")

-- 1) Define the item that mining will give you
data:extend({
  {
    type = "item",
    name = "silver-ore",
    icon = "__planar-exploration__/graphics/icons/silver-ore.png", -- TODO: create this file
    icon_size = 64,                                             -- adjust to your icon size
    subgroup = "raw-resource",
    order = "b[silver-ore]",
    stack_size = 50
  }
})

-- 2) Clone the existing iron-ore resource and turn it into silver-ore
local silver_ore = util.table.deepcopy(data.raw.resource["iron-ore"])

silver_ore.name = "silver-ore"
silver_ore.minable.result = "silver-ore"

-- Use iron-ore graphics but tinted slightly blue-ish (optional)
silver_ore.icon = "__planar-exploration__/graphics/icons/silver-ore.png"
silver_ore.icon_size = 64
silver_ore.icons = {
  {
    icon = "__base__/graphics/icons/iron-ore.png",
    icon_size = 64,
    tint = { r = 0.8, g = 0.9, b = 1.0 }
  }
}

-- Give autoplace its own control name so it can be toggled in map-gen GUI
if silver_ore.autoplace then
  silver_ore.autoplace.control = "silver-ore"
end

data:extend({ silver_ore })

-- 3) Autoplace control so it appears in map generation settings
data:extend({
  {
    type = "autoplace-control",
    name = "silver-ore",
    richness = true,
    order = "b-b",           -- after iron/copper
    category = "resource"
  }
})
