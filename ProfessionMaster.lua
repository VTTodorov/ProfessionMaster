-- ProfessionMaster.lua
-- Profession Master - Ascension/WotLK 3.3.5 compatible.

local ADDON = "Profession Master"

if not PM_PROFESSION_DATA then
    if DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage("|cffff3333ProfessionMaster:|r PM_Data.lua did not load. Check that ProfessionMaster.toc lists PM_Data.lua before ProfessionMaster.lua.")
    end
    PM_PROFESSION_DATA = {}
end

ProfessionMasterDB = ProfessionMasterDB or {}
ProfessionMasterDB.selectedProfession = ProfessionMasterDB.selectedProfession or nil
ProfessionMasterDB.compact = ProfessionMasterDB.compact or false
ProfessionMasterDB.minimap = ProfessionMasterDB.minimap or { hide = false, angle = 220 }

local PM = {}
PM.detected = {}
PM.selected = nil
PM.currentTab = "guide"
PM.search = ""
PM.showAll = false

local PROF_ORDER = {
    "Alchemy","Herbalism","Mining","Blacksmithing","Engineering","Enchanting",
    "Tailoring","Leatherworking","Skinning","Jewelcrafting","Inscription",
    "Cooking","First Aid","Fishing"
}

local function Print(msg)
    if DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage("|cff33ff99ProfessionMaster:|r " .. tostring(msg))
    end
end

local function Color(hex, text)
    return "|cff" .. hex .. tostring(text) .. "|r"
end

local function SafeLower(s)
    return string.lower(tostring(s or ""))
end

local function SkillKnown(name)
    return PM.detected[name] ~= nil
end

local function GetBagCount(itemName)
    if not itemName or itemName == "" then return nil end
    local ok, count = pcall(GetItemCount, itemName)
    if ok and count then return count end
    return nil
end

local function StepForSkill(prof, skill)
    local data = PM_PROFESSION_DATA[prof]
    if not data then return nil end
    skill = tonumber(skill or 1) or 1
    local best = nil
    for _, step in ipairs(data.steps or {}) do
        if skill >= step.min and skill < step.max then return step end
        if skill >= step.min then best = step end
    end
    return best or data.steps[1]
end

local function DetectViaGetProfessions()
    if not GetProfessions or not GetProfessionInfo then return end
    local indexes = { GetProfessions() }
    for _, idx in ipairs(indexes) do
        if idx then
            local name, icon, rank, maxRank, numSpells, spelloffset, skillLine = GetProfessionInfo(idx)
            if name and PM_PROFESSION_DATA[name] then
                PM.detected[name] = { rank = rank or 1, maxRank = maxRank or 0, source = "GetProfessions" }
            end
        end
    end
end

local function DetectViaSkillLines()
    if not GetNumSkillLines or not GetSkillLineInfo then return end
    local n = GetNumSkillLines()
    for i = 1, n do
        local name, isHeader, isExpanded, skillRank, numTempPoints, skillModifier, skillMaxRank = GetSkillLineInfo(i)
        if name and not isHeader and PM_PROFESSION_DATA[name] then
            PM.detected[name] = { rank = skillRank or 1, maxRank = skillMaxRank or 0, source = "SkillLine" }
        end
    end
end

local function DetectProfessions()
    PM.detected = {}
    DetectViaGetProfessions()
    DetectViaSkillLines()
    for _, p in ipairs(PROF_ORDER) do
        if PM.detected[p] then
            PM.selected = ProfessionMasterDB.selectedProfession or p
            if not PM_PROFESSION_DATA[PM.selected] then PM.selected = p end
            return
        end
    end
    PM.selected = ProfessionMasterDB.selectedProfession or "Alchemy"
end

local function BuildDetectedLine()
    local parts = {}
    for _, p in ipairs(PROF_ORDER) do
        local d = PM.detected[p]
        if d then table.insert(parts, p .. " " .. (d.rank or "?") .. "/" .. (d.maxRank or "?")) end
    end
    if #parts == 0 then return Color("ff7777", "No professions detected yet. Open your Skills/Professions panel or click 'Show all'.") end
    return Color("cccccc", "Detected: ") .. table.concat(parts, ", ")
end

