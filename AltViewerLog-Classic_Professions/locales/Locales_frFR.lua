local addonName, pluginNs = ...

pluginNs.locales = {}

-- ====================================================
-- TRADUCTIONS FRANÇAISES
-- ====================================================
pluginNs.locales["frFR"] = {
    BTN_PROFESSIONS      = "Métiers",

    -- Erreurs / debug / slash
    ERR_API_MISSING      = "ERREUR : AltViewerLogAPI introuvable.",
    DBG_LOADED           = "Plugin Métiers chargé.",
    DBG_HELP             = "|cffffff00/avlprof scan|r  |cffffff00/avlprof show|r",

    -- Barre "Recettes" (ui/RecipesBar.lua — dépend de ViewerLog-Classic_Recette,
    -- invisible si cette dépendance n'est pas active)
    RBAR_LABEL   = "Recettes %d / %d",
    RBAR_NO_DATA = "Aucune donnée — ouvrez ce métier une fois",
    RBAR_TOOLTIP = "%d / %d recettes connues",
    RBAR_FOLD    = "Replier",
    RBAR_UNFOLD  = "Déplier",
    RBAR_OTHER   = "Autres",

    -- Recherche de recette (ui/View.lua + ui/RecipesBar.lua)
    RECIPE_SEARCH_PLACEHOLDER = "Rechercher une recette...",

    -- Barre de chargement de la grille de recettes (ui/RecipesBar.lua)
    RBAR_LOADING = "Chargement des recettes…",
}

-- ====================================================
-- FONCTION DE TRADUCTION
-- ====================================================
-- Langue du client, repli enUS.
local active, base
function pluginNs.L(key)
    if not active then
        base   = pluginNs.locales["enUS"]
        active = pluginNs.locales[GetLocale()] or base
    end
    return active[key] or base[key] or ("[PROF:" .. key .. "]")
end
