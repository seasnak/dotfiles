require("string")

os.execute("xfconf-query -c xsettings -p /Net/ThemeName > /tmp/current_theme.txt")
local file = io.open("/tmp/current_theme.txt", "r")
if file == nil then
  print("could not find current_theme.txt file")
end
local current_theme = file:read("*a")

-- replace all non-alpha characters with spaces
current_theme = current_theme:gsub("%A", " ")

local function split(s, delim)
  local sl = string.lower(s)
  local parts = {}
  for part in sl:gmatch("([^" .. delim .. "]+)") do
    parts[#parts + 1] = part
  end
  return parts
end

local function contains(list, word)
  word = string.lower(word)
  for _, value in ipairs(list) do
    if value == word then
      return true
    end
  end
  return false
end

local words = split(current_theme, " ")
local is_dark = contains(words, "dark")

local dark_theme = "everforest-dark"
local light_theme = "everforest-light"

return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "everforest",
    },
  },
}
