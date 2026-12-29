local addonName, ns = ...

-- ====================================================
-- CORE/MINIMAP — Icône minimap (LibDBIcon)
-- Rôle UNIQUE : enregistrer l'icône minimap.
-- ====================================================

function ns.InitMinimap()
    local LDB       = LibStub("LibDataBroker-1.1", true)
    local LibDBIcon = LibStub("LibDBIcon-1.0", true)
    if not LDB or not LibDBIcon then return end
    -- LibDBIcon attend un objet LibDataBroker (nil si le nom est déjà pris)
    local broker = LDB:NewDataObject("AltViewerLog", {
        type = "launcher",
        icon = "Interface\\AddOns\\AltViewerLog-Classic\\Assets\\Logo_Alt.blp",
        OnTooltipShow = function(tooltip)
            tooltip:AddLine("|cffffd700AltViewerLog|r")
            tooltip:AddLine("|cffffffff" .. ns.L("MINIMAP_SUBTITLE") .. "|r")
            tooltip:AddLine(" ")
            tooltip:AddLine("|cff808080" .. ns.L("MINIMAP_CLICK") .. "|r")
        end,
        OnClick = function() ns.ToggleMainFrame() end,
    }) or LDB:GetDataObjectByName("AltViewerLog")
    LibDBIcon:Register("AltViewerLog", broker, AltViewerLogClassicDB.minimap)
end
