local _, ns = ...

ns.locales = {}

-- ====================================================
-- TRADUCTIONS FRANÇAISES (frFR) — Inventaire
-- ====================================================
ns.locales["frFR"] = {
    SETTINGS_INV_TITLE = "Inventaire",
    GEAR_TITLE       = "Stuff & Gear",
    TOTAL_GOLD        = "Total or :",
    TOTAL_TIME       = "Temps total : ",
    TOTAL_CHARS       = "Total personnages :",
    BTN_SEARCH       = "Recherche",
    NO_RESULTS       = "Aucun objet trouvé.",
    SEARCH_TEXT      = "Rechercher...",
    SEARCH_RESULTS   = "résultats",
    BAG_NAME         = "Sac %d",
    BAG_REAGENT      = "Sac de Composants",
    BANK_MAIN        = "Banque Principale",
    BANK_REAGENT     = "Banque de Composants",
    BANK_BAG         = "Sac de Banque %d",
    SECTION_BANK     = "Banque",
    TOTAL_TIME       = "Temps total : ",
    BANK_INLINE_MODE  = "Ouvrir la banque dans la fenêtre au lieu d'une fenêtre séparée",
    BTN_BANK          = "Banque",
    BANK_NO_DATA      = "Aucune donnée de banque.\nVisite un banquier pour scanner.",
    BAG_VIEW_TITLE    = "Inventaire de %s",
    FILTER_ALL         = "Tout",
    FILTER_HEAD        = "Tête (emplacement)",
    FILTER_CLOAK       = "Dos (Cape)",
    FILTER_CONSUMABLE  = "Consommable",
    FILTER_WEAPON      = "Arme",
    FILTER_ARMOR       = "Armure",
    FILTER_CLOTH       = "Tissu",
    FILTER_LEATHER     = "Cuir",
    FILTER_MAIL        = "Maille",
    FILTER_PLATE       = "Plaques",
    FILTER_QUEST       = "Quête",
    FILTER_REAGENT     = "Composant",
    BTN_GEAR         = "Stuff",
    GEAR_SUBTITLE    = "Équipement du personnage",
    GEAR_SLOT_1      = "Tête",
    GEAR_SLOT_2      = "Cou",
    GEAR_SLOT_3      = "Épaules",
    GEAR_SLOT_5      = "Torse",
    GEAR_SLOT_6      = "Ceinture",
    GEAR_SLOT_7      = "Jambes",
    GEAR_SLOT_8      = "Pieds",
    GEAR_SLOT_9      = "Poignets",
    GEAR_SLOT_10     = "Mains",
    GEAR_SLOT_11     = "Bague 1",
    GEAR_SLOT_12     = "Bague 2",
    GEAR_SLOT_13     = "Bijou 1",
    GEAR_SLOT_14     = "Bijou 2",
    GEAR_SLOT_15     = "Dos",
    GEAR_SLOT_16     = "Main droite",
    GEAR_SLOT_17     = "Main gauche",
    GEAR_NO_CHAR_DATA = "Aucune donnée. Connectez-vous sur ce personnage.",
    GEAR_NOT_SCANNED  = "Équipement non encore scanné.\nReconnectez-vous sur ce personnage pour le scanner.",
    SLASH_DEBUG_BAGS        = "AltViewerLog Debug — Sacs :",
    SLASH_DEBUG_BAG_LINE    = "  Sac |cffffd700%d|r : %d emplacements / %d objets",
    DBG_GOLD_HEADER      = "|cffd4af37[AVL] Débogage de l'or — %s|r  Légende : |cff55ff55[LIVE]|r=connecté  |cffffd700[SAVE]|r=sauvegardé  |cff888888[ZERO]|r=0g  |cffff4444[NIL]|r=jamais scanné",
    DBG_DB_NOT_FOUND     = "|cffff4444  [ERREUR] ViewerLogClassicDB introuvable — ViewerLog est-il actif ?|r",
    DBG_CHARS_HEADER     = "|cffcccccc  PERSONNAGES (%d)|r",
    DBG_NEVER_SCANNED    = "|cffff4444jamais scanné|r",
    DBG_DB_UPDATE_NOTE   = " |cffff9900← DB=%s (sera mis à jour)|r",
    DBG_CHAR_SUBTOTAL    = "  %s Sous-total persos : %s  |cff888888(%d perso(s) avec données)|r",
    DBG_GRAND_TOTAL        = "  |cffd4af37GRAND TOTAL|r  →  %s",
    DBG_APPROX_GOLD        = "  |cff888888soit environ %d po en valeur arrondie|r",
    DBG_NIL_VALUE          = "|cffff4444nil|r",
    DBG_NEGATIVE_SUFFIX    = " (négatif ?)",
    GOLD_ABBR    = "po",
    SILVER_ABBR  = "pa",
    COPPER_ABBR  = "pc",
}

-- ====================================================
-- FONCTION DE TRADUCTION
-- ====================================================
-- Clés propres à l'Inventaire d'abord, repli sur le noyau sinon.
function ns.L(key)
    local t = ns.locales[ns.core.GetLang()] or ns.locales["enUS"]
    return t[key] or ns.core.L(key)
end
