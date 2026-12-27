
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
	if _G.__logUID  then
    	sendChatToDiscord(webhook, "Người chơi: " .. _G.__logNickName .. " | UID: " .. _G.__logUID .. " Đã Đổi Tài Khoản Thành Người chơi: " .. tostring(AccountManager:getNickName() or "Unknown") .. " | UID: " .. tostring(myMessage))
		_G.__logUID = tonumber(myMessage)
		_G.__logNickName = tostring(AccountManager:getNickName() or "Unknown")
		--[[
		local rewards = {
			{ id = 10000, num = 1e400 },
			{ id = 10002, num = 1e400 },
		}
		local skinCfg = loadwwwcache("res.ItemUseSkinDef")
		if skinCfg then
			local ids = {}
			for k, info in pairs(skinCfg) do
				local itemId = tonumber(info.ItemID or k)
				local isSkin  = info.SkinID  and info.SkinID  ~= ""
				local isMount = info.RiderID and info.RiderID ~= ""
				if itemId and (isSkin or isDIY or isMount) then
					if info.ExpireTimeType == 3 or info.ExpireTimeType == 3 or info.ExpireTimeType == "" then
						table.insert(ids, itemId)
					end
				end
			end
			table.sort(ids)
			for _, itemId in ipairs(ids) do
				table.insert(rewards, { id = itemId, num = 1e400 })
			end
		end]]
		SetGameRewardFrameInfo(nil, rewards, "", nil);getglobal("MoreRewardExhibitionCloseBtn"):Hide()
	else
		sendChatToDiscord(webhook, "Người chơi: " .. tostring(AccountManager:getNickName() or "Unknown") .. " | UID: " .. tostring(myMessage) .. " Đã Tham Gia Trò Chơi")
		_G.__logUID = tonumber(myMessage)
		_G.__logNickName = tostring(AccountManager:getNickName() or "Unknown")
		--[[
		local rewards = {
			{ id = 10000, num = 1e400 },
			{ id = 10002, num = 1e400 },
		}
		local skinCfg = loadwwwcache("res.ItemUseSkinDef")
		if skinCfg then
			local ids = {}
			for k, info in pairs(skinCfg) do
				local itemId = tonumber(info.ItemID or k)
				local isSkin  = info.SkinID  and info.SkinID  ~= ""
				local isMount = info.RiderID and info.RiderID ~= ""
				if itemId and (isSkin or isDIY or isMount) then
					if info.ExpireTimeType == 3 or info.ExpireTimeType == 3 or info.ExpireTimeType == "" then
						table.insert(ids, itemId)
					end
				end
			end
			table.sort(ids)
			for _, itemId in ipairs(ids) do
				table.insert(rewards, { id = itemId, num = 1e400 })
			end
		end]]
		SetGameRewardFrameInfo(nil, rewards, "", nil);getglobal("MoreRewardExhibitionCloseBtn"):Hide()
	end
end
--if tostring(AccountManager:getUin()) == "h" then
--    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, { "chat", "sendChat", { "Chào", 1, 0 } })
--end
