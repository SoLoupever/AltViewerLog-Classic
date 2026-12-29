local addonName, ns = ...

-- ====================================================
-- CORE/DIAGNOSTICS — Commandes de diagnostic de l'inventaire
--   /av gold  → rapport détaillé de l'or
--   /av debug → contenu des sacs (résumé)
-- S'enregistre via core.RegisterSlashSub, aucune autre dépendance.
-- ====================================================

-- Convertit des cuivres en chaîne colorée "X po Y pa Z pc" (texte pur,
-- sans texture, lisible dans n'importe quel canal de chat).
local function CopperToStr(copper)
    if not copper then return ns.L("DBG_NIL_VALUE") end
    copper = math.floor(copper)
    if copper < 0 then return "|cffff4444" .. copper .. ns.L("DBG_NEGATIVE_SUFFIX") .. "|r" end
    local g = math.floor(copper / 10000)
    local s = math.floor((copper % 10000) / 100)
    local c = copper % 100
    if g > 0 then
        return string.format("|cffd4af37%d " .. ns.L("GOLD_ABBR") .. "|r |cffc0c0c0%d " .. ns.L("SILVER_ABBR") .. "|r |fffb6427%d " .. ns.L("COPPER_ABBR") .. "|r", g, s, c)
    elseif s > 0 then
        return string.format("|cffc0c0c0%d " .. ns.L("SILVER_ABBR") .. "|r |fffb6427%d " .. ns.L("COPPER_ABBR") .. "|r", s, c)
    else
        return string.format("|fffb6427%d " .. ns.L("COPPER_ABBR") .. "|r", c)
    end
end

-- Retourne la couleur de classe (#rrggbb) pour coloriser le nom du perso.
local function ClassHex(class)
    local cc = class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
    if cc then
        return string.format("%02x%02x%02x",
            math.floor((cc.r or 1) * 255),
            math.floor((cc.g or 1) * 255),
            math.floor((cc.b or 1) * 255))
    end
    return "aaaaaa"
end

function ns.DumpGoldDebug()
    local currentRealm, currentPlayer = ns.DP_GetPlayerIdentity()
    local SEP = "|cff444444" .. string.rep("─", 52) .. "|r"

    print(SEP)
    print(string.format(ns.L("DBG_GOLD_HEADER"), date("%H:%M:%S")))
    print(SEP)

    -- ── Vérification API ─────────────────────────────────────────────
    if not ns.DP_IsReady() then
        print(ns.L("DBG_DB_NOT_FOUND"))
        print(SEP)
        return
    end

    -- ── Collecte des personnages ──────────────────────────────────────
    local charList = {}
    ns.DP_IterateChars(function(realmName, charName, charData)
        charList[#charList + 1] = {
            name  = charName,
            realm = realmName,
            class = charData.class,
            gold  = charData.gold,  -- nil = jamais scanné
        }
    end)

    -- Tri : perso connecté en premier, puis or décroissant, puis nom.
    table.sort(charList, function(a, b)
        local aLive = (a.name == currentPlayer and a.realm == currentRealm)
        local bLive = (b.name == currentPlayer and b.realm == currentRealm)
        if aLive ~= bLive then return aLive end
        return (a.gold or -1) > (b.gold or -1)
    end)

    -- ── Affichage ligne par ligne ─────────────────────────────────────
    print(string.format(ns.L("DBG_CHARS_HEADER"), #charList))

    local charTotal      = 0
    local charsThatCount = 0  -- persos avec gold != nil

    for _, e in ipairs(charList) do
        local isLive = (e.name == currentPlayer and e.realm == currentRealm)
        local hex    = ClassHex(e.class)
        local goldUsed
        local badge, goldStr, note

        if isLive then
            -- Perso connecté : lecture GetMoney() en temps réel.
            local liveGold = GetMoney() or 0
            goldUsed = liveGold
            badge    = "|cff55ff55[LIVE]|r"
            goldStr  = CopperToStr(liveGold)
            -- Alerte si la valeur DB diffère (scan pas encore mis à jour)
            if e.gold ~= nil and math.abs(liveGold - e.gold) > 0 then
                note = string.format(ns.L("DBG_DB_UPDATE_NOTE"), CopperToStr(e.gold))
            else
                note = ""
            end

        elseif e.gold == nil then
            goldUsed = 0
            badge    = "|cffff4444[NIL] |r"
            goldStr  = ns.L("DBG_NEVER_SCANNED")
            note     = ""

        elseif e.gold == 0 then
            goldUsed = 0
            badge    = "|cff888888[ZERO]|r"
            goldStr  = "|cff888888" .. string.format("0 %s", ns.L("GOLD_ABBR")) .. "|r"
            note     = ""

        else
            goldUsed = e.gold
            badge    = "|cffffd700[SAVE]|r"
            goldStr  = CopperToStr(e.gold)
            note     = ""
        end

        if e.gold ~= nil then charsThatCount = charsThatCount + 1 end
        charTotal = charTotal + goldUsed

        print(string.format("  %s |cff%s%-14s|r @ |cffaaaaaa%-18s|r  %s%s",
            badge, hex, e.name, e.realm, goldStr, note))
    end

    -- Sous-total persos
    print(string.format(ns.L("DBG_CHAR_SUBTOTAL"),
        string.rep(" ", 6), CopperToStr(charTotal), charsThatCount))
    print(SEP)

    -- ── Grand total ───────────────────────────────────────────────────
    print(string.format(ns.L("DBG_GRAND_TOTAL"),
        CopperToStr(charTotal)))
    print(string.format(ns.L("DBG_APPROX_GOLD"),
        math.floor(charTotal / 10000)))
    print(SEP)
end

-- ── Sous-commandes ────────────────────────────────────────────────
ns.core.RegisterSlashSub("gold", ns.DumpGoldDebug)

ns.core.RegisterSlashSub("debug", function()
    ns.DBG("|cffff9900" .. ns.L("SLASH_DEBUG_BAGS") .. "|r")
    for bag = -3, 20 do
        local numSlots = C_Container.GetContainerNumSlots(bag)
        if numSlots and numSlots > 0 then
            local count = 0
            for slot = 1, numSlots do
                if C_Container.GetContainerItemInfo(bag, slot) then count = count + 1 end
            end
            ns.DBG(string.format(ns.L("SLASH_DEBUG_BAG_LINE"),
                bag, numSlots, count))
        end
    end
end)
