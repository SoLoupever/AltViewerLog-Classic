local addonName, ns = ...

-- ====================================================
-- CORE/INIT — Namespace de la dépendance Inventaire
-- Lecture : repli sur le noyau (AltViewerLogAPI) via __index.
-- Écriture : toujours locale. L'état du noyau (currentView…)
-- se modifie explicitement via ns.core.
-- ====================================================

local core = _G.AltViewerLogAPI
ns.core = core
setmetatable(ns, { __index = core })

-- Icône de statut en ligne (Pierre de Foyer) ; repli sur le chemin statique
local _GetItemIconByID = (C_Item and C_Item.GetItemIconByID) or GetItemIcon
ns.ICON_ONLINE_STATUS = (_GetItemIconByID and _GetItemIconByID(6948))
    or "Interface\\Icons\\INV_Misc_Rune_01"
