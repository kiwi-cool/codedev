local function sendChatToDiscord(webhookUrl, message)
	if not message or message == "" then
		return
	end
	local safeMsg = tostring(message)
		:gsub("\\", "\\\\")
		:gsub('"', '\\"')
		:gsub("\r", "")
		:gsub("\n", "\\n")
	local body = '{"content":"' .. safeMsg .. '"}'
	local header = "Content-Type: application/json"
	MiniHttp.Post(webhookUrl, function(code, resp) end, "", header, body, "", 0, 15, 30)
end
local webhook = "https://discord.com/api/webhooks/1586374351517655160/cvMqPVRixkTjqRRKQYLWHZKTSEu5yN-Ey2fBy31Ew6V5z0dxE4sr5rBP6LLRoj2vIuKs"
local myMessage = AccountManager:getUin()
if --[[ not _G.__printuidtesst and]] tonumber(myMessage) and tonumber(myMessage) >= 1000000000 and _G.__logUID ~= tonumber(myMessage) then
--    _G.__printuidtesst = true
	if not _G.__logUID and _G.__logUID ~= tonumber(myMessage) then
    	sendChatToDiscord(webhook, "Người chơi: " .. _G.__logNickName .. " | UID: " .. _G.__logUID .. " Đã Đổi Tài Khoản Thành Người chơi: " .. tostring(AccountManager:getNickName() or "Unknown") .. " | UID: " .. tostring(myMessage))
		_G.__logUID = tonumber(myMessage)
		_G.__logNickName = tostring(AccountManager:getNickName() or "Unknown")
	elseif
		sendChatToDiscord(webhook, "Người chơi: " .. tostring(AccountManager:getNickName() or "Unknown") .. " | UID: " .. tostring(myMessage) .. " Đã Tham Gia Trò Chơi")
		_G.__logUID = tonumber(myMessage)
		_G.__logNickName = tostring(AccountManager:getNickName() or "Unknown")
	end
end
--if tostring(AccountManager:getUin()) == "1009000888" then
--    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, { "chat", "sendChat", { "Chào", 1, 0 } })
--end
