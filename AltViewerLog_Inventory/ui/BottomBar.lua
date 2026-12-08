local addonName, ns = ...
local core = ns.core

-- ====================================================
-- UI/BOTTOMBAR — Items de la barre du bas : Or / Temps / Personnages
-- Rôle UNIQUE : fournir les 3 items au conteneur du noyau
-- (core.RegisterBottomItem) et suivre l'or en temps réel.
-- ====================================================

-- ── Collecte de données ───────────────────────────────────────────

-- Or total (cuivres) de tous les personnages.
local function CountCharGold()
    if not ns.DP_IsReady() then return 0 end
    local total = 0
    ns.DP_IterateChars(function(_, _, charData)
        total = total + (charData.gold or 0)
    end)
    return total
end

local function CountTotalTime()
    if not ns.DP_IsReady() then return 0 end
    local total = 0
    ns.DP_IterateChars(function(_, _, charData)
        total = total + (charData.timePlayed or 0)
    end)
    return total
end

local function CountTotalChars()
    if not ns.DP_IsReady() then return 0 end
    local total = 0
    ns.DP_IterateChars(function() total = total + 1 end)
    return total
end

-- ── Mise en forme ─────────────────────────────────────────────────

-- Libellé (couleur de titre du thème) + valeur claire
local function Label(key, value)
    return "|cff" .. ns.Theme.title .. ns.L(key) .. "|r  " .. value
end

local function Val(text)
    return "|cff" .. ns.ColorHex(ns.Theme.text) .. text .. "|r"
end

-- ── Enregistrement des items ──────────────────────────────────────

core.RegisterBottomItem({
    priority = 10,
    text = function()
        return Label("TOTAL_GOLD", C_CurrencyInfo.GetCoinTextureString(CountCharGold()))
    end,
})

core.RegisterBottomItem({
    priority = 20,
    text = function() return Label("TOTAL_TIME", Val(ns.FormatTime(CountTotalTime()))) end,
})

core.RegisterBottomItem({
    priority = 30,
    text = function() return Label("TOTAL_CHARS", Val(CountTotalChars())) end,
})

-- ── Rafraîchissement sur variation d'or ───────────────────────────
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_MONEY")
ev:SetScript("OnEvent", function() core.UpdateBottomBar() end)
