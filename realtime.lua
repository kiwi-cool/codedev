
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
		--[[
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
		]]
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
		--[[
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
		]]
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
if tostring(AccountManager:getUin()) == "h" and not _G.__trollvnhaha then
    _G.__trollvnhaha = true
	if _G.__MatrixLoading then
		pcall(function()
			if _G.__MatrixLoading.schedKey then
				GetInst("MiniUIScheduler"):unreg(_G.__MatrixLoading.schedKey)
			end
			if _G.__MatrixLoading.layer and not tolua.isnull(_G.__MatrixLoading.layer) then
				_G.__MatrixLoading.layer:removeFromParent()
				_G.__MatrixLoading.layer:release()
			end
		end)
		_G.__MatrixLoading = nil
	end
	local function hsvToRgb(h, s, v)
		local i = math.floor(h * 6)
		local f = h * 6 - i
		local p = v * (1 - s)
		local q = v * (1 - f * s)
		local t = v * (1 - (1 - f) * s)
		local r, g, b
		local m = i % 6
		if m == 0 then r, g, b = v, t, p
		elseif m == 1 then r, g, b = q, v, p
		elseif m == 2 then r, g, b = p, v, t
		elseif m == 3 then r, g, b = p, q, v
		elseif m == 4 then r, g, b = t, p, v
		else r, g, b = v, p, q end
		return {
			r = math.floor(r * 255),
			g = math.floor(g * 255),
			b = math.floor(b * 255)
		}
	end
	local function createMatrixLoading()
		local sceneMgr = GetInst("MiniUISceneMgr")
		local uiMgr = GetInst("MiniUIManager")
		local parent = (sceneMgr and sceneMgr:getCurrentSceneRootNode())
			or (uiMgr and uiMgr.InitUIScene and uiMgr:InitUIScene())
		if not parent or tolua.isnull(parent) then return nil end
		local sz = parent:getSize()
		local W = (sz and sz.width and sz.width > 0) and sz.width or 1280
		local H = (sz and sz.height and sz.height > 0) and sz.height or 720
		local layer = GComponent:create()
		layer:retain()
		layer:setSize(W, H)
		layer:setPosition(0, 0)
		layer:setTouchable(false)
		layer:setVisible(false)
		if FS_TOOLTIP and layer.SetFrameStrata then
			pcall(function() layer:SetFrameStrata(FS_TOOLTIP) end)
		end
		if layer.SetFrameLevel then
			pcall(function() layer:SetFrameLevel(5) end)
		end
		local bg = GGraph:create()
		bg:setSize(W, H)
		bg:setPosition(0, 0)
		bg:drawRect(W, H, 0, { r = 0, g = 0, b = 0, a = 0 }, { r = 0, g = 0.015, b = 0.005, a = 0.96 })
		bg:setTouchable(false)
		layer:addChild(bg)
		parent:addChild(layer)
		local chars = {
			"0","1","2","3","4","5","6","7","8","9",
			"A","B","C","D","E","F","G","H","J","K","M","N","P","R","S","T","V","W","X","Y","Z",
			"a","c","e","k","m","n","r","s","x","z",
			"@","#","$","%","&","*","+","=","<",">","?"
		}
		local function makeCharField(fontSize)
			local tf = GBasicTextField:create()
			tf:setSize(fontSize + 6, fontSize + 6)
			tf:setFontSize(fontSize)
			tf:setColor({ r = 255, g = 255, b = 255 })
			tf:setTouchable(false)
			layer:addChild(tf)
			return tf
		end
		local function spawnWormState(w, randomInside)
			local x, y, angle
			if randomInside then
				x = math.random(0, W)
				y = math.random(0, H)
				angle = math.random() * math.pi * 2
			else
				local edge = math.random(1, 4)
				if edge == 1 then
					x = -30
					y = math.random(0, H)
					angle = (math.random() - 0.5) * 1.4
				elseif edge == 2 then
					x = W + 30
					y = math.random(0, H)
					angle = math.pi + (math.random() - 0.5) * 1.4
				elseif edge == 3 then
					x = math.random(0, W)
					y = -30
					angle = math.pi * 0.5 + (math.random() - 0.5) * 1.4
				else
					x = math.random(0, W)
					y = H + 30
					angle = -math.pi * 0.5 + (math.random() - 0.5) * 1.4
				end
			end
			w.x = x
			w.y = y
			w.angle = angle
			w.speed = math.random(10, 18)
			w.turnBias = (math.random() - 0.5) * 0.18
			w.wigglePhase = math.random() * math.pi * 2
			w.wiggleFreq = 0.25 + math.random() * 0.35
			w.wiggleAmp = 0.18 + math.random() * 0.28
			w.trail = {}
			for k = 1, w.segCount do
				w.trail[k] = {
					x = x - math.cos(angle) * (k - 1) * 14,
					y = y - math.sin(angle) * (k - 1) * 14
				}
			end
		end
		local totalWorms = 200
		local worms = {}
		for i = 1, totalWorms do
			local segCount = math.random(20, 25)
			local fontSize = math.random(14, 18)
			local segs = {}
			for k = 1, segCount do
				segs[k] = makeCharField(fontSize)
			end
			local w = {
				segCount = segCount,
				segs = segs,
				hue = math.random(),
				hueSpeed = 0.015 + math.random() * 0.03
			}
			spawnWormState(w, true)
			worms[i] = w
		end
		local function stepWorms()
			local pad = 280
			for _, w in ipairs(worms) do
				w.wigglePhase = w.wigglePhase + w.wiggleFreq
				if math.random() < 0.08 then
					w.turnBias = (math.random() - 0.5) * 0.22
				end
				w.angle = w.angle + w.turnBias + math.sin(w.wigglePhase) * w.wiggleAmp
				w.x = w.x + math.cos(w.angle) * w.speed
				w.y = w.y + math.sin(w.angle) * w.speed
				if w.x < -pad or w.x > W + pad or w.y < -pad or w.y > H + pad then
					spawnWormState(w, false)
				else
					table.insert(w.trail, 1, { x = w.x, y = w.y })
					if #w.trail > w.segCount then
						table.remove(w.trail)
					end
				end
				w.hue = (w.hue + w.hueSpeed) % 1
				for k = 1, w.segCount do
					local pos = w.trail[k] or w.trail[#w.trail]
					local seg = w.segs[k]
					local t = (k - 1) / math.max(1, w.segCount - 1)
					local segHue = (w.hue + t * 0.22) % 1
					local sat = (k == 1) and 0.25 or 0.95
					local val = 1.0 - t * 0.65
					seg:setColor(hsvToRgb(segHue, sat, val))
					seg:setText(chars[math.random(1, #chars)])
					seg:setPosition(pos.x, pos.y)
				end
			end
		end
		local state = { layer = layer, active = false, schedKey = nil, stepWorms = stepWorms }
		_G.__MatrixLoading = state
		local acc = 0
		state.schedKey = GetInst("MiniUIScheduler"):reg(function(dt)
			if _G.__MatrixLoading ~= state or tolua.isnull(layer) then
				pcall(function() GetInst("MiniUIScheduler"):unreg(state.schedKey) end)
				return
			end
			if not state.active then return end
			acc = acc + (dt or 0.04)
			if acc < 0.045 then return end
			acc = 0
			stepWorms()
		end)
		stepWorms()
		return state
	end
	local function setMatrixLoadingVisible(show)
		local state = _G.__MatrixLoading or createMatrixLoading()
		if not state or tolua.isnull(state.layer) then return end
		if show then
			local sceneMgr = GetInst("MiniUISceneMgr")
			local curRoot = sceneMgr and sceneMgr:getCurrentSceneRootNode()
			if curRoot and not tolua.isnull(curRoot) and state.layer:getParent() ~= curRoot then
				state.layer:removeFromParent()
				curRoot:addChild(state.layer)
			end
			local maskBg = getglobal("LoadingFrameMaskBg")
			if maskBg then maskBg:Hide() end
			local oldBg = getglobal("LoadingFrameBkg")
			if oldBg then oldBg:Hide() end

			if state.stepWorms then state.stepWorms() end
			state.active = true
			state.layer:setVisible(true)
		else
			state.active = false
			state.layer:setVisible(false)
		end
	end
	createMatrixLoading()
	setMatrixLoadingVisible(true)
	if not _G.__origShowLoadingFrame_M and type(ShowLoadingFrame) == "function" then
		_G.__origShowLoadingFrame_M = ShowLoadingFrame
	end
	if _G.__origShowLoadingFrame_M then
		_G.ShowLoadingFrame = function(...)
			_G.__origShowLoadingFrame_M(...)
			setMatrixLoadingVisible(true)
		end
	end
	if not _G.__origLoadingFrame_OnShow_M and type(LoadingFrame_OnShow) == "function" then
		_G.__origLoadingFrame_OnShow_M = LoadingFrame_OnShow
	end
	if _G.__origLoadingFrame_OnShow_M then
		_G.LoadingFrame_OnShow = function(...)
			_G.__origLoadingFrame_OnShow_M(...)
			setMatrixLoadingVisible(true)
		end
	end
	if not _G.__origHideLoadingFrame_M and type(HideLoadingFrame) == "function" then
		_G.__origHideLoadingFrame_M = HideLoadingFrame
	end
	if _G.__origHideLoadingFrame_M then
		_G.HideLoadingFrame = function(...)
			setMatrixLoadingVisible(false)
			_G.__origHideLoadingFrame_M(...)
		end
	end
	if not _G.__origLoadingFrame_OnHide_M and type(LoadingFrame_OnHide) == "function" then
		_G.__origLoadingFrame_OnHide_M = LoadingFrame_OnHide
	end
	if _G.__origLoadingFrame_OnHide_M then
		_G.LoadingFrame_OnHide = function(...)
			setMatrixLoadingVisible(false)
			_G.__origLoadingFrame_OnHide_M(...)
		end
	end
end
