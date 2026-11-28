local science_packs = require("science-packs")

for _, pack in ipairs(science_packs) do
  for _, lab in pairs(data.raw.lab) do
    table.insert(lab.inputs, pack.name)
  end
end