-- Main frame
local frame = CreateFrame("Frame", "ProfessionMasterFrame", UIParent)
frame:SetWidth(760)
frame:SetHeight(560)
frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
frame:SetMovable(true)
frame:EnableMouse(true)
frame:RegisterForDrag("LeftButton")
frame:SetScript("OnDragStart", function(self) self:StartMoving() end)
frame:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)
frame:Hide()

frame.bg = frame:CreateTexture(nil, "BACKGROUND")
frame.bg:SetAllPoints(frame)
frame.bg:SetTexture(0.025, 0.025, 0.035, 0.94)

frame:SetBackdrop({
    bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    tile = true, tileSize = 16, edgeSize = 16,
    insets = { left = 4, right = 4, top = 4, bottom = 4 }
})
frame:SetBackdropColor(0.02, 0.02, 0.03, 0.96)

local title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOPLEFT", frame, "TOPLEFT", 18, -14)
title:SetText(Color("33ff99", "Profession Master"))

local sub = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -4)
sub:SetWidth(620)
sub:SetJustifyH("LEFT")

local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
close:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -4, -4)
close:SetScript("OnClick", function() frame:Hide() end)

local function MakeButton(name, parent, w, h, text)
    local b = CreateFrame("Button", name, parent, "UIPanelButtonTemplate")
    b:SetWidth(w); b:SetHeight(h); b:SetText(text)
    return b
end

local refreshBtn = MakeButton(nil, frame, 78, 22, "Refresh")
refreshBtn:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -44, -38)

local allBtn = MakeButton(nil, frame, 86, 22, "Show All")
allBtn:SetPoint("RIGHT", refreshBtn, "LEFT", -6, 0)

local profButtons = {}
local left = CreateFrame("Frame", nil, frame)
left:SetPoint("TOPLEFT", frame, "TOPLEFT", 14, -72)
left:SetWidth(180)
left:SetHeight(455)

local right = CreateFrame("Frame", nil, frame)
right:SetPoint("TOPLEFT", left, "TOPRIGHT", 12, 0)
right:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -18, 18)

local tabGuide = MakeButton(nil, right, 86, 24, "Guide")
tabGuide:SetPoint("TOPLEFT", right, "TOPLEFT", 0, 0)
local tabFarm = MakeButton(nil, right, 86, 24, "Farm")
tabFarm:SetPoint("LEFT", tabGuide, "RIGHT", 6, 0)
local tabCraft = MakeButton(nil, right, 86, 24, "Craft")
tabCraft:SetPoint("LEFT", tabFarm, "RIGHT", 6, 0)
local tabShop = MakeButton(nil, right, 100, 24, "Shopping")
tabShop:SetPoint("LEFT", tabCraft, "RIGHT", 6, 0)
local tabAbout = MakeButton(nil, right, 86, 24, "About")
tabAbout:SetPoint("LEFT", tabShop, "RIGHT", 6, 0)

local scroll = CreateFrame("ScrollFrame", "ProfessionMasterMainScrollFrame", right, "UIPanelScrollFrameTemplate")
scroll:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -34)
scroll:SetPoint("BOTTOMRIGHT", right, "BOTTOMRIGHT", -28, 0)

local content = CreateFrame("Frame", nil, scroll)
content:SetWidth(520)
content:SetHeight(1400)
scroll:SetScrollChild(content)

local body = content:CreateFontString(nil, "OVERLAY", "GameFontNormal")
body:SetPoint("TOPLEFT", content, "TOPLEFT", 0, 0)
body:SetWidth(510)
body:SetJustifyH("LEFT")
body:SetJustifyV("TOP")

local function SetSelected(prof)
    if not PM_PROFESSION_DATA[prof] then return end
    PM.selected = prof
    ProfessionMasterDB.selectedProfession = prof
    PM_Update()
end

local function ButtonTextForProfession(prof)
    local d = PM.detected[prof]
    if d then return prof .. " " .. (d.rank or "?") end
    return prof
end

