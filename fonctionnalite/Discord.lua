local addonName, ns = ...

-- ====================================================
-- DISCORD — popup avec le lien du serveur Discord
-- Rôle UNIQUE : fournir ns.ShowDiscordDialog().
-- Le bouton sidebar l'appelle après un simple test d'existence :
-- retirer ce fichier ne casse aucun autre module.
-- Pas d'API pour ouvrir une URL : lien pré-sélectionné, prêt pour Ctrl+C.
-- ====================================================

local LINK = "https://discord.gg/2gfEKGAT46"

local dlg

-- Création paresseuse, une seule fois
local function EnsureDialog()
    if dlg then return dlg end

    dlg = CreateFrame("Frame", "AVL_DiscordDialog", UIParent, "BackdropTemplate")
    dlg:SetSize(360, 112)
    dlg:SetPoint("CENTER")
    dlg:SetFrameStrata("DIALOG")
    dlg:SetToplevel(true)
    ns.Skin.Frame(dlg, "window")
    dlg:EnableMouse(true)
    dlg:SetMovable(true)
    dlg:RegisterForDrag("LeftButton")
    dlg:SetScript("OnDragStart", dlg.StartMoving)
    dlg:SetScript("OnDragStop", dlg.StopMovingOrSizing)
    tinsert(UISpecialFrames, "AVL_DiscordDialog") -- fermable à l'Échap

    dlg.title = dlg:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    dlg.title:SetPoint("TOP", 0, -14)

    local close = ns.Skin.CloseButton(dlg, function() dlg:Hide() end)
    close:SetSize(22, 22)
    close:SetPoint("TOPRIGHT", -8, -8)

    dlg.hintFS = dlg:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    dlg.hintFS:SetPoint("TOP", 0, -38)

    local box = CreateFrame("Frame", nil, dlg, "BackdropTemplate")
    box:SetPoint("TOPLEFT", 16, -58)
    box:SetPoint("TOPRIGHT", -16, -58)
    box:SetHeight(22)
    ns.Skin.Frame(box, "input")
    dlg.box = box

    local edit = CreateFrame("EditBox", nil, box)
    edit:SetPoint("TOPLEFT", 6, 0)
    edit:SetPoint("BOTTOMRIGHT", -6, 0)
    edit:SetAutoFocus(false)
    edit:SetFontObject("ChatFontNormal")
    edit:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    edit:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
    dlg.edit = edit

    return dlg
end

-- Chaîné sur CloseModulePopups : la popup se ferme avec les autres
local _prevModuleClose = ns.CloseModulePopups
ns.CloseModulePopups = function()
    if _prevModuleClose then _prevModuleClose() end
    if dlg and dlg:IsShown() then dlg:Hide() end
end

function ns.ShowDiscordDialog()
    EnsureDialog()

    dlg.title:SetTextColor(unpack(ns.Theme.heading))
    -- Textes relus à chaque ouverture (suivent la langue active)
    dlg.title:SetText(ns.L("BTN_DISCORD"))
    dlg.hintFS:SetText(ns.L("DISCORD_HINT"))

    dlg.edit:SetText(LINK)
    dlg:Show()
    dlg:Raise()
    dlg.edit:SetFocus()
    dlg.edit:HighlightText()
end
