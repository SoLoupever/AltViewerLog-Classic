local addonName, ns = ...

AltViewerLogClassicDB = AltViewerLogClassicDB or {}

_G.AltViewerLogAPI = ns

-- Icône de statut en ligne (Pierre de Foyer) ; repli sur le chemin statique
local _GetItemIconByID = (C_Item and C_Item.GetItemIconByID) or GetItemIcon
ns.ICON_ONLINE_STATUS = (_GetItemIconByID and _GetItemIconByID(6948))
    or "Interface\\Icons\\INV_Misc_Rune_01"