local function RefreshLeftButtons()
    for _, b in ipairs(profButtons) do b:Hide() end
    profButtons = {}
    local y = -2
    local count = 0
    for _, prof in ipairs(PROF_ORDER) do
        if PM.showAll or SkillKnown(prof) or PM.selected == prof then
            count = count + 1
            local b = MakeButton(nil, left, 170, 24, ButtonTextForProfession(prof))
            b:SetPoint("TOPLEFT", left, "TOPLEFT", 0, y)
            b.prof = prof
            b:SetScript("OnClick", function(self) SetSelected(self.prof) end)
            table.insert(profButtons, b)
            y = y - 28
        end
    end
    if count == 0 then
        PM.showAll = true
        RefreshLeftButtons()
    end
end

local function AppendStepLines(lines, step)
    if not step then return end
    table.insert(lines, Color("ffffff", "Skill bracket: ") .. step.min .. "-" .. step.max)
    table.insert(lines, Color("ffffff", "Recommended action: ") .. (step.craft or "N/A"))
    if step.mats then table.insert(lines, Color("ffffff", "Materials: ") .. step.mats) end
    if step.farm then table.insert(lines, Color("ffffff", "Farm: ") .. step.farm) end
    if step.zones then table.insert(lines, Color("ffffff", "Best zones: ") .. step.zones) end
    if step.notes then table.insert(lines, Color("bbbbbb", "Notes: ") .. step.notes) end
end

local function BuildGuideText()
    local prof = PM.selected or "Alchemy"
    local data = PM_PROFESSION_DATA[prof]
    local d = PM.detected[prof]
    local skill = d and d.rank or 1
    local step = StepForSkill(prof, skill)
    local lines = {}
    table.insert(lines, Color("33ff99", prof) .. "  " .. Color("aaaaaa", data.description or ""))
    table.insert(lines, "")
    if d then
        table.insert(lines, Color("ffff00", "Current skill: ") .. (d.rank or "?") .. "/" .. (d.maxRank or "?"))
    else
        table.insert(lines, Color("ffcc66", "This profession is not detected on this character. Showing the full guide."))
    end
    table.insert(lines, "")
    table.insert(lines, Color("ffcc00", "Next best step"))
    AppendStepLines(lines, step)
    table.insert(lines, "")
    table.insert(lines, Color("ffcc00", "Full leveling route"))
    for _, s in ipairs(data.steps or {}) do
        table.insert(lines, "")
        table.insert(lines, Color("ffffff", s.min .. "-" .. s.max .. ": ") .. (s.craft or ""))
        if s.farm then table.insert(lines, "  Farm: " .. s.farm) end
        if s.zones then table.insert(lines, "  Zones: " .. s.zones) end
        if s.mats then table.insert(lines, "  Mats: " .. s.mats) end
    end
    return table.concat(lines, "\n")
end

local function BuildFarmText()
    local prof = PM.selected or "Alchemy"
    local data = PM_PROFESSION_DATA[prof]
    local lines = {}
    table.insert(lines, Color("33ff99", prof .. " farming plan"))
    table.insert(lines, "")
    for _, s in ipairs(data.steps or {}) do
        if s.farm or s.zones then
            table.insert(lines, Color("ffffff", s.min .. "-" .. s.max .. ": ") .. (s.farm or s.craft or "Farm materials"))
            table.insert(lines, "  Zones: " .. (s.zones or "Use current-level zones"))
            if s.notes then table.insert(lines, "  Tip: " .. s.notes) end
            table.insert(lines, "")
        end
    end
    return table.concat(lines, "\n")
end

local function BuildCraftText()
    local prof = PM.selected or "Alchemy"
    local data = PM_PROFESSION_DATA[prof]
    local d = PM.detected[prof]
    local skill = d and d.rank or 1
    local lines = {}
    table.insert(lines, Color("33ff99", prof .. " crafting plan"))
    table.insert(lines, "")
    if data.type == "gather" then
        table.insert(lines, "This is a gathering profession, so there are no craft recipes to queue.")
        table.insert(lines, "Use the Farm tab for zone routes.")
        return table.concat(lines, "\n")
    end
    table.insert(lines, Color("ffcc00", "Recommended now"))
    AppendStepLines(lines, StepForSkill(prof, skill))
    table.insert(lines, "")
    table.insert(lines, Color("ffcc00", "Crafting route"))
    for _, s in ipairs(data.steps or {}) do
        table.insert(lines, "")
        table.insert(lines, Color("ffffff", s.min .. "-" .. s.max .. ": ") .. (s.craft or ""))
        if s.mats then table.insert(lines, "  Required: " .. s.mats) end
        if s.notes then table.insert(lines, "  Note: " .. s.notes) end
    end
    table.insert(lines, "")
    table.insert(lines, Color("aaaaaa", "Tip: Ascension realms can have custom recipes/economies. Prefer the cheapest orange/yellow recipe if your trainer list differs."))
    return table.concat(lines, "\n")
