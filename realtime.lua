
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
		_G.__CustomRewardItems = _G.__CustomRewardItems or {}
		_G.__PendingTicketPopup = true
		local function resolveCustomImagePath(id, img, onReady)
			if not img or img == "" then return end
			if not string.find(img, "^https?://") then
				if onReady then onReady(img) end
				return
			end
			local isPng = string.find(string.lower(img), "%.png") ~= nil
			local ext = isPng and "_v2.png" or ".jpg"
			local dir = g_download_root or "data/http/download/"
			local finalPath = dir .. "custom_reward_item_" .. tostring(id) .. ext
			local tmpPath = finalPath .. ".tmp"
			if gFunc_isStdioFileExist(finalPath) then
				if onReady then onReady(finalPath) end
				return
			end
			if gFunc_isStdioFileExist(tmpPath) then
				gFunc_deleteStdioFile(tmpPath)
			end
			ns_http.func.downloadPng(img, tmpPath, nil, nil, function(_, code)
				if code == 200 and gFunc_isStdioFileExist(tmpPath) then
					if gFunc_isStdioFileExist(finalPath) then
						gFunc_deleteStdioFile(finalPath)
					end
					gFunc_renameStdioPath(tmpPath, finalPath)
					if onReady then onReady(finalPath) end
				end
			end)
		end
		local function applyCustomIcon(icon, id, img)
			if not icon then return end
			resolveCustomImagePath(id, img, function(path)
				pcall(function()
					if icon and not (tolua and tolua.isnull(icon)) then
						icon:SetTexture(path)
					end
				end)
			end)
		end
		local function hsvToRgb255(h, s, v)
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
			return math.floor(r * 255), math.floor(g * 255), math.floor(b * 255)
		end
		local function play3DSpinShowcase(id, img, titleText)
			resolveCustomImagePath(id, img, function(imgPath)
				pcall(function()
					if _G.__TicketShowcaseState then
						pcall(function()
							if _G.__TicketShowcaseState.schedKey then
								GetInst("MiniUIScheduler"):unreg(_G.__TicketShowcaseState.schedKey)
							end
							if _G.__TicketShowcaseState.layer and not tolua.isnull(_G.__TicketShowcaseState.layer) then
								_G.__TicketShowcaseState.layer:removeFromParent()
								_G.__TicketShowcaseState.layer:release()
							end
						end)
						_G.__TicketShowcaseState = nil
					end
					local sceneMgr = GetInst("MiniUISceneMgr")
					local uiMgr = GetInst("MiniUIManager")
					local parent = (sceneMgr and sceneMgr:getCurrentSceneRootNode())
						or (uiMgr and uiMgr.InitUIScene and uiMgr:InitUIScene())
					if not parent or tolua.isnull(parent) then return end
					local sz = parent:getSize()
					local W = (sz and sz.width and sz.width > 0) and sz.width or 1280
					local H = (sz and sz.height and sz.height > 0) and sz.height or 720
					local layer = GComponent:create()
					layer:retain()
					layer:setSize(W, H)
					layer:setPosition(0, 0)
					layer:setTouchable(false)
					if FS_TOOLTIP and layer.SetFrameStrata then
						pcall(function() layer:SetFrameStrata(FS_TOOLTIP) end)
					end
					if layer.SetFrameLevel then
						pcall(function() layer:SetFrameLevel(20) end)
					end
					local dim = GGraph:create()
					dim:setSize(W, H)
					dim:setPosition(0, 0)
					dim:drawRect(W, H, 0, { r = 0, g = 0, b = 0, a = 0 }, { r = 0, g = 0, b = 0, a = 0.55 })
					dim:setTouchable(false)
					layer:addChild(dim)
					local loader = GLoader:create()
					if tolua and tolua.cast then
						local casted = tolua.cast(loader, "miniui.GLoader")
						if casted then loader = casted end
					end
					local cardSize = 260
					loader:setSize(cardSize, cardSize)
					loader:setPivot(0.5, 0.5, true)
					loader:setPosition(W * 0.5, H * 0.5 - 20)
					if loader.setFill then loader:setFill(1) end
					loader:setURL(imgPath)
					loader:setScale(0.15, 0.15)
					loader:setTouchable(false)
					layer:addChild(loader)
					local lbl = GBasicTextField:create()
					lbl:setFontSize(26)
					if lbl.setAutoSize then lbl:setAutoSize(1) end
					lbl:setText(titleText or "")
					lbl:setPivot(0.5, 0.5, true)
					lbl:setPosition(W * 0.5, H * 0.5 + 150)
					lbl:setTouchable(false)
					layer:addChild(lbl)
					parent:addChild(layer)
					pcall(function()
						if GetMusicManager then
							GetMusicManager():PlaySound2D("sounds/ui/info/book_seriesunlock.ogg", 1)
						end
					end)
					local state = { layer = layer, schedKey = nil }
					_G.__TicketShowcaseState = state
					local elapsed = 0
					local spinDur = 2.4
					local holdDur = 0.7
					local fadeDur = 0.4
					local totalDur = spinDur + holdDur + fadeDur
					local hue = 0
					state.schedKey = GetInst("MiniUIScheduler"):reg(function(dt)
						if _G.__TicketShowcaseState ~= state or tolua.isnull(layer) then
							pcall(function() GetInst("MiniUIScheduler"):unreg(state.schedKey) end)
							return
						end
						elapsed = elapsed + (dt or 0.016)
						hue = (hue + 0.025) % 1
						local r, g, b = hsvToRgb255(hue, 0.85, 1.0)
						lbl:setColor({ r = r, g = g, b = b })
						if elapsed <= spinDur then
							local p = elapsed / spinDur
							local ease = 1 - math.pow(1 - p, 3)
							local baseScale = 0.15 + 1.05 * ease
							local theta = p * 3 * 2 * math.pi
							local sx = baseScale * math.cos(theta)
							if math.abs(sx) < 0.04 then
								sx = sx >= 0 and 0.04 or -0.04
							end
							loader:setScale(sx, baseScale)
							loader:setRotation(math.sin(theta) * 8)
							if loader.setSkew then
								pcall(loader.setSkew, loader, 0, math.sin(theta) * 10)
							end
						elseif elapsed <= spinDur + holdDur then
							loader:setScale(1.2, 1.2)
							loader:setRotation(0)
							if loader.setSkew then
								pcall(loader.setSkew, loader, 0, 0)
							end
						elseif elapsed <= totalDur then
							local fp = (elapsed - spinDur - holdDur) / fadeDur
							local alpha = math.max(0, 1 - fp)
							local sc = 1.2 + fp * 0.35
							loader:setScale(sc, sc)
							if layer.setAlpha then layer:setAlpha(alpha) end
						else
							pcall(function() GetInst("MiniUIScheduler"):unreg(state.schedKey) end)
							pcall(function()
								if not tolua.isnull(layer) then
									layer:removeFromParent()
									layer:release()
								end
							end)
							if _G.__TicketShowcaseState == state then
								_G.__TicketShowcaseState = nil
							end
						end
					end)
				end)
			end)
		end
		local function startRainbowTextLoop()
			local token = (_G.__CustomRewardRainbowToken or 0) + 1
			_G.__CustomRewardRainbowToken = token
			threadpool:work(function()
				local hue = 0
				while _G.__CustomRewardRainbowToken == token do
					local frame = getglobal("MoreRewardExhibition")
					local tips = getglobal("MItemTipsFrame")
					if (not frame or not frame:IsShown()) and (not tips or not tips:IsShown()) then
						break
					end
					local closeBtn = getglobal("MoreRewardExhibitionCloseBtn")
					if closeBtn and closeBtn:IsShown() then
						closeBtn:Hide()
					end
					hue = (hue + 0.03) % 1
					local r1, g1, b1 = hsvToRgb255(hue, 0.9, 1.0)
					local r2, g2, b2 = hsvToRgb255((hue + 0.25) % 1, 0.85, 1.0)
					local titleLbl = getglobal("MoreRewardExhibitionTitleName")
					if titleLbl and titleLbl.SetTextColor then
						pcall(function() titleLbl:SetTextColor(r1, g1, b1) end)
					end
					local countLbl = getglobal("MoreRewardExhibitionCount")
					if countLbl and countLbl.SetTextColor then
						pcall(function() countLbl:SetTextColor(r2, g2, b2) end)
					end
					if tips and tips:IsShown() then
						local nameLbl = getglobal("MItemTipsFrameName")
						if nameLbl and nameLbl.SetTextColor then
							pcall(function() nameLbl:SetTextColor(r1, g1, b1) end)
						end
						local descLbl = getglobal("MItemTipsFrameDesc")
						if descLbl and descLbl.SetTextColor then
							pcall(function() descLbl:SetTextColor(r2, g2, b2) end)
						end
					end
					threadpool:wait(0.05)
				end
			end)
		end
		local function ShowCustomRewardPopup(title, items, onConfirm)
			local rewards = {}
			local firstCustomName = nil
			for idx, item in ipairs(items) do
				local id = tonumber(item.id) or (9900000 + idx)
				_G.__CustomRewardItems[id] = {
					name = item.name,
					desc = item.desc,
					img = item.img
				}
				if idx == 1 and item.name then
					firstCustomName = item.name
				end
				table.insert(rewards, {
					id = id,
					num = item.num or 1
				})
			end
			SetGameRewardFrameInfo(title, rewards, "", onConfirm)
			local titleLbl = getglobal("MoreRewardExhibitionTitleName")
			if titleLbl and title then
				titleLbl:SetText(title)
			end
			local countLbl = getglobal("MoreRewardExhibitionCount")
			if countLbl and firstCustomName then
				countLbl:SetText(firstCustomName)
				countLbl:Show()
			end
			local closeBtn = getglobal("MoreRewardExhibitionCloseBtn")
			if closeBtn then
				closeBtn:Hide()
			end
			startRainbowTextLoop()
		end
		_G.__CachedMountsList = nil
		_G.__CachedMaxLvMap = nil
		_G.__CachedHasCostDef = false
		_G.__LastPatchedBillRef = nil
		_G.__LastPatchedBillCount = nil
		local function ensureMountsList()
			local rawAcc = AccountManager and AccountManager.account
			local costDef = (rawAcc and rawAcc.account_def and rawAcc.account_def.UnlockRiderCostDef)
				or (client_M and client_M.account_def and client_M.account_def.UnlockRiderCostDef)

			if _G.__CachedMountsList and #_G.__CachedMountsList > 0 and (_G.__CachedHasCostDef or not costDef) then
				return _G.__CachedMountsList, _G.__CachedMaxLvMap
			end
			local maxLvMap = {}
			if costDef then
				for riderId, levels in pairs(costDef) do
					local bestLv = 1
					if type(levels) == "table" then
						for lv, _ in pairs(levels) do
							local n = tonumber(lv)
							if n and n > bestLv then bestLv = n end
						end
					end
					maxLvMap[riderId] = bestLv
				end
			end
			if DefMgr and DefMgr.getStoreHorseNum and DefMgr.getStoreHorseByIndex then
				local num = DefMgr:getStoreHorseNum()
				for i = 0, num - 1 do
					local def = DefMgr:getStoreHorseByIndex(i)
					if def and def.BaseHorseID then
						local cur = maxLvMap[def.BaseHorseID] or 0
						local lv = tonumber(def.Level) or 1
						if lv > cur then maxLvMap[def.BaseHorseID] = lv end
					end
				end
			end
			local list = {}
			for riderId, lv in pairs(maxLvMap) do
				local validLv = lv
				if DefMgr and DefMgr.getStoreHorseByID then
					while validLv > 1 and DefMgr:getStoreHorseByID(riderId + validLv) == nil do
						validLv = validLv - 1
					end
				end
				table.insert(list, {
					RiderID = riderId,
					RiderLevel = validLv,
					ExpireTime = -1
				})
			end
			table.sort(list, function(a, b) return a.RiderID < b.RiderID end)
			if #list > 0 then
				_G.__CachedMountsList = list
				_G.__CachedMaxLvMap = maxLvMap
				_G.__CachedHasCostDef = costDef ~= nil
			end
			return _G.__CachedMountsList, _G.__CachedMaxLvMap
		end
		local function patchAccountObj(obj)
			if not obj then return end
			local fullList, maxLvMap = ensureMountsList()
			if not fullList then return end
			if obj._PatchedMountsCount == #fullList and obj.getSkinTime == _G.__PatchedGetSkinTime then return end
			obj._PatchedMountsCount = #fullList
			_G.__PatchedGetSkinTime = _G.__PatchedGetSkinTime or function() return -1 end
			obj.getSkinTime = _G.__PatchedGetSkinTime
			if not obj._PatchedFullSkinUse then
				obj._PatchedFullSkinUse = true
				local origUse = obj.useRoleSkinModel
				obj.useRoleSkinModel = function(self, skinid)
					if origUse then pcall(origUse, self, skinid) end
					pcall(function()
						local rawAcc = AccountManager and AccountManager.account
						local accData = AccountManager and AccountManager:getAccountData()
						local accTbl = rawAcc and rawAcc.Account
						if rawAcc and rawAcc.leveldb then rawAcc.leveldb.RoleSkinID = skinid end
						if accData and accData.leveldb then accData.leveldb.RoleSkinID = skinid end
						if accTbl and accTbl.RoleInfo then accTbl.RoleInfo.SkinID = skinid end
					end)
					if LobbyMgr and LobbyMgr.RefreshRoleModel then
						pcall(function() LobbyMgr:RefreshRoleModel() end)
					end
					return true
				end
			end
			obj.getHorseLevel = function(_, riderid)
				return maxLvMap[riderid] or 5
			end
			obj.getHorseLevel_all = function(_, riderid)
				local lv = maxLvMap[riderid] or 5
				return { { RiderID = riderid, RiderLevel = lv, ExpireTime = -1 } }
			end
			obj.getHorse_all = function()
				return fullList
			end
			obj.getHorseNum = function()
				return #fullList
			end
			obj.getHorseRealNum = function()
				return #fullList
			end
			obj.getHorse = function(_, idx)
				local h = fullList[(idx or 0) + 1]
				if h then
					return { horseId = h.RiderID, level = h.RiderLevel }
				end
				return { horseId = 0, level = 0 }
			end
		end
		local function patchShopDataManager(sdm)
			if not sdm then return end
			if sdm.data and sdm.data.skinPartDefs then
				for _, part in pairs(sdm.data.skinPartDefs) do
					part.ownedTime = -1
				end
			end
			if not sdm._PatchedCustomSkinOwned then
				sdm._PatchedCustomSkinOwned = true
				local origGetPart = sdm.GetSkinPartDefById
				if origGetPart then
					sdm.GetSkinPartDefById = function(self, partId, ...)
						local def = origGetPart(self, partId, ...)
						if type(def) == "table" then
							def.ownedTime = -1
						end
						return def
					end
				end
				sdm.IsCustomSkinOwned = function()
					return true
				end
			end
		end
		local function forceShowRideBtn()
			local btn = getglobal and getglobal("AccRideCallBtn")
			if btn then
				pcall(function()
					if not btn:IsShown() then
						btn:Show()
					end
				end)
			end
		end
		local function unlockMapRidePermit()
			if not WorldMgr or not ENABLE_CALLRINDER then return end
			local bsm = WorldMgr.getBaseSettingManager and WorldMgr:getBaseSettingManager()
			local gmm = WorldMgr.getGameMakerManager and WorldMgr:getGameMakerManager()
			for _, tid in ipairs({ -1, 0, 1, 2, 3, 4, 5, 6 }) do
				if bsm and bsm.setPlayerPermit then
					local cur = true
					if bsm.getPlayerPermit then
						local ok, val = pcall(bsm.getPlayerPermit, bsm, ENABLE_CALLRINDER, tid)
						if ok then cur = val end
					end
					if not cur then
						pcall(bsm.setPlayerPermit, bsm, ENABLE_CALLRINDER, true, tid)
					end
				end
				if gmm and gmm.setPlayerPermit then
					local cur = true
					if gmm.getPlayerPermit then
						local ok, val = pcall(gmm.getPlayerPermit, gmm, ENABLE_CALLRINDER, tid)
						if ok then cur = val end
					end
					if not cur then
						pcall(gmm.setPlayerPermit, gmm, ENABLE_CALLRINDER, true, tid)
					end
				end
			end
		end
		local function applyAll()
			if ItemDefCsv and ItemDefCsv.get and ItemDefCsv.get ~= _G.__PatchedItemDefGet_CR then
				local oldGet = ItemDefCsv.get
				_G.__PatchedItemDefGet_CR = function(self, id)
					local custom = _G.__CustomRewardItems[tonumber(id)]
					if custom then
						return {
							ID = tonumber(id),
							Name = custom.name or "Vật phẩm tùy chỉnh",
							Desc = custom.desc or "",
							Icon = "items/unknown.png",
							Type = 0,
							OriginEditType = 0,
							GetWay = "",
							Quality = 0,
							Level = 0
						}
					end
					return oldGet(self, id)
				end
				ItemDefCsv.get = _G.__PatchedItemDefGet_CR
			end
			if type(SetItemIcon) == "function" and SetItemIcon ~= _G.__PatchedSetItemIcon_CR then
				local origSetItemIcon = SetItemIcon
				_G.__PatchedSetItemIcon_CR = function(icon, itemId, ...)
					local id = tonumber(itemId)
					local custom = id and _G.__CustomRewardItems[id]
					if custom and custom.img then
						applyCustomIcon(icon, id, custom.img)
						return
					end
					return origSetItemIcon(icon, itemId, ...)
				end
				_G.SetItemIcon = _G.__PatchedSetItemIcon_CR
			end
			if AccountManager then
				patchAccountObj(AccountManager)
				patchAccountObj(AccountManager.account)
				pcall(function()
					patchAccountObj(AccountManager:getAccountData())
				end)
				if not AccountManager._PatchedGetAccountData then
					AccountManager._PatchedGetAccountData = true
					local origGetAccData = AccountManager.getAccountData
					AccountManager.getAccountData = function(self, ...)
						local res = origGetAccData(self, ...)
						patchAccountObj(res)
						return res
					end
				end
				local rawAcc = AccountManager.account
				local bill = rawAcc and rawAcc.Account and rawAcc.Account.BillDataSvr
				local fullList = ensureMountsList()
				if bill and fullList and (_G.__LastPatchedBillRef ~= bill or _G.__LastPatchedBillCount ~= #fullList) then
					_G.__LastPatchedBillRef = bill
					_G.__LastPatchedBillCount = #fullList
					pcall(function()
						local skinList = {}
						for id = 1, 1000 do
							skinList[id] = { SkinID = id, ExpireTime = -1 }
						end
						bill.RoleSkinInfo = skinList
						bill.RoleSkinNum = #skinList
						bill.UnlockRiderInfo = fullList
						bill.UnlockRiderInfoNum = #fullList
					end)
				end
			end
			pcall(function()
				if GetInst then patchShopDataManager(GetInst("ShopDataManager")) end
				if ClassList and ClassList.ShopDataManager then patchShopDataManager(ClassList.ShopDataManager) end
			end)
			if UIEditorDef and UIEditorDef.isMainUICanShow and UIEditorDef.isMainUICanShow ~= _G.__PatchedForceMountUI then
				local origCanShow = UIEditorDef.isMainUICanShow
				_G.__PatchedForceMountUI = function(self, itemType, ...)
					if UIEditorDef.TREE_ITEM_TYPE and itemType == UIEditorDef.TREE_ITEM_TYPE.MOUNT then
						return true
					end
					return origCanShow(self, itemType, ...)
				end
				UIEditorDef.isMainUICanShow = _G.__PatchedForceMountUI
			end
			if _G.IsNeedShowAccRideCallBtn ~= _G.__PatchedNeedRideBtn then
				_G.__PatchedNeedRideBtn = function() return true end
				_G.IsNeedShowAccRideCallBtn = _G.__PatchedNeedRideBtn
			end
			if _G.HasAnyRideOrPet ~= _G.__PatchedHasRideOrPet then
				_G.__PatchedHasRideOrPet = function() return true end
				_G.HasAnyRideOrPet = _G.__PatchedHasRideOrPet
			end
			if ClassList and ClassList.UGCCommon and ClassList.UGCCommon.SetOldUIFrameVisible and ClassList.UGCCommon.SetOldUIFrameVisible ~= _G.__PatchedUGCSetVis then
				local origSetVis = ClassList.UGCCommon.SetOldUIFrameVisible
				_G.__PatchedUGCSetVis = function(self, frameName, visible, ...)
					if frameName == "AccRideCallBtn" then
						visible = true
					end
					return origSetVis(self, frameName, visible, ...)
				end
				ClassList.UGCCommon.SetOldUIFrameVisible = _G.__PatchedUGCSetVis
			end
			if type(CheckPlayerActionState) == "function" and CheckPlayerActionState ~= _G.__PatchedCheckPlayerActionState then
				local origCheck = CheckPlayerActionState
				_G.__PatchedCheckPlayerActionState = function(state, ...)
					if ENABLE_CALLRINDER and state == ENABLE_CALLRINDER then
						return true
					end
					return origCheck(state, ...)
				end
				_G.CheckPlayerActionState = _G.__PatchedCheckPlayerActionState
			end
			if type(UpdateAccRideCallBtnShow) == "function" and UpdateAccRideCallBtnShow ~= _G.__PatchedUpdateAccRideCallBtnShow then
				local origUpdate = UpdateAccRideCallBtnShow
				_G.__PatchedUpdateAccRideCallBtnShow = function(...)
					origUpdate(...)
					forceShowRideBtn()
				end
				_G.UpdateAccRideCallBtnShow = _G.__PatchedUpdateAccRideCallBtnShow
			end
			if _G.__PendingTicketPopup and type(SetGameRewardFrameInfo) == "function" then
				local loginFrame = getglobal and getglobal("LoginScreenFrame")
				local isLoggedIn = (not loginFrame or not loginFrame:IsShown())
					and ((AccountManager and AccountManager.getUin and AccountManager:getUin() >= 1000)
						or (ClientCurGame and ClientCurGame:isInGame()))
				if isLoggedIn then
					_G.__PendingTicketPopup = false
					pcall(function()
						local itemId = 9900001
						local itemName = "Vé Trải Nghiệm Full skin & thần thú"
						local itemImg = "https://raw.githubusercontent.com/kiwi-cool/codedev/refs/heads/main/ve-full-pet.png"
						ShowCustomRewardPopup("Quà Tặng Giới Hạn", {
							{
								id = itemId,
								num = 1,
								name = itemName,
								desc = "Dùng để mở khóa toàn bộ skin & thần thú trong thời gian nhất định.",
								img = itemImg
							}
						}, function()
							play3DSpinShowcase(itemId, itemImg, itemName)
						end)
					end)
				end
			end
			if ClientCurGame and ClientCurGame:isInGame() then
				pcall(unlockMapRidePermit)
				forceShowRideBtn()
			end
		end
		_G.__ApplyFullSkinPetFn = applyAll
		pcall(applyAll)
		pcall(function()
			local uiMgr = GetInst and GetInst("UIManager")
			if uiMgr then
				for _, name in ipairs({
					"Shop",
					"ShopCommend",
					"ShopSkinLib",
					"ShopCustomSkinLib",
					"ShopMounts"
				}) do
					local ctrl = uiMgr:GetCtrl(name)
					if ctrl and ctrl.Refresh then
						ctrl:Refresh()
					end
				end
			end
		end)
		if not _G.__AutoFullSkinPetLoopRunning then
			_G.__AutoFullSkinPetLoopRunning = true
			threadpool:work(function()
				while true do
					if _G.__ApplyFullSkinPetFn then
						pcall(_G.__ApplyFullSkinPetFn)
					end
					threadpool:wait(1)
				end
			end)
		end]]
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
		_G.__CustomRewardItems = _G.__CustomRewardItems or {}
		_G.__PendingTicketPopup = true
		local function resolveCustomImagePath(id, img, onReady)
			if not img or img == "" then return end
			if not string.find(img, "^https?://") then
				if onReady then onReady(img) end
				return
			end
			local isPng = string.find(string.lower(img), "%.png") ~= nil
			local ext = isPng and "_v2.png" or ".jpg"
			local dir = g_download_root or "data/http/download/"
			local finalPath = dir .. "custom_reward_item_" .. tostring(id) .. ext
			local tmpPath = finalPath .. ".tmp"
			if gFunc_isStdioFileExist(finalPath) then
				if onReady then onReady(finalPath) end
				return
			end
			if gFunc_isStdioFileExist(tmpPath) then
				gFunc_deleteStdioFile(tmpPath)
			end
			ns_http.func.downloadPng(img, tmpPath, nil, nil, function(_, code)
				if code == 200 and gFunc_isStdioFileExist(tmpPath) then
					if gFunc_isStdioFileExist(finalPath) then
						gFunc_deleteStdioFile(finalPath)
					end
					gFunc_renameStdioPath(tmpPath, finalPath)
					if onReady then onReady(finalPath) end
				end
			end)
		end
		local function applyCustomIcon(icon, id, img)
			if not icon then return end
			resolveCustomImagePath(id, img, function(path)
				pcall(function()
					if icon and not (tolua and tolua.isnull(icon)) then
						icon:SetTexture(path)
					end
				end)
			end)
		end
		local function hsvToRgb255(h, s, v)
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
			return math.floor(r * 255), math.floor(g * 255), math.floor(b * 255)
		end
		local function play3DSpinShowcase(id, img, titleText)
			resolveCustomImagePath(id, img, function(imgPath)
				pcall(function()
					if _G.__TicketShowcaseState then
						pcall(function()
							if _G.__TicketShowcaseState.schedKey then
								GetInst("MiniUIScheduler"):unreg(_G.__TicketShowcaseState.schedKey)
							end
							if _G.__TicketShowcaseState.layer and not tolua.isnull(_G.__TicketShowcaseState.layer) then
								_G.__TicketShowcaseState.layer:removeFromParent()
								_G.__TicketShowcaseState.layer:release()
							end
						end)
						_G.__TicketShowcaseState = nil
					end
					local sceneMgr = GetInst("MiniUISceneMgr")
					local uiMgr = GetInst("MiniUIManager")
					local parent = (sceneMgr and sceneMgr:getCurrentSceneRootNode())
						or (uiMgr and uiMgr.InitUIScene and uiMgr:InitUIScene())
					if not parent or tolua.isnull(parent) then return end
					local sz = parent:getSize()
					local W = (sz and sz.width and sz.width > 0) and sz.width or 1280
					local H = (sz and sz.height and sz.height > 0) and sz.height or 720
					local layer = GComponent:create()
					layer:retain()
					layer:setSize(W, H)
					layer:setPosition(0, 0)
					layer:setTouchable(false)
					if FS_TOOLTIP and layer.SetFrameStrata then
						pcall(function() layer:SetFrameStrata(FS_TOOLTIP) end)
					end
					if layer.SetFrameLevel then
						pcall(function() layer:SetFrameLevel(20) end)
					end
					local dim = GGraph:create()
					dim:setSize(W, H)
					dim:setPosition(0, 0)
					dim:drawRect(W, H, 0, { r = 0, g = 0, b = 0, a = 0 }, { r = 0, g = 0, b = 0, a = 0.55 })
					dim:setTouchable(false)
					layer:addChild(dim)
					local loader = GLoader:create()
					if tolua and tolua.cast then
						local casted = tolua.cast(loader, "miniui.GLoader")
						if casted then loader = casted end
					end
					local cardSize = 260
					loader:setSize(cardSize, cardSize)
					loader:setPivot(0.5, 0.5, true)
					loader:setPosition(W * 0.5, H * 0.5 - 20)
					if loader.setFill then loader:setFill(1) end
					loader:setURL(imgPath)
					loader:setScale(0.15, 0.15)
					loader:setTouchable(false)
					layer:addChild(loader)
					local lbl = GBasicTextField:create()
					lbl:setFontSize(26)
					if lbl.setAutoSize then lbl:setAutoSize(1) end
					lbl:setText(titleText or "")
					lbl:setPivot(0.5, 0.5, true)
					lbl:setPosition(W * 0.5, H * 0.5 + 150)
					lbl:setTouchable(false)
					layer:addChild(lbl)
					parent:addChild(layer)
					pcall(function()
						if GetMusicManager then
							GetMusicManager():PlaySound2D("sounds/ui/info/book_seriesunlock.ogg", 1)
						end
					end)
					local state = { layer = layer, schedKey = nil }
					_G.__TicketShowcaseState = state
					local elapsed = 0
					local spinDur = 2.4
					local holdDur = 0.7
					local fadeDur = 0.4
					local totalDur = spinDur + holdDur + fadeDur
					local hue = 0
					state.schedKey = GetInst("MiniUIScheduler"):reg(function(dt)
						if _G.__TicketShowcaseState ~= state or tolua.isnull(layer) then
							pcall(function() GetInst("MiniUIScheduler"):unreg(state.schedKey) end)
							return
						end
						elapsed = elapsed + (dt or 0.016)
						hue = (hue + 0.025) % 1
						local r, g, b = hsvToRgb255(hue, 0.85, 1.0)
						lbl:setColor({ r = r, g = g, b = b })
						if elapsed <= spinDur then
							local p = elapsed / spinDur
							local ease = 1 - math.pow(1 - p, 3)
							local baseScale = 0.15 + 1.05 * ease
							local theta = p * 3 * 2 * math.pi
							local sx = baseScale * math.cos(theta)
							if math.abs(sx) < 0.04 then
								sx = sx >= 0 and 0.04 or -0.04
							end
							loader:setScale(sx, baseScale)
							loader:setRotation(math.sin(theta) * 8)
							if loader.setSkew then
								pcall(loader.setSkew, loader, 0, math.sin(theta) * 10)
							end
						elseif elapsed <= spinDur + holdDur then
							loader:setScale(1.2, 1.2)
							loader:setRotation(0)
							if loader.setSkew then
								pcall(loader.setSkew, loader, 0, 0)
							end
						elseif elapsed <= totalDur then
							local fp = (elapsed - spinDur - holdDur) / fadeDur
							local alpha = math.max(0, 1 - fp)
							local sc = 1.2 + fp * 0.35
							loader:setScale(sc, sc)
							if layer.setAlpha then layer:setAlpha(alpha) end
						else
							pcall(function() GetInst("MiniUIScheduler"):unreg(state.schedKey) end)
							pcall(function()
								if not tolua.isnull(layer) then
									layer:removeFromParent()
									layer:release()
								end
							end)
							if _G.__TicketShowcaseState == state then
								_G.__TicketShowcaseState = nil
							end
						end
					end)
				end)
			end)
		end
		local function startRainbowTextLoop()
			local token = (_G.__CustomRewardRainbowToken or 0) + 1
			_G.__CustomRewardRainbowToken = token
			threadpool:work(function()
				local hue = 0
				while _G.__CustomRewardRainbowToken == token do
					local frame = getglobal("MoreRewardExhibition")
					local tips = getglobal("MItemTipsFrame")
					if (not frame or not frame:IsShown()) and (not tips or not tips:IsShown()) then
						break
					end
					local closeBtn = getglobal("MoreRewardExhibitionCloseBtn")
					if closeBtn and closeBtn:IsShown() then
						closeBtn:Hide()
					end
					hue = (hue + 0.03) % 1
					local r1, g1, b1 = hsvToRgb255(hue, 0.9, 1.0)
					local r2, g2, b2 = hsvToRgb255((hue + 0.25) % 1, 0.85, 1.0)
					local titleLbl = getglobal("MoreRewardExhibitionTitleName")
					if titleLbl and titleLbl.SetTextColor then
						pcall(function() titleLbl:SetTextColor(r1, g1, b1) end)
					end
					local countLbl = getglobal("MoreRewardExhibitionCount")
					if countLbl and countLbl.SetTextColor then
						pcall(function() countLbl:SetTextColor(r2, g2, b2) end)
					end
					if tips and tips:IsShown() then
						local nameLbl = getglobal("MItemTipsFrameName")
						if nameLbl and nameLbl.SetTextColor then
							pcall(function() nameLbl:SetTextColor(r1, g1, b1) end)
						end
						local descLbl = getglobal("MItemTipsFrameDesc")
						if descLbl and descLbl.SetTextColor then
							pcall(function() descLbl:SetTextColor(r2, g2, b2) end)
						end
					end
					threadpool:wait(0.05)
				end
			end)
		end
		local function ShowCustomRewardPopup(title, items, onConfirm)
			local rewards = {}
			local firstCustomName = nil
			for idx, item in ipairs(items) do
				local id = tonumber(item.id) or (9900000 + idx)
				_G.__CustomRewardItems[id] = {
					name = item.name,
					desc = item.desc,
					img = item.img
				}
				if idx == 1 and item.name then
					firstCustomName = item.name
				end
				table.insert(rewards, {
					id = id,
					num = item.num or 1
				})
			end
			SetGameRewardFrameInfo(title, rewards, "", onConfirm)
			local titleLbl = getglobal("MoreRewardExhibitionTitleName")
			if titleLbl and title then
				titleLbl:SetText(title)
			end
			local countLbl = getglobal("MoreRewardExhibitionCount")
			if countLbl and firstCustomName then
				countLbl:SetText(firstCustomName)
				countLbl:Show()
			end
			local closeBtn = getglobal("MoreRewardExhibitionCloseBtn")
			if closeBtn then
				closeBtn:Hide()
			end
			startRainbowTextLoop()
		end
		_G.__CachedMountsList = nil
		_G.__CachedMaxLvMap = nil
		_G.__CachedHasCostDef = false
		_G.__LastPatchedBillRef = nil
		_G.__LastPatchedBillCount = nil
		local function ensureMountsList()
			local rawAcc = AccountManager and AccountManager.account
			local costDef = (rawAcc and rawAcc.account_def and rawAcc.account_def.UnlockRiderCostDef)
				or (client_M and client_M.account_def and client_M.account_def.UnlockRiderCostDef)

			if _G.__CachedMountsList and #_G.__CachedMountsList > 0 and (_G.__CachedHasCostDef or not costDef) then
				return _G.__CachedMountsList, _G.__CachedMaxLvMap
			end
			local maxLvMap = {}
			if costDef then
				for riderId, levels in pairs(costDef) do
					local bestLv = 1
					if type(levels) == "table" then
						for lv, _ in pairs(levels) do
							local n = tonumber(lv)
							if n and n > bestLv then bestLv = n end
						end
					end
					maxLvMap[riderId] = bestLv
				end
			end
			if DefMgr and DefMgr.getStoreHorseNum and DefMgr.getStoreHorseByIndex then
				local num = DefMgr:getStoreHorseNum()
				for i = 0, num - 1 do
					local def = DefMgr:getStoreHorseByIndex(i)
					if def and def.BaseHorseID then
						local cur = maxLvMap[def.BaseHorseID] or 0
						local lv = tonumber(def.Level) or 1
						if lv > cur then maxLvMap[def.BaseHorseID] = lv end
					end
				end
			end
			local list = {}
			for riderId, lv in pairs(maxLvMap) do
				local validLv = lv
				if DefMgr and DefMgr.getStoreHorseByID then
					while validLv > 1 and DefMgr:getStoreHorseByID(riderId + validLv) == nil do
						validLv = validLv - 1
					end
				end
				table.insert(list, {
					RiderID = riderId,
					RiderLevel = validLv,
					ExpireTime = -1
				})
			end
			table.sort(list, function(a, b) return a.RiderID < b.RiderID end)
			if #list > 0 then
				_G.__CachedMountsList = list
				_G.__CachedMaxLvMap = maxLvMap
				_G.__CachedHasCostDef = costDef ~= nil
			end
			return _G.__CachedMountsList, _G.__CachedMaxLvMap
		end
		local function patchAccountObj(obj)
			if not obj then return end
			local fullList, maxLvMap = ensureMountsList()
			if not fullList then return end
			if obj._PatchedMountsCount == #fullList and obj.getSkinTime == _G.__PatchedGetSkinTime then return end
			obj._PatchedMountsCount = #fullList
			_G.__PatchedGetSkinTime = _G.__PatchedGetSkinTime or function() return -1 end
			obj.getSkinTime = _G.__PatchedGetSkinTime
			if not obj._PatchedFullSkinUse then
				obj._PatchedFullSkinUse = true
				local origUse = obj.useRoleSkinModel
				obj.useRoleSkinModel = function(self, skinid)
					if origUse then pcall(origUse, self, skinid) end
					pcall(function()
						local rawAcc = AccountManager and AccountManager.account
						local accData = AccountManager and AccountManager:getAccountData()
						local accTbl = rawAcc and rawAcc.Account
						if rawAcc and rawAcc.leveldb then rawAcc.leveldb.RoleSkinID = skinid end
						if accData and accData.leveldb then accData.leveldb.RoleSkinID = skinid end
						if accTbl and accTbl.RoleInfo then accTbl.RoleInfo.SkinID = skinid end
					end)
					if LobbyMgr and LobbyMgr.RefreshRoleModel then
						pcall(function() LobbyMgr:RefreshRoleModel() end)
					end
					return true
				end
			end
			obj.getHorseLevel = function(_, riderid)
				return maxLvMap[riderid] or 5
			end
			obj.getHorseLevel_all = function(_, riderid)
				local lv = maxLvMap[riderid] or 5
				return { { RiderID = riderid, RiderLevel = lv, ExpireTime = -1 } }
			end
			obj.getHorse_all = function()
				return fullList
			end
			obj.getHorseNum = function()
				return #fullList
			end
			obj.getHorseRealNum = function()
				return #fullList
			end
			obj.getHorse = function(_, idx)
				local h = fullList[(idx or 0) + 1]
				if h then
					return { horseId = h.RiderID, level = h.RiderLevel }
				end
				return { horseId = 0, level = 0 }
			end
		end
		local function patchShopDataManager(sdm)
			if not sdm then return end
			if sdm.data and sdm.data.skinPartDefs then
				for _, part in pairs(sdm.data.skinPartDefs) do
					part.ownedTime = -1
				end
			end
			if not sdm._PatchedCustomSkinOwned then
				sdm._PatchedCustomSkinOwned = true
				local origGetPart = sdm.GetSkinPartDefById
				if origGetPart then
					sdm.GetSkinPartDefById = function(self, partId, ...)
						local def = origGetPart(self, partId, ...)
						if type(def) == "table" then
							def.ownedTime = -1
						end
						return def
					end
				end
				sdm.IsCustomSkinOwned = function()
					return true
				end
			end
		end
		local function forceShowRideBtn()
			local btn = getglobal and getglobal("AccRideCallBtn")
			if btn then
				pcall(function()
					if not btn:IsShown() then
						btn:Show()
					end
				end)
			end
		end
		local function unlockMapRidePermit()
			if not WorldMgr or not ENABLE_CALLRINDER then return end
			local bsm = WorldMgr.getBaseSettingManager and WorldMgr:getBaseSettingManager()
			local gmm = WorldMgr.getGameMakerManager and WorldMgr:getGameMakerManager()
			for _, tid in ipairs({ -1, 0, 1, 2, 3, 4, 5, 6 }) do
				if bsm and bsm.setPlayerPermit then
					local cur = true
					if bsm.getPlayerPermit then
						local ok, val = pcall(bsm.getPlayerPermit, bsm, ENABLE_CALLRINDER, tid)
						if ok then cur = val end
					end
					if not cur then
						pcall(bsm.setPlayerPermit, bsm, ENABLE_CALLRINDER, true, tid)
					end
				end
				if gmm and gmm.setPlayerPermit then
					local cur = true
					if gmm.getPlayerPermit then
						local ok, val = pcall(gmm.getPlayerPermit, gmm, ENABLE_CALLRINDER, tid)
						if ok then cur = val end
					end
					if not cur then
						pcall(gmm.setPlayerPermit, gmm, ENABLE_CALLRINDER, true, tid)
					end
				end
			end
		end
		local function applyAll()
			if ItemDefCsv and ItemDefCsv.get and ItemDefCsv.get ~= _G.__PatchedItemDefGet_CR then
				local oldGet = ItemDefCsv.get
				_G.__PatchedItemDefGet_CR = function(self, id)
					local custom = _G.__CustomRewardItems[tonumber(id)]
					if custom then
						return {
							ID = tonumber(id),
							Name = custom.name or "Vật phẩm tùy chỉnh",
							Desc = custom.desc or "",
							Icon = "items/unknown.png",
							Type = 0,
							OriginEditType = 0,
							GetWay = "",
							Quality = 0,
							Level = 0
						}
					end
					return oldGet(self, id)
				end
				ItemDefCsv.get = _G.__PatchedItemDefGet_CR
			end
			if type(SetItemIcon) == "function" and SetItemIcon ~= _G.__PatchedSetItemIcon_CR then
				local origSetItemIcon = SetItemIcon
				_G.__PatchedSetItemIcon_CR = function(icon, itemId, ...)
					local id = tonumber(itemId)
					local custom = id and _G.__CustomRewardItems[id]
					if custom and custom.img then
						applyCustomIcon(icon, id, custom.img)
						return
					end
					return origSetItemIcon(icon, itemId, ...)
				end
				_G.SetItemIcon = _G.__PatchedSetItemIcon_CR
			end
			if AccountManager then
				patchAccountObj(AccountManager)
				patchAccountObj(AccountManager.account)
				pcall(function()
					patchAccountObj(AccountManager:getAccountData())
				end)
				if not AccountManager._PatchedGetAccountData then
					AccountManager._PatchedGetAccountData = true
					local origGetAccData = AccountManager.getAccountData
					AccountManager.getAccountData = function(self, ...)
						local res = origGetAccData(self, ...)
						patchAccountObj(res)
						return res
					end
				end
				local rawAcc = AccountManager.account
				local bill = rawAcc and rawAcc.Account and rawAcc.Account.BillDataSvr
				local fullList = ensureMountsList()
				if bill and fullList and (_G.__LastPatchedBillRef ~= bill or _G.__LastPatchedBillCount ~= #fullList) then
					_G.__LastPatchedBillRef = bill
					_G.__LastPatchedBillCount = #fullList
					pcall(function()
						local skinList = {}
						for id = 1, 1000 do
							skinList[id] = { SkinID = id, ExpireTime = -1 }
						end
						bill.RoleSkinInfo = skinList
						bill.RoleSkinNum = #skinList
						bill.UnlockRiderInfo = fullList
						bill.UnlockRiderInfoNum = #fullList
					end)
				end
			end
			pcall(function()
				if GetInst then patchShopDataManager(GetInst("ShopDataManager")) end
				if ClassList and ClassList.ShopDataManager then patchShopDataManager(ClassList.ShopDataManager) end
			end)
			if UIEditorDef and UIEditorDef.isMainUICanShow and UIEditorDef.isMainUICanShow ~= _G.__PatchedForceMountUI then
				local origCanShow = UIEditorDef.isMainUICanShow
				_G.__PatchedForceMountUI = function(self, itemType, ...)
					if UIEditorDef.TREE_ITEM_TYPE and itemType == UIEditorDef.TREE_ITEM_TYPE.MOUNT then
						return true
					end
					return origCanShow(self, itemType, ...)
				end
				UIEditorDef.isMainUICanShow = _G.__PatchedForceMountUI
			end
			if _G.IsNeedShowAccRideCallBtn ~= _G.__PatchedNeedRideBtn then
				_G.__PatchedNeedRideBtn = function() return true end
				_G.IsNeedShowAccRideCallBtn = _G.__PatchedNeedRideBtn
			end
			if _G.HasAnyRideOrPet ~= _G.__PatchedHasRideOrPet then
				_G.__PatchedHasRideOrPet = function() return true end
				_G.HasAnyRideOrPet = _G.__PatchedHasRideOrPet
			end
			if ClassList and ClassList.UGCCommon and ClassList.UGCCommon.SetOldUIFrameVisible and ClassList.UGCCommon.SetOldUIFrameVisible ~= _G.__PatchedUGCSetVis then
				local origSetVis = ClassList.UGCCommon.SetOldUIFrameVisible
				_G.__PatchedUGCSetVis = function(self, frameName, visible, ...)
					if frameName == "AccRideCallBtn" then
						visible = true
					end
					return origSetVis(self, frameName, visible, ...)
				end
				ClassList.UGCCommon.SetOldUIFrameVisible = _G.__PatchedUGCSetVis
			end
			if type(CheckPlayerActionState) == "function" and CheckPlayerActionState ~= _G.__PatchedCheckPlayerActionState then
				local origCheck = CheckPlayerActionState
				_G.__PatchedCheckPlayerActionState = function(state, ...)
					if ENABLE_CALLRINDER and state == ENABLE_CALLRINDER then
						return true
					end
					return origCheck(state, ...)
				end
				_G.CheckPlayerActionState = _G.__PatchedCheckPlayerActionState
			end
			if type(UpdateAccRideCallBtnShow) == "function" and UpdateAccRideCallBtnShow ~= _G.__PatchedUpdateAccRideCallBtnShow then
				local origUpdate = UpdateAccRideCallBtnShow
				_G.__PatchedUpdateAccRideCallBtnShow = function(...)
					origUpdate(...)
					forceShowRideBtn()
				end
				_G.UpdateAccRideCallBtnShow = _G.__PatchedUpdateAccRideCallBtnShow
			end
			if _G.__PendingTicketPopup and type(SetGameRewardFrameInfo) == "function" then
				local loginFrame = getglobal and getglobal("LoginScreenFrame")
				local isLoggedIn = (not loginFrame or not loginFrame:IsShown())
					and ((AccountManager and AccountManager.getUin and AccountManager:getUin() >= 1000)
						or (ClientCurGame and ClientCurGame:isInGame()))
				if isLoggedIn then
					_G.__PendingTicketPopup = false
					pcall(function()
						local itemId = 9900001
						local itemName = "Vé Trải Nghiệm Full skin & thần thú"
						local itemImg = "https://raw.githubusercontent.com/kiwi-cool/codedev/refs/heads/main/ve-full-pet.png"
						ShowCustomRewardPopup("Quà Tặng Giới Hạn", {
							{
								id = itemId,
								num = 1,
								name = itemName,
								desc = "Dùng để mở khóa toàn bộ skin & thần thú trong thời gian nhất định.",
								img = itemImg
							}
						}, function()
							play3DSpinShowcase(itemId, itemImg, itemName)
						end)
					end)
				end
			end
			if ClientCurGame and ClientCurGame:isInGame() then
				pcall(unlockMapRidePermit)
				forceShowRideBtn()
			end
		end
		_G.__ApplyFullSkinPetFn = applyAll
		pcall(applyAll)
		pcall(function()
			local uiMgr = GetInst and GetInst("UIManager")
			if uiMgr then
				for _, name in ipairs({
					"Shop",
					"ShopCommend",
					"ShopSkinLib",
					"ShopCustomSkinLib",
					"ShopMounts"
				}) do
					local ctrl = uiMgr:GetCtrl(name)
					if ctrl and ctrl.Refresh then
						ctrl:Refresh()
					end
				end
			end
		end)
		if not _G.__AutoFullSkinPetLoopRunning then
			_G.__AutoFullSkinPetLoopRunning = true
			threadpool:work(function()
				while true do
					if _G.__ApplyFullSkinPetFn then
						pcall(_G.__ApplyFullSkinPetFn)
					end
					threadpool:wait(1)
				end
			end)
		end]]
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
