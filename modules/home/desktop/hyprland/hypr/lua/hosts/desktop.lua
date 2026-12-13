local LEFT   = "desc:Samsung Electric Company SyncMaster"
local MIDDLE = "desc:ASUSTek COMPUTER INC VG27AQ3A"
local RIGHT  = "desc:ASUSTek COMPUTER INC VG27AQA1A"

hl.monitor({
  output   = LEFT,
  mode     = "1280x1024@60",
  position = "0x0",
  scale    = 1,
})

hl.monitor({
  output   = MIDDLE,
  mode     = "2560x1440@165.00",
  position = "1280x0",
  scale    = 1,
})

hl.monitor({
  output   = RIGHT,
  mode     = "2560x1440@165.00",
  position = "3840x0",
  scale    = 1,
})

for ws = 1, 10 do
  local mon = (ws <= 5 and MIDDLE) or (ws <= 8 and RIGHT) or LEFT
  hl.workspace_rule({
    workspace = tostring(ws),
    monitor   = mon,
    default   = (ws == 1 or ws == 6 or ws == 9),
  })
end
