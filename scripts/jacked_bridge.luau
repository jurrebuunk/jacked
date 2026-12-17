-- jacked_bridge.luau  --  connects the Jacked phone app to GTA 6 Custom Radio.
--
-- The app's phone.call("radio.*", ...) arrives here as phone-kit's phone_kit.call event. It goes on to the radio
-- as custom_radio.call, and the radio's custom_radio.reply comes back to the app as phone_kit.reply. The radio's
-- custom_radio.now (the song, the source, pause, ...) goes to the open app as its "now" event.
-- Nothing else: no game calls, no files, no network.

local APP = "bluetooth"           -- Jacked's app id on phone-kit
local PREFIX = "jacked:"          -- our ids on the radio's bus, so other mods' answers aren't taken for ours
local KEEP_S = 10                 -- phone-kit gives up on a call after 5 s; ours are forgotten after this

local waiting = {}                -- phone-kit's call id -> when it was sent

vise.events.on("phone_kit.call", function(msg)
	if type(msg) ~= "table" or msg.app ~= APP or type(msg.id) ~= "number" or type(msg.fn) ~= "string" then return end
	if string.sub(msg.fn, 1, 6) ~= "radio." then
		vise.events.emit("phone_kit.reply", { id = msg.id, ok = false, v = "unknown call" })
		return
	end
	local now = vise.time.clock()
	for id, at in waiting do
		if now - at > KEEP_S then waiting[id] = nil end
	end
	waiting[msg.id] = now
	vise.events.emit("custom_radio.call", {
		id = PREFIX .. tostring(msg.id),
		fn = msg.fn,
		args = if type(msg.args) == "table" then msg.args else {},
	})
end)

vise.events.on("custom_radio.reply", function(msg)
	if type(msg) ~= "table" or type(msg.id) ~= "string" or string.sub(msg.id, 1, #PREFIX) ~= PREFIX then return end
	local id = tonumber(string.sub(msg.id, #PREFIX + 1))
	if not id or not waiting[id] then return end
	waiting[id] = nil
	vise.events.emit("phone_kit.reply", { id = id, ok = msg.ok == true, v = msg.v })
end)

vise.events.on("custom_radio.now", function(msg)
	if type(msg) == "table" then vise.events.emit("phone_kit.to_page", { name = "now", v = msg }) end
end)

