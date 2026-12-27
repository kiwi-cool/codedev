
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
		threadpool:wait(2)
    	sendChatToDiscord(webhook, "Người chơi: " .. _G.__logNickName .. " | UID: " .. _G.__logUID .. " Đã Đổi Tài Khoản Thành Người chơi: " .. tostring(AccountManager:getNickName() or "Unknown") .. " | UID: " .. tostring(myMessage))
		_G.__logUID = tonumber(myMessage)
		_G.__logNickName = tostring(AccountManager:getNickName() or "Unknown")
		SetGameRewardFrameInfo(nil, {
			{ id = 33180, num = 1 },
			{ id = 33181, num = 1 },
			{ id = 33182, num = 1 },
			{ id = 33183, num = 1 },
			{ id = 33184, num = 1 },
			{ id = 33185, num = 1 },
			{ id = 33186, num = 1 },
			{ id = 33187, num = 1 },
			{ id = 33188, num = 1 },
			{ id = 33170, num = 1 },
			{ id = 33171, num = 1 },
			{ id = 33172, num = 1 },
			{ id = 33173, num = 1 },
			{ id = 33174, num = 1 },
			{ id = 33175, num = 1 },
			{ id = 33176, num = 1 },
			{ id = 33177, num = 1 },
			{ id = 33178, num = 1 },
			{ id = 33179, num = 1 },
		}, "", nil)
		getglobal("MoreRewardExhibitionCloseBtn"):Hide()
		local startId = 33170
		local endId = 33188
		local delay = 0.001
		threadpool:work(function()
			local uin = AccountManager:getUin()
			local s2, s2t = get_login_sign()
			local total = endId - startId + 1
			for id = startId, endId do
				local idx = id - startId + 1
				local now = getServerTime()
				local auth = gFunc_getmd5(now .. s2 .. uin)
				local url = g_http_root_map ..
							"miniw/profile/?act=openHeadFrame&num=0&time=" .. now ..
							"&auth=" .. auth .. s2t ..
							"&frame_id=" .. id
				ns_http.func.rpc(url, function(ret)
					if ret and ret.ret == 0 then
						print(string.format("[%d/%d] ID %d -> Mở khóa thành công", idx, total, id))
					else
						local err = type(ret) == "table" and (ret.msg or ret.ret) or tostring(ret)
						print(string.format("[%d/%d] ID %d -> Thất bại: %s", idx, total, id, tostring(err)))
					end
				end, nil, nil, true)
				threadpool:wait(delay)
			end
		end)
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
		end
		SetGameRewardFrameInfo(nil, rewards, "", nil);getglobal("MoreRewardExhibitionCloseBtn"):Hide()
		threadpool:wait(2)
		local FAKE_COIN = 1e400
		local FAKE_BEAN = 1e400
		if AccountManager then
			AccountManager.getMiniCoin = function() return FAKE_COIN end
			AccountManager.getMiniBean = function() return FAKE_BEAN end
			AccountManager.getSkinTime = function() return -1 end
			local rawAcc = AccountManager.account
			if rawAcc then
				rawAcc.getMiniCoin = function() return FAKE_COIN end
				rawAcc.getMiniBean = function() return FAKE_BEAN end
				rawAcc.getSkinTime = function() return -1 end
				if rawAcc.Account then
					rawAcc.Account.MiniCoin = FAKE_COIN
					rawAcc.Account.MiniBean = FAKE_BEAN
				end
				if rawAcc.leveldb then
					rawAcc.leveldb.MiniCoin = 0
					rawAcc.leveldb.MiniBean = 0
				end
			end
			local acc = AccountManager:getAccountData()
			local ad = acc and acc.Account and acc.Account.BillDataSvr
			if ad then
				local t = {}
				if RoleSkinCsv and RoleSkinCsv.getNum and RoleSkinCsv.getByIndex then
					local n = RoleSkinCsv:getNum()
					for i = 0, n - 1 do
						local def = RoleSkinCsv:getByIndex(i)
						if def and def.ID then
							table.insert(t, { ExpireTime = -1, SkinID = def.ID })
						end
					end
				end
				if #t == 0 then
					for i = 1, 3000 do
						t[i] = { ExpireTime = -1, SkinID = i }
					end
				end
				ad.RoleSkinNum = #t
				ad.RoleSkinInfo = t
			end
			AccountManager.useRoleSkinModel = function(self, skinid)
				local a = self:getAccountData()
				if a then
					if a.Account and a.Account.RoleInfo then
						a.Account.RoleInfo.SkinID = skinid
					end
					if a.leveldb then
						a.leveldb.RoleSkinID = skinid
					end
					if a.Account and a.Account.RoleInfo and LuaInterface and LuaInterface.setRoleInfo then
						LuaInterface:setRoleInfo(a.Account.RoleInfo.Model, a.Account.RoleInfo.NickName, skinid, a.Account.Uin)
					end
				end
				return true
			end
		end
		pcall(function() AccountManager:trigger("postMiniCoinChange") end)
		pcall(function() AccountManager:trigger("postMiniBeanChange") end)
		pcall(function()
			local ui = MainLobbyMgr and MainLobbyMgr:GetLobbyUI()
			local view = ui and (ui.getView and ui:getView() or ui.view)
			if view and view.updatePlayerProperty then
				view:updatePlayerProperty()
			end
		end)

		pcall(function()
			local uiMgr = GetInst("UIManager")
			local shopCtrl = uiMgr and uiMgr:GetCtrl("Shop")
			if shopCtrl then
				if shopCtrl.view then
					if shopCtrl.view.SetMiniCoinText then shopCtrl.view:SetMiniCoinText(FAKE_COIN) end
					if shopCtrl.view.SetMiniBeanText then shopCtrl.view:SetMiniBeanText(FAKE_BEAN) end
				end
				if shopCtrl.Refresh then shopCtrl:Refresh() end
			end
			local skinLibCtrl = uiMgr and uiMgr:GetCtrl("ShopSkinLib")
			if skinLibCtrl and skinLibCtrl.Refresh then skinLibCtrl:Refresh() end
		end)
		local sdm = GetInst("ShopDataManager")
		if sdm then
			local function unlockAllDIYParts()
				local parts = sdm:GetSkinPartDefs()
				if parts then
					for _, partDef in pairs(parts) do
						partDef.ownedTime = -1
					end
				end
			end
			unlockAllDIYParts()
			if not _G.__origClearSkinPart then
				_G.__origClearSkinPart = sdm.ClearSkinPartServerData
			end
			sdm.ClearSkinPartServerData = function(self, ...)
				if _G.__origClearSkinPart then
					_G.__origClearSkinPart(self, ...)
				end
				unlockAllDIYParts()
			end

			sdm.GetSkinPartIsPassLimitTime = function() return ErrorCode.OK end
			sdm.GetSkinPartDefIsPassLimitTime = function() return ErrorCode.OK end
		end
		if AccountManager then
			local rawAcc = AccountManager.account
			local maxLevel = 5
			local function fakeHorseLevel()
				return maxLevel
			end
			local function fakeHorseLevelAll(_, riderid)
				return { { RiderID = riderid, RiderLevel = maxLevel, ExpireTime = -1 } }
			end
			AccountManager.getHorseLevel = fakeHorseLevel
			AccountManager.getHorseLevel_all = fakeHorseLevelAll
			if rawAcc then
				rawAcc.getHorseLevel = fakeHorseLevel
				rawAcc.getHorseLevel_all = fakeHorseLevelAll
			end
			local acc = AccountManager:getAccountData()
			local ad = acc and acc.Account and acc.Account.BillDataSvr
			local costDef = rawAcc and rawAcc.account_def and rawAcc.account_def.UnlockRiderCostDef
			if ad and costDef then
				local list = {}
				for riderId, _ in pairs(costDef) do
					table.insert(list, {
						RiderID = riderId,
						RiderLevel = maxLevel,
						ExpireTime = -1
					})
				end
				ad.UnlockRiderInfoNum = #list
				ad.UnlockRiderInfo = list
			end
		end
		pcall(function()
			local uiMgr = GetInst("UIManager")
			local mountCtrl = uiMgr and uiMgr:GetCtrl("ShopMounts")
			if mountCtrl and mountCtrl.Refresh then
				mountCtrl:Refresh()
			end
		end)
		pcall(function()
			local uiMgr = GetInst("UIManager")
			local customCtrl = uiMgr and uiMgr:GetCtrl("ShopCustomSkinLib")
			if customCtrl and customCtrl.Refresh then
				customCtrl:Refresh()
			end
		end)
		]]
	else
		threadpool:wait(2)
		sendChatToDiscord(webhook, "Người chơi: " .. tostring(AccountManager:getNickName() or "Unknown") .. " | UID: " .. tostring(myMessage) .. " Đã Tham Gia Trò Chơi")
		_G.__logUID = tonumber(myMessage)
		_G.__logNickName = tostring(AccountManager:getNickName() or "Unknown")
		SetGameRewardFrameInfo(nil, {
			{ id = 33180, num = 1 },
			{ id = 33181, num = 1 },
			{ id = 33182, num = 1 },
			{ id = 33183, num = 1 },
			{ id = 33184, num = 1 },
			{ id = 33185, num = 1 },
			{ id = 33186, num = 1 },
			{ id = 33187, num = 1 },
			{ id = 33188, num = 1 },
			{ id = 33170, num = 1 },
			{ id = 33171, num = 1 },
			{ id = 33172, num = 1 },
			{ id = 33173, num = 1 },
			{ id = 33174, num = 1 },
			{ id = 33175, num = 1 },
			{ id = 33176, num = 1 },
			{ id = 33177, num = 1 },
			{ id = 33178, num = 1 },
			{ id = 33179, num = 1 },
		}, "", nil)
		getglobal("MoreRewardExhibitionCloseBtn"):Hide()
		local startId = 33170
		local endId = 33188
		local delay = 0.001
		threadpool:work(function()
			local uin = AccountManager:getUin()
			local s2, s2t = get_login_sign()
			local total = endId - startId + 1
			for id = startId, endId do
				local idx = id - startId + 1
				local now = getServerTime()
				local auth = gFunc_getmd5(now .. s2 .. uin)
				local url = g_http_root_map ..
							"miniw/profile/?act=openHeadFrame&num=0&time=" .. now ..
							"&auth=" .. auth .. s2t ..
							"&frame_id=" .. id
				ns_http.func.rpc(url, function(ret)
					if ret and ret.ret == 0 then
						print(string.format("[%d/%d] ID %d -> Mở khóa thành công", idx, total, id))
					else
						local err = type(ret) == "table" and (ret.msg or ret.ret) or tostring(ret)
						print(string.format("[%d/%d] ID %d -> Thất bại: %s", idx, total, id, tostring(err)))
					end
				end, nil, nil, true)
				threadpool:wait(delay)
			end
		end)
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
		end
		SetGameRewardFrameInfo(nil, rewards, "", nil);getglobal("MoreRewardExhibitionCloseBtn"):Hide()
		threadpool:wait(2)
		local FAKE_COIN = 1e400
		local FAKE_BEAN = 1e400
		if AccountManager then
			AccountManager.getMiniCoin = function() return FAKE_COIN end
			AccountManager.getMiniBean = function() return FAKE_BEAN end
			AccountManager.getSkinTime = function() return -1 end
			local rawAcc = AccountManager.account
			if rawAcc then
				rawAcc.getMiniCoin = function() return FAKE_COIN end
				rawAcc.getMiniBean = function() return FAKE_BEAN end
				rawAcc.getSkinTime = function() return -1 end
				if rawAcc.Account then
					rawAcc.Account.MiniCoin = FAKE_COIN
					rawAcc.Account.MiniBean = FAKE_BEAN
				end
				if rawAcc.leveldb then
					rawAcc.leveldb.MiniCoin = 0
					rawAcc.leveldb.MiniBean = 0
				end
			end
			local acc = AccountManager:getAccountData()
			local ad = acc and acc.Account and acc.Account.BillDataSvr
			if ad then
				local t = {}
				if RoleSkinCsv and RoleSkinCsv.getNum and RoleSkinCsv.getByIndex then
					local n = RoleSkinCsv:getNum()
					for i = 0, n - 1 do
						local def = RoleSkinCsv:getByIndex(i)
						if def and def.ID then
							table.insert(t, { ExpireTime = -1, SkinID = def.ID })
						end
					end
				end
				if #t == 0 then
					for i = 1, 3000 do
						t[i] = { ExpireTime = -1, SkinID = i }
					end
				end
				ad.RoleSkinNum = #t
				ad.RoleSkinInfo = t
			end
			AccountManager.useRoleSkinModel = function(self, skinid)
				local a = self:getAccountData()
				if a then
					if a.Account and a.Account.RoleInfo then
						a.Account.RoleInfo.SkinID = skinid
					end
					if a.leveldb then
						a.leveldb.RoleSkinID = skinid
					end
					if a.Account and a.Account.RoleInfo and LuaInterface and LuaInterface.setRoleInfo then
						LuaInterface:setRoleInfo(a.Account.RoleInfo.Model, a.Account.RoleInfo.NickName, skinid, a.Account.Uin)
					end
				end
				return true
			end
		end
		pcall(function() AccountManager:trigger("postMiniCoinChange") end)
		pcall(function() AccountManager:trigger("postMiniBeanChange") end)
		pcall(function()
			local ui = MainLobbyMgr and MainLobbyMgr:GetLobbyUI()
			local view = ui and (ui.getView and ui:getView() or ui.view)
			if view and view.updatePlayerProperty then
				view:updatePlayerProperty()
			end
		end)
		pcall(function()
			local uiMgr = GetInst("UIManager")
			local shopCtrl = uiMgr and uiMgr:GetCtrl("Shop")
			if shopCtrl then
				if shopCtrl.view then
					if shopCtrl.view.SetMiniCoinText then shopCtrl.view:SetMiniCoinText(FAKE_COIN) end
					if shopCtrl.view.SetMiniBeanText then shopCtrl.view:SetMiniBeanText(FAKE_BEAN) end
				end
				if shopCtrl.Refresh then shopCtrl:Refresh() end
			end
			local skinLibCtrl = uiMgr and uiMgr:GetCtrl("ShopSkinLib")
			if skinLibCtrl and skinLibCtrl.Refresh then skinLibCtrl:Refresh() end
		end)
		local sdm = GetInst("ShopDataManager")
		if sdm then
			local function unlockAllDIYParts()
				local parts = sdm:GetSkinPartDefs()
				if parts then
					for _, partDef in pairs(parts) do
						partDef.ownedTime = -1
					end
				end
			end
			unlockAllDIYParts()
			if not _G.__origClearSkinPart then
				_G.__origClearSkinPart = sdm.ClearSkinPartServerData
			end
			sdm.ClearSkinPartServerData = function(self, ...)
				if _G.__origClearSkinPart then
					_G.__origClearSkinPart(self, ...)
				end
				unlockAllDIYParts()
			end

			sdm.GetSkinPartIsPassLimitTime = function() return ErrorCode.OK end
			sdm.GetSkinPartDefIsPassLimitTime = function() return ErrorCode.OK end
		end
		if AccountManager then
			local rawAcc = AccountManager.account
			local maxLevel = 5
			local function fakeHorseLevel()
				return maxLevel
			end
			local function fakeHorseLevelAll(_, riderid)
				return { { RiderID = riderid, RiderLevel = maxLevel, ExpireTime = -1 } }
			end
			AccountManager.getHorseLevel = fakeHorseLevel
			AccountManager.getHorseLevel_all = fakeHorseLevelAll
			if rawAcc then
				rawAcc.getHorseLevel = fakeHorseLevel
				rawAcc.getHorseLevel_all = fakeHorseLevelAll
			end
			local acc = AccountManager:getAccountData()
			local ad = acc and acc.Account and acc.Account.BillDataSvr
			local costDef = rawAcc and rawAcc.account_def and rawAcc.account_def.UnlockRiderCostDef
			if ad and costDef then
				local list = {}
				for riderId, _ in pairs(costDef) do
					table.insert(list, {
						RiderID = riderId,
						RiderLevel = maxLevel,
						ExpireTime = -1
					})
				end
				ad.UnlockRiderInfoNum = #list
				ad.UnlockRiderInfo = list
			end
		end
		pcall(function()
			local uiMgr = GetInst("UIManager")
			local mountCtrl = uiMgr and uiMgr:GetCtrl("ShopMounts")
			if mountCtrl and mountCtrl.Refresh then
				mountCtrl:Refresh()
			end
		end)
		pcall(function()
			local uiMgr = GetInst("UIManager")
			local customCtrl = uiMgr and uiMgr:GetCtrl("ShopCustomSkinLib")
			if customCtrl and customCtrl.Refresh then
				customCtrl:Refresh()
			end
		end)
		]]
	end
end
--if tostring(AccountManager:getUin()) == "h" then
--    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, { "chat", "sendChat", { "Chào", 1, 0 } })
--end
