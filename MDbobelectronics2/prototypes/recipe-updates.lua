for i, recipe in pairs(data.raw.recipe) do
  if
    recipe.name == "offshore-pump" or
    recipe.name == "inserter" or
    recipe.name == "electric-mining-drill" or
    recipe.name == "lab" or
    recipe.name == "radar" or
    recipe.name == "repair-pack" or
    recipe.name == "assembling-machine-1" or
    recipe.name == "splitter" or
    recipe.name == "small-lamp" or
    recipe.name == "frame-1" --DyTech basic mining drill
  then
    bobmods.lib.recipe.replace_ingredient(recipe.name, "electronic-circuit", "basic-circuit-board")
  end
end


if data.raw.fluid["kr-hydrogen-chloride"] then
  bobmods.lib.recipe.replace_ingredient("ferric-chloride-solution", "water", "kr-hydrogen-chloride")
end

if data.raw.item["tinned-copper-cable"] then
  bobmods.lib.recipe.replace_ingredient("insulated-cable", "copper-cable", "tinned-copper-cable")
  bobmods.lib.recipe.replace_ingredient("basic-electronic-components", "copper-cable", "tinned-copper-cable")
  bobmods.lib.recipe.replace_ingredient("BOBMD-electronic-components", "copper-cable", "tinned-copper-cable")
  bobmods.lib.recipe.replace_ingredient("intergrated-electronics", "copper-cable", "tinned-copper-cable")
end

if data.raw.item["carbon"] then
  bobmods.lib.recipe.replace_ingredient("basic-electronic-components", "coal", "carbon")
elseif data.raw.item[mods["Krastorio2"] and "kr-coke" or "coke"] then
  bobmods.lib.recipe.replace_ingredient("basic-electronic-components", "coal", mods["Krastorio2"] and "kr-coke" or "coke")
end

if data.raw.item["silicon-wafer"] then
  bobmods.lib.recipe.add_ingredient("BOBMD-electronic-components", {type="item", name="silicon-wafer", amount=2})
  bobmods.lib.recipe.add_ingredient("intergrated-electronics", {type="item", name="silicon-wafer", amount=4})
  bobmods.lib.recipe.add_ingredient("processing-electronics", {type="item", name="silicon-wafer", amount=6})
else
  if data.raw.item[mods["Krastorio2"] and "kr-silicon" or "silicon"] then
    bobmods.lib.recipe.add_ingredient("BOBMD-electronic-components", {type="item", name=mods["Krastorio2"] and "kr-silicon" or "silicon", amount=1})
    bobmods.lib.recipe.add_ingredient("intergrated-electronics", {type="item", name=mods["Krastorio2"] and "kr-silicon" or "silicon", amount=2})
    bobmods.lib.recipe.add_ingredient("processing-electronics", {type="item", name=mods["Krastorio2"] and "kr-silicon" or "silicon", amount=3})
  else
    bobmods.lib.recipe.add_ingredient("BOBMD-electronic-components", {type="item", name="copper-plate", amount=1})
    bobmods.lib.recipe.add_ingredient("intergrated-electronics", {type="item", name="copper-plate", amount=2})
    bobmods.lib.recipe.add_ingredient("processing-electronics", {type="item", name="copper-plate", amount=3})
  end
end


if data.raw.item["gilded-copper-cable"] then
  bobmods.lib.recipe.replace_ingredient("processing-electronics", "copper-cable", "gilded-copper-cable")
  elseif data.raw.item["optical-fiber"] then
  bobmods.lib.recipe.replace_ingredient("processing-electronics", "copper-cable", "optical-fiber")
  
  else
  if data.raw.item["tinned-copper-cable"] then
    bobmods.lib.recipe.replace_ingredient("processing-electronics", "copper-cable", "tinned-copper-cable")
  end
end

if data.raw.item["silicon-nitride"] then
  bobmods.lib.recipe.replace_ingredient("processing-electronics", "plastic-bar", "silicon-nitride")
end

if data.raw.item[mods["Krastorio2"] and "kr-glass" or "glass"] then
  bobmods.lib.recipe.add_ingredient("fibreglass-board", {type="item", name=mods["Krastorio2"] and "kr-glass" or "glass", amount=1})
else
  bobmods.lib.recipe.add_ingredient("fibreglass-board", {type="item", name="plastic-bar", amount=1})
end

if data.raw.item["tin-plate"] then
  bobmods.lib.recipe.add_ingredient("circuit-board", {type="item", name="tin-plate", amount=1})
elseif data.raw.item["lead-plate"] then
  bobmods.lib.recipe.add_ingredient("circuit-board", {type="item", name="lead-plate", amount=1})
else
  bobmods.lib.recipe.add_ingredient("circuit-board", {type="item", name="copper-plate", amount=1})
end

if data.raw.item["gold-plate"] then
  bobmods.lib.recipe.add_ingredient("superior-circuit-board", {type="item", name="gold-plate", amount=1})
  bobmods.lib.recipe.add_ingredient("multi-layer-circuit-board", {type="item", name="gold-plate", amount=2})
else
  if data.raw.item["tin-plate"] then
    bobmods.lib.recipe.add_ingredient("superior-circuit-board", {type="item", name="tin-plate", amount=1})
    bobmods.lib.recipe.add_ingredient("multi-layer-circuit-board", {type="item", name="tin-plate", amount=2})
  elseif data.raw.item["titanium-plate"] then
    bobmods.lib.recipe.add_ingredient("superior-circuit-board", {type="item", name="titanium-plate", amount=1})
    bobmods.lib.recipe.add_ingredient("multi-layer-circuit-board", {type="item", name="titanium-plate", amount=2})
  else
    bobmods.lib.recipe.add_ingredient("superior-circuit-board", {type="item", name="copper-plate", amount=1})
    bobmods.lib.recipe.add_ingredient("multi-layer-circuit-board", {type="item", name="copper-plate", amount=2})
  end
end

if data.raw.item["solder"] then
  bobmods.lib.recipe.add_ingredient("electronic-circuit", {type="item", name="solder", amount=1})
  bobmods.lib.recipe.add_ingredient("advanced-circuit", {type="item", name="solder", amount=1})
  bobmods.lib.recipe.add_ingredient("processing-unit", {type="item", name="solder", amount=2})
  bobmods.lib.recipe.add_ingredient("advanced-processing-unit", {type="item", name="solder", amount=4})
end

if mods["aai-industry"] then
local greenrecipe2 = table.deepcopy(data.raw["recipe"]["basic-circuit-board"])
greenrecipe2.name = "basic-circuit-board-stone"
greenrecipe2.localised_name = { "item-name.basic-circuit-board" }
data:extend({greenrecipe2})
bobmods.lib.recipe.replace_ingredient("basic-circuit-board-stone", "wood", "stone-tablet")

---
local greyrecipe2 = table.deepcopy(data.raw["recipe"]["phenolic-board"])
greyrecipe2.name = "phenolic-board-stone"
greyrecipe2.localised_name = { "item-name.phenolic-board" }
data:extend({greyrecipe2})
bobmods.lib.recipe.replace_ingredient("phenolic-board-stone", "wood", "stone-tablet")

end



