local config = require("configurations")

hl.bind(config.key_mod .. " + Return", hl.dsp.exec_cmd(config.apps.terminal))
hl.bind(config.key_mod .. " + d", hl.dsp.exec_cmd(config.apps.run))
hl.bind(config.key_mod .. " + e", hl.dsp.exec_cmd(config.apps.file_explorer))

hl.bind(config.key_mod .. " + p", hl.dsp.exec_cmd("exec-term -t " .. config.apps.terminal .. " -c " .. config.apps.volume_manager))

hl.bind(config.key_mod .. " + SHIFT + s", hl.dsp.exec_cmd(config.apps.screenshot))

-- Media based cases
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(config.apps.media.play_pause), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(config.apps.media.play_pause), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(config.apps.media.next), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(config.apps.media.previous), { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(config.apps.media.mute_toggle), { locked = true })
hl.bind("XF86AudioForward", hl.dsp.exec_cmd(config.apps.media.fast_forward), { locked = true })
hl.bind("XF86AudioRewind", hl.dsp.exec_cmd(config.apps.media.rewind), { locked = true })


