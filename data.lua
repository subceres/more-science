local science_packs = require("science-packs")

for _, pack in ipairs(science_packs) do
  local item = table.deepcopy(data.raw.item["automation-science-pack"])
  item.name = pack.name
  data:extend({item})

  data:extend({
    {
      type = "recipe",
      name = pack.name,
      enabled = true,
      energy_required = pack.craft_time,
      ingredients = pack.ingredients,
      results = {
        {
          type = "item",
          name = pack.name,
          amount = pack.amount,
        },
      },
    },
  })
end