end

local function BuildShopText()
    local prof = PM.selected or "Alchemy"
    local data = PM_PROFESSION_DATA[prof]
    local lines = {}
    table.insert(lines, Color("33ff99", prof .. " shopping list"))
    table.insert(lines, "")
    if not data.shopping or #data.shopping == 0 then
        table.insert(lines, "This profession mostly farms directly. Use the Farm tab for route targets.")
        return table.concat(lines, "\n")
    end
    table.insert(lines, Color("cccccc", "Counts use your bags/bank if the client can resolve the item name."))
    table.insert(lines, "")
    for _, item in ipairs(data.shopping) do
        local count = GetBagCount(item)
        if count then
            table.insert(lines, Color("ffffff", item) .. ": " .. count)
        else
            table.insert(lines, Color("ffffff", item))
        end
    end
    table.insert(lines, "")
    table.insert(lines, Color("aaaaaa", "For the exact amount, use the Guide/Craft tabs bracket-by-bracket. This list is intentionally broad so it remains useful across realm economy changes."))
    return table.concat(lines, "\n")
end

local function BuildAboutText()
    return Color("33ff99", "Profession Master") .. "\n\n" ..
        "Ascension/WotLK-compatible profession helper.\n\n" ..
        Color("ffffff", "Features:\n") ..
        "- Auto-detects your character professions using WotLK skill APIs.\n" ..
        "- Falls back to old skill-line detection if needed.\n" ..
        "- Shows the best current bracket based on your skill.\n" ..
        "- Includes farm zones, craft targets, notes, and broad shopping lists.\n" ..
        "- Includes Herbalism, Alchemy, Mining, Blacksmithing, Engineering, Enchanting, Tailoring, Leatherworking, Skinning, Jewelcrafting, Inscription, Cooking, First Aid, and Fishing.\n" ..
        "- Minimap button and slash commands.\n\n" ..
        Color("ffffff", "Commands:\n") ..
        "/hag - toggle window\n" ..
        "/professionmaster - toggle window\n" ..
        "/haguide - toggle window\n" ..
        "/hag all - show all professions\n" ..
        "/hag detected - show detected only\n" ..
        "/hag reset - reset window/minimap settings\n\n" ..
        Color("aaaaaa", "Note: Ascension can have custom profession systems and custom recipes. This addon gives safe, practical routes and adapts to your detected skill, but trainer availability and realm economy may vary.")
end

function PM_Update()
    DetectProfessions()
    RefreshLeftButtons()
    sub:SetText(BuildDetectedLine())
    allBtn:SetText(PM.showAll and "Detected" or "Show All")
    local text
    if PM.currentTab == "farm" then text = BuildFarmText()
    elseif PM.currentTab == "craft" then text = BuildCraftText()
    elseif PM.currentTab == "shop" then text = BuildShopText()
    elseif PM.currentTab == "about" then text = BuildAboutText()
    else text = BuildGuideText() end
    body:SetText(text)
    content:SetHeight(math.max(900, (strlen(text or "") / 55) * 18))
end

refreshBtn:SetScript("OnClick", function() PM_Update(); Print("refreshed profession data.") end)
allBtn:SetScript("OnClick", function() PM.showAll = not PM.showAll; PM_Update() end)

tabGuide:SetScript("OnClick", function() PM.currentTab = "guide"; PM_Update() end)
tabFarm:SetScript("OnClick", function() PM.currentTab = "farm"; PM_Update() end)
tabCraft:SetScript("OnClick", function() PM.currentTab = "craft"; PM_Update() end)
tabShop:SetScript("OnClick", function() PM.currentTab = "shop"; PM_Update() end)
tabAbout:SetScript("OnClick", function() PM.currentTab = "about"; PM_Update() end)

