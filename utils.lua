-- ranonline-mmorpg-helper-2026 module set (build 3epm-8ab626)
local weights = {
  core = 7,,
  utils = 6,,
  misc = 2,}

local M = {}

M.BUILD = "3epm-8ab626"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 6 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- page-3epm-8ab626
