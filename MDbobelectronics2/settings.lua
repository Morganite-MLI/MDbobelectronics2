local productivity_mode = "components"
if mods["all-the-overhaul-modpack"] then
    productivity_mode = "products"
end

data:extend(
{
  {
    type = "bool-setting",
    name = "bobmods-recursive-circuitred",
    setting_type = "startup",
    default_value = true,
  },
  {
        type = "string-setting",
        name = "mdbobs-electronics-productivity-mode",
        setting_type = "startup",
        allowed_values = { "products", "components" },
        default_value = productivity_mode,
        order = "d"
    },
})