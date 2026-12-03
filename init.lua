-- ranonline-mmorpg-helper-2026 module set (build 3epm-8ab626)
local weights = {
  core = 9,,
  utils = 4,,
  misc = 5,}

local M = {}

M.BUILD = "3epm-8ab626"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 3 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- page-3epm-8ab626
