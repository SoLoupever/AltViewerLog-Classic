local _, ns = ...

ns.locales = {}

-- ====================================================
-- TRADUCTIONS FRANÇAISES (frFR)
-- ====================================================
ns.locales["frFR"] = {
    -- Paramètres & gestion
    -- Interface / thèmes
    UI_TITLE         = "ALTVIEWERLOG",
    UI_AUTHOR        = "By Soloup_ever",
    LANG_NAME_FR     = "Français",
    LANG_NAME_EN     = "English",
    THEME_NAME_AVL      = "AltViewerLog",
    THEME_NAME_BLIZZARD = "Blizzard",

    SETTINGS_TITLE   = "Paramètres et Gestion",
    LANG_TITLE       = "Langue de l'addon :",
    THEME_TITLE              = "Thème de l'interface :",
    EXPANSION_FILTER_TITLE   = "Affichage des extensions",
    EXPANSION_FILTER_TOOLTIP = "Afficher / masquer les extensions",
    EXPANSION_SHOW_ALL       = "Tout afficher",
    EXPANSION_HIDE_ALL       = "Tout masquer",
    EXPANSION_CLOSE          = "Fermer",
    RELOAD_REQUIRED  = "Rechargement de l'interface requis",

    -- Onglets sidebar
    BTN_SETTINGS     = "Paramètres",
    BTN_PROFESSIONS  = "Métiers",
    BTN_GRAPH        = "Graphique",
    BTN_DISCORD      = "Discord",
    DISCORD_HINT     = "Sélectionne tout (Ctrl+A) puis copie (Ctrl+C).",

    -- Vue personnages
    NO_DATA          = "Aucune donnée disponible",

    -- Barre du bas

    -- Recherche et Sacs

    -- Divers
    TIME_FORMAT      = "%d j %d h %d m",
    CLASS_WARRIOR    = "Guerrier",
    CLASS_PALADIN    = "Paladin",
    CLASS_HUNTER     = "Chasseur",
    CLASS_ROGUE      = "Voleur",
    CLASS_PRIEST     = "Prêtre",
    CLASS_DEATHKNIGHT= "Chevalier de la mort",
    CLASS_SHAMAN     = "Chaman",
    CLASS_MAGE       = "Mage",
    CLASS_WARLOCK    = "Démoniste",
    CLASS_MONK       = "Moine",
    CLASS_DRUID      = "Druide",
    CLASS_DEMONHUNTER= "Chasseur de démons",
    CLASS_EVOKER     = "Évocateur",

    -- Plugin Métiers
    SCAN_BTN          = "Scanner mes métiers",
    NO_CHARS          = "Aucun personnage trouvé.",
    LEVEL_SHORT       = "Niv. ",
    -- Paramètres
    CAT_MODE          = "Afficher les sacs par catégorie d'item (au lieu de sac par sac)",
    DEBUG_MODE        = "Mode debug — afficher les messages internes dans le chat",
    -- Banque
    CHAR_SWITCH_TT    = "Changer de personnage",
    -- Vue sacs par catégorie
    CAT_AUTRE         = "Autre",

    -- Catégories d'objets Blizzard, traduites selon la langue de l'addon
    -- (utilisées quand elle diffère de celle du client ; sinon l'API WoW
    -- fait foi). Clés stables par classID / sous-classe. Non couvert →
    -- repli sur la chaîne de l'API.
    ICAT_0  = "Consommable",
    ICAT_1  = "Conteneur",
    ICAT_2  = "Arme",
    ICAT_3  = "Gemme",
    ICAT_4  = "Armure",
    ICAT_5  = "Composant",
    ICAT_7  = "Artisanat",
    ICAT_8  = "Amélioration d'objet",
    ICAT_9  = "Recette",
    ICAT_12 = "Quête",
    ICAT_13 = "Clé",
    ICAT_15 = "Divers",
    ICAT_16 = "Glyphe",
    ICAT_19 = "Métier",
    ICATSUB_4_1 = "Tissu",
    ICATSUB_4_2 = "Cuir",
    ICATSUB_4_3 = "Mailles",
    ICATSUB_4_4 = "Plaques",
    ICATSUB_4_5 = "Cosmétique",
    ICATSUB_4_6 = "Bouclier",

    -- Gestion des catégories (fenêtre « Ordre des catégories ») + drag & drop
    CATMGR_TITLE         = "Gestion des catégories",
    CATMGR_HINT          = "Glissez une ligne ou utilisez les flèches pour réordonner",
    CATMGR_MOVE_UP       = "Monter",
    CATMGR_MOVE_DOWN     = "Descendre",
    CATMGR_DELETE        = "Supprimer la catégorie",
    CATMGR_NEW_NAME      = "Nouvelle catégorie :",
    CATMGR_ADD_BTN       = "Ajouter",
    CATMGR_ERR_EMPTY     = "Le nom ne peut pas être vide.",
    CATMGR_ERR_EXISTS    = "Cette catégorie existe déjà.",
    CATMGR_SELECT_HINT   = "Sélectionnez une catégorie pour gérer ses objets",
    CATMGR_ITEMS_OF      = "Objets assignés à %s",
    CATMGR_MORE          = "+%d autres",
    CATMGR_ITEM_REMOVE_TT = "Clic : retirer de la catégorie",
    CATMGR_ITEM_ID       = "ID d'objet :",
    CATMGR_ITEM_ADD      = "Ajouter l'objet",
    CATMGR_ERR_NO_SEL    = "Sélectionnez d'abord une catégorie.",
    CATMGR_ERR_BAD_ITEM  = "ID d'objet invalide.",
    CATDND_PLUS_TT       = "Déposez un objet ici pour l'ajouter à cette catégorie",

    -- Filtres de recherche
    -- Fenêtre filtre métiers (plugin Professions)
    PROF_FILTER_TITLE  = "Filtre des métiers",
    PROF_FILTER_TT     = "Afficher / masquer des métiers",
    -- Stuff & Gear
    -- Slots

    -- Vue Stuff & Gear (messages d'état)

    -- Personnages (messages d'état)

    -- Tooltips divers
    TT_CATEGORY_ORDER  = "Ordre des catégories",

    -- Icône minimap
    MINIMAP_SUBTITLE  = "Journal d'inventaire",
    MINIMAP_CLICK     = "Clic gauche : Ouvrir / Fermer",

    -- Commandes slash /bv
    SLASH_VLDB_MISSING      = "[AVL] ViewerLogDB introuvable — ViewerLog est-il actif ?",
    SLASH_META_HEADER       = "AltViewerLog — /av meta dump :",

    -- Événements (avertissements ViewerLog manquant)
    EVENTS_VL_MISSING_1 = "[AltViewerLog]|r ViewerLog introuvable — l'inventaire ne sera pas affiché.",
    EVENTS_VL_MISSING_2 = "[AltViewerLog]|r Assurez-vous que ViewerLog est activé.",

    -- Statut DataProvider
    STATUS_VL_ACTIVE  = "ViewerLog actif",
    STATUS_VL_MISSING = "ViewerLog introuvable",
    STATUS_VL_OUTDATED = "ViewerLog incompatible (mise à jour requise)",

}

-- ====================================================
-- FONCTION DE TRADUCTION
-- ====================================================
-- GetLocale() est immuable pendant une session : on le cache au chargement.
local _cachedLocale = GetLocale()

-- Langue active : réglage de l'addon, sinon langue du client si supportée.
function ns.GetLang()
    if AltViewerLogDB and AltViewerLogDB.settings and AltViewerLogDB.settings.lang then
        return AltViewerLogDB.settings.lang
    elseif ns.locales[_cachedLocale] then
        return _cachedLocale
    end
    return "frFR"
end

function ns.L(key)
    local tableLangue = ns.locales[ns.GetLang()] or ns.locales["frFR"]
    return tableLangue[key] or key
end
