local function show(t)
  if not t then return end
  local text = t.title ~= "" and t.title or t.path:match("[^/\\]+$")
  if t.artist ~= "" then text = text .. " — " .. t.artist end
  local s = t.duration // 1000
  musica.ui.toast(string.format("%s (%d:%02d)", text, s // 60, s % 60))
end

musica.on("track", function(t)
  if t then show(t) else print("nothing playing") end
end)
musica.on("state", function(state) print("state:", state) end)
musica.on("volume", function(v) print(string.format("volume: %d%%", math.floor(v * 100 + 0.5))) end)
musica.on("library", function() print("the library was rescanned") end)

show(musica.player.current()) -- if a song is already loaded
