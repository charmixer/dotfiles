-- Patch for Snacks API change: old calls with string -> new table
-- This must be safe to load even when `snacks.nvim` isn't installed/loaded.
local ok, snacks_picker = pcall(require, "snacks.picker")
if not ok then
  return
end

if type(snacks_picker.find) ~= "function" then
  return
end

local old_find = snacks_picker.find

snacks_picker.find = function(arg, ctx)
  if type(arg) == "string" then
    arg = { name = arg }
  end
  return old_find(arg, ctx)
end