-- Minimap button
local mini = CreateFrame("Button", "ProfessionMasterMinimapButton", Minimap)
mini:SetWidth(32); mini:SetHeight(32)
mini:SetFrameStrata("MEDIUM")
mini:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
mini:SetPoint("TOPLEFT", Minimap, "TOPLEFT", 0, 0)

local overlay = mini:CreateTexture(nil, "OVERLAY")
overlay:SetWidth(53); overlay:SetHeight(53)
overlay:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
overlay:SetPoint("TOPLEFT", mini, "TOPLEFT", 0, 0)

local icon = mini:CreateTexture(nil, "BACKGROUND")
icon:SetWidth(20); icon:SetHeight(20)
icon:SetTexture("Interface\\Icons\\Trade_Alchemy")
icon:SetPoint("CENTER", mini, "CENTER", 0, 0)

local function UpdateMinimapPosition()
    local angle = ProfessionMasterDB.minimap.angle or 220
    local x = cos(angle) * 80
    local y = sin(angle) * 80
    mini:SetPoint("CENTER", Minimap, "CENTER", x, y)
    if ProfessionMasterDB.minimap.hide then mini:Hide() else mini:Show() end
end

mini:RegisterForClicks("LeftButtonUp", "RightButtonUp")
mini:SetScript("OnClick", function(self, button)
    if button == "RightButton" then
        ProfessionMasterDB.minimap.hide = true
        self:Hide()
        Print("minimap button hidden. Type /hag minimap to show it again.")
    else
        if frame:IsShown() then frame:Hide() else PM_Update(); frame:Show() end
    end
end)

mini:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:SetText("Profession Master")
    GameTooltip:AddLine("Left-click: open guide", 1, 1, 1)
    GameTooltip:AddLine("Right-click: hide minimap button", 1, 1, 1)
    GameTooltip:Show()
end)
mini:SetScript("OnLeave", function() GameTooltip:Hide() end)

mini:SetMovable(true)
mini:RegisterForDrag("LeftButton")
mini:SetScript("OnDragStart", function(self) self:StartMoving() end)
mini:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    local mx, my = Minimap:GetCenter()
    local px, py = self:GetCenter()
    if mx and my and px and py then
        ProfessionMasterDB.minimap.angle = math.deg(math.atan2(py - my, px - mx))
    end
    UpdateMinimapPosition()
end)

local function Toggle()
    PM_Update()
    if frame:IsShown() then frame:Hide() else frame:Show() end
end

local function SlashHandler(msg)
    msg = SafeLower(msg)
    if msg == "all" then
        PM.showAll = true; PM_Update(); frame:Show(); return
    elseif msg == "detected" then
        PM.showAll = false; PM_Update(); frame:Show(); return
    elseif msg == "minimap" then
        ProfessionMasterDB.minimap.hide = false; UpdateMinimapPosition(); Print("minimap button shown."); return
    elseif msg == "reset" then
        ProfessionMasterDB.selectedProfession = nil
        ProfessionMasterDB.minimap = { hide = false, angle = 220 }
        PM.showAll = false
        frame:ClearAllPoints(); frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
        UpdateMinimapPosition(); PM_Update(); Print("settings reset."); return
    elseif msg ~= "" and PM_PROFESSION_DATA[msg] then
        SetSelected(msg); frame:Show(); return
    end
    Toggle()
end

SLASH_PROFESSIONMASTER1 = "/hag"
SLASH_PROFESSIONMASTER2 = "/professionmaster"
SLASH_PROFESSIONMASTER3 = "/haguide"
SLASH_PROFESSIONMASTER4 = "/pm"
SlashCmdList["PROFESSIONMASTER"] = SlashHandler

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_LOGIN")
events:RegisterEvent("SKILL_LINES_CHANGED")
events:RegisterEvent("TRADE_SKILL_SHOW")
events:SetScript("OnEvent", function(self, event)
    DetectProfessions()
    if event == "PLAYER_LOGIN" then
        UpdateMinimapPosition()
        PM_Update()
        Print("loaded. Type /hag or click the minimap button.")
    elseif frame:IsShown() then
        PM_Update()
    end
end)
