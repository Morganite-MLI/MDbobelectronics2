require("prototypes.recipe-updates")
require("prototypes.technology-updates")

data.raw.recipe["copper-cable"].categories = {"electronics"}
if data.raw.technology["rocket-control-unit"] then
  data.raw.recipe["rocket-control-unit"].categories = {"electronics"}
end

if data.raw["recipe-category"]["chemical-furnace"] then
  if data.raw.recipe["carbon"] and not mods["James-Oil-Processing"] then
    data.raw.recipe["carbon"].categories = {"chemical-furnace"}
  end
end

if data.raw["recipe-category"]["mixing-furnace"] then
  if data.raw.recipe["solder-alloy"] then
    data.raw.recipe["solder-alloy"].categories = {"mixing-furnace"}
  end
  if data.raw.recipe["solder-alloy-lead"] then
    data.raw.recipe["solder-alloy-lead"].categories = {"mixing-furnace"}
  end
end

-- add Assembling Machine catagory.
bobmods.lib.machine.type_if_add_category("assembling-machine", "crafting", "crafting-machine")

-- add new electronics crafting categories
bobmods.lib.machine.type_if_add_category("character", "crafting", "electronics")
bobmods.lib.machine.type_if_add_category("god-controller", "crafting", "electronics")
bobmods.lib.machine.type_if_add_category("assembling-machine", "crafting", "electronics")
bobmods.lib.machine.type_if_add_category("assembling-machine", "crafting", "electronics-machine")