------- Outfits Only Unlocker | V1.0 | RE9 -------
-- Based on "Bonus Content Unlocker" V1.3 by WuhanBiohazard (nexusmods.com/residentevilrequiem/mods/55)
-- Unlocks outfits only: no weapons, items, infinite ammo, artworks, models, charms, filters, modes or CP.

if reframework:get_game_name() ~= "re9" then return end

-- Outfits sold in the Special Content shop. The shop's own "Costume" category is not used,
-- because it also contains gameplay accessories for Leon Must Die Forever.
local ShopOutfits = {
	bo10_03_000 = "R.P.D. Uniform (Leon)",
	bo10_03_001 = "FBI Attire (Grace)",
}
-- Outfits in Bonus Settings: bo99_00_0xx = Leon, bo99_00_1xx = Grace
local OutfitPattern = "^bo99_00_[01]%d%d$"
-- How the base game's own outfits are linked. DLC outfits use other link types;
-- the game unlocks those itself when the DLC is owned, so they are left alone.
local BaseGameLinks = { ID000 = true, ID001 = true, ID002 = true }

local function Log(Text) log.info("[Outfits Only Unlocker] " .. Text) end

local function IDName(ID) -- Text name of a BonusID/LinkTypeID, or nil if it can't be read
	if not ID then return nil end
	local Name = ID["_Name"]
	if Name == nil then return nil end
	if type(Name) ~= "string" then Name = Name:call("ToString") end
	return Name
end

local function ForEach(List, Callback)
	if not List then return end
	local Slot = 0 -- ipairs don't work right
	while List[Slot] do
		Callback(List[Slot])
		Slot = Slot + 1
	end
end

local function UnlockShopOutfit(Item)
	local Name = IDName(Item["_BonusID"])
	if not Name or not ShopOutfits[Name] then return end
	if not Item["_PurchaseUnlocked"] then
		Item:unlockPurchase(); Item["_PurchaseUnlocked"] = true
	end
	if not Item["_AcquisitionUnlocked"] then
		Item:unlockAcquire(); Item["_AcquisitionUnlocked"] = true
	end
	if not Item["_Received"] then
		Item:tryReceived(); Item["_Received"] = true
	end
	Log("Shop outfit unlocked: " .. Name .. " " .. ShopOutfits[Name])
end

local function UnlockSettingsOutfit(Item)
	local Name = IDName(Item["_BonusID"])
	if not Name or not Name:find(OutfitPattern) then return end
	local Link = IDName(Item["_LinkTypeID"])
	if not Link or not BaseGameLinks[Link] then
		Log("Skipped DLC outfit: " .. Name .. " (" .. tostring(Link) .. ")")
		return
	end
	if not Item["_Unlocked"] then Item["_Unlocked"] = true end
	Log("Outfit unlocked: " .. Name)
end

local UnlockerRan = false
local function UnlockOutfits()
	local Shop = sdk.get_managed_singleton("app.EXShopManager")
	local Bonus = sdk.get_managed_singleton("app.BonusManager")
	if not Shop or not Bonus then return end -- Not ready, try again next time the menu opens
	UnlockerRan = true
	ForEach(Shop:getItemContexts(), UnlockShopOutfit)
	ForEach(Bonus:getSpecialConfigContexts(), function(Config)
		ForEach(Config["_ItemDataList"], UnlockSettingsOutfit)
	end)
end

sdk.hook(sdk.find_type_definition("app.UI1010GuiBehavior"):get_method("onOpenStart"), -- Main Menu opening
	function()
		if UnlockerRan then return end
		local Ok, Error = pcall(UnlockOutfits)
		if not Ok then Log("Error: " .. tostring(Error)) end
	end
)
