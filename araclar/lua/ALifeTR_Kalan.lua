-- Project A-Life Türkçe Çeviri: kodda parçalardan kurulan ve çeviri yoluna girmeyen yazılar (Aralık 2026).
--
-- İki yöntem kullanır:
--   1. Kalıp: modun kurduğu İngilizce cümle ("New job: Bring the group 3 ...") kaynak/Kalan_kalip.json'daki
--      kalıpla eşleşir, kalıbın Türkçesi sözlükten alınır, içindeki değer ayrıca çevrilir.
--   2. Şablon: mektup, plan konuşması ve bitiş yayınında mod şablonu doldurmadan hemen önce şablonun Türkçesi konur.
-- Modun tuttuğu veriye, görev durumuna ve eşleştirmede kullanılan adlara dokunmaz; yalnız gösterilen metin değişir.
-- (Mektup ayrı: yazısı eşya oluşurken yazılır, sonradan değişmez.)
-- Çevirisi olmayan yazı İngilizce kalır. Oyun dili Türkçe değilse hiçbir şey yapmaz. Hata olursa kendini kapatır.
-- Türkçe metin bu dosyaya yazılmaz; hepsi JSON'dan, modun Text.lookup yolundan gelir.
if ALifeTurkce_Kalan ~= nil then return end
local K = { kapali = false }
ALifeTurkce_Kalan = K

-- { konusma = { "..." }, bildirim = { ... }, isaret = { ... }, deger = { ... } }
local KALIPLAR = __KALAN_KALIPLARI__

-- Çevrilmeyen değerler: kişi, kasaba, eşya adları. Grup adı ({faction}) sözlükte Türkçesi varsa çevrilir.
local HAM = { name = true, who = true, town = true, item = true, list = true, player = true,
    cost = true, offer = true }
-- Kalıbın sabit yazısı kısa; değer çevrilemiyorsa eşleşme rastlantı sayılır, metin İngilizce kalır
local ZORUNLU = { room = true, kind = true, news = true, deed = true, label = true, goods = true }
local SAYI = { n = true, m = true, count = true }
-- Ad yerine geçen genel sözler; gerçek kişi adları çevrilmez
local GENEL = { ["Their leader"] = true, ["Your guest"] = true }

local function turkce()
    if ProjectALife == nil or ProjectALife.Text == nil or type(ProjectALife.Text.lookup) ~= "function" then return false end
    if type(isServer) == "function" and isServer() then return false end
    local ok, ad = pcall(function() return tostring(Translator.getLanguage():name()) end)
    return ok and ad == "TR"
end

local function kapat(hata)
    if K.kapali then return end
    K.kapali = true
    print("[ProjectALife TR] Kalan metinlerin cevirisi kapatildi: " .. tostring(hata))
end

local function kopya(t)
    local r = {}
    for k, v in pairs(t) do r[k] = v end
    return r
end

local function bak(anahtar)
    local t = ProjectALife.Text.lookup(anahtar)
    if type(t) == "string" and t ~= "" then return t end
end

local function satirBak(s) return bak(ProjectALife.Text.key("RD_ALifeLine_", s)) end
local function arayuzBak(s) return bak(ProjectALife.Text.key("IGUI_ALifeUI_", s)) end
local function degerBak(s) return bak("RD_ALifeTR_Deger_" .. ProjectALife.Text.hash(string.lower(s))) end

local function tamBak(s, arayuzOnce)
    if arayuzOnce then return arayuzBak(s) or satirBak(s) end
    return satirBak(s) or arayuzBak(s)
end

local function doldur(sablon, degerler)
    return (string.gsub(sablon, "{(%a+)}", function(ad) return degerler[ad] or ("{" .. ad .. "}") end))
end

local function kucukBas(s) return string.lower(string.sub(s, 1, 1)) .. string.sub(s, 2) end

-- "Hello {name}" -> "^Hello (.-)$"
local derlenen = {}
local function derle(grup)
    if derlenen[grup] ~= nil then return derlenen[grup] end
    local liste = {}
    for i, en in ipairs(KALIPLAR[grup] or {}) do
        local parca, adlar, bas = { "^" }, {}, 1
        while true do
            local ilk, son, ad = string.find(en, "{(%a+)}", bas)
            parca[#parca + 1] = (string.gsub(string.sub(en, bas, (ilk or 0) - 1), "%p", "%%%0"))
            if ilk == nil then break end
            adlar[#adlar + 1] = ad
            parca[#parca + 1] = SAYI[ad] and "(%d+)" or ad == "dir" and "([%a%-]+)" or "(.-)"
            bas = son + 1
        end
        parca[#parca + 1] = "$"
        liste[i] = { en = en, desen = table.concat(parca), adlar = adlar }
    end
    derlenen[grup] = liste
    return liste
end

-- Grup adı: tek kaynak arayüz sözlüğü (IGUI_ALifeUI_ + hash). Modun kaydı ve karşılaştırdığı ad hep İngilizce kalır.
-- Mod uzun adı işarette 40 harfte kesiyor; kesik ad modun kendi grup listesinden tamamlanır.
local KESIK = { [40] = true, [48] = true, [64] = true }
local GRUP_ALANI = { faction = true, group = true, hostile = true }
local function grup(v)
    if type(v) ~= "string" or v == "" then return nil end
    local tr = arayuzBak(v)
    if tr ~= nil or not KESIK[#v] then return tr end
    local liste = ProjectALife.Catalog
    for _, kaynak in ipairs({ liste ~= nil and liste.current or false, liste ~= nil and liste.network or false }) do
        for _, f in pairs(type(kaynak) == "table" and type(kaynak.factions) == "table" and kaynak.factions or {}) do
            local tam = type(f) == "table" and type(f.general) == "table" and f.general.name or nil
            if type(tam) == "string" and #tam > #v and string.sub(tam, 1, #v) == v then return arayuzBak(tam) end
        end
    end
end

local kalipla

-- Bir değerin Türkçesi; yoksa nil
local function deger(ad, v, derinlik)
    if GRUP_ALANI[ad] then
        local tr = grup(v)
        if tr ~= nil then return tr end
    end
    if ad == "who" and GENEL[v] then return degerBak(v) end
    if ad == "title" then  -- görev başlığı, sonunda sayı olabilir: "Bring supplies (3)"
        local bas, son = string.match(v, "^(.-)( %([%d/]+%))$")
        local tr = tamBak(bas or v, true)
        return tr and (string.gsub(tr, "%.$", "") .. (son or "")) or nil
    end
    if v == "" or HAM[ad] or string.match(v, "^[%d%.%%]+$") ~= nil then return nil end
    -- Cümle başında duran adlar ("Kitchen's clear", "Church near ..."): büyük harfli arayüz kaydı önce
    if ad == "room" then  -- yalnız modun kendi oda adları; "Tomorrow's clear" gibi cümleler eşleşmesin
        local kurallar = ProjectALife.CompanionRules
        for _, oda in pairs(kurallar ~= nil and kurallar.ROOM_WORDS or {}) do
            if oda == v then return tamBak(v, true) end
        end
        return nil
    end
    if ad == "kind" or ad == "label" then return tamBak(v, true) or degerBak(v) end
    return degerBak(v) or tamBak(v, true) or tamBak(kucukBas(v), true)
        or (derinlik < 4 and (kalipla("deger", kucukBas(v), derinlik + 1) or kalipla("bildirim", v, derinlik + 1))) or nil
end

local function denDeger(v)
    -- ALifeRumors.describe: Konuşma ekinin {den} için kullandığı aynı biçimler
    local function bicim(ad, alan)
        local b = bak("RD_ALifeTR_Kalip_" .. ad)
        return b and doldur(b, alan) or nil
    end
    local isim, yon, kasaba = string.match(v, "^(.-) on the (%a+) side of (.+)$")
    if isim ~= nil and isim ~= "" then
        return bicim("den_yan", { noun = degerBak(isim) or isim, side = degerBak(yon) or yon, town = kasaba })
    end
    isim, kasaba = string.match(v, "^(.-) in the middle of (.+)$")
    if isim ~= nil and isim ~= "" then return bicim("den_orta", { noun = degerBak(isim) or isim, town = kasaba }) end
    isim = string.match(v, "^(.-) out past the county road$")
    if isim ~= nil and isim ~= "" then return bicim("den_disari", { noun = degerBak(isim) or isim }) end
end

kalipla = function(grup, s, derinlik)
    for _, k in ipairs(derle(grup)) do
        local v = { string.match(s, k.desen) }
        if v[1] ~= nil then
            local tr = tamBak(k.en, grup ~= "konusma")
            if tr ~= nil then
                local degerler, uygun = {}, true
                for i, ad in ipairs(k.adlar) do
                    local d = deger(ad, v[i], derinlik or 0)
                    if d == nil and ZORUNLU[ad] then uygun = false break end
                    degerler[ad] = d or v[i]
                end
                if uygun then return doldur(tr, degerler) end
            end
        end
    end
end

-- "Cümle [Job: iş]" ve "Cümle [Received: eşyalar]": cümle konuşma ekiyle, köşeli parça kalıpla çevrilir
local function kuyruk(s)
    local bas, govde = string.match(s, "^(.-) ?%[(%a+: .+)%]$")
    if bas == nil then return nil end
    local tr = kalipla("bildirim", govde, 0)
    if tr == nil then return nil end
    if bas == "" then return "[" .. tr .. "]" end
    local on = tamBak(bas) or (type(K.cevir) == "function" and K.cevir(bas)) or bas
    if on == bas then return nil end
    return on .. " [" .. tr .. "]"
end

-- Reputation.aboutLine: "People around here call you X. Word is you ... near Y."
local function soylenti(s)
    local bas, son = string.match(s, "^(.-) (Word is you .+)$")
    if bas == nil then return nil end
    local a = tamBak(bas) or kalipla("konusma", bas, 0)
    local b = kalipla("konusma", son, 0)
    if a ~= nil and b ~= nil then return a .. (string.match(a, "[%.%!%?]$") and " " or ". ") .. b end
end

local onbellek, onbellekSay = {}, 0
local function sakla(grup, s, bul)
    local anahtar = grup .. "|" .. s
    local t = onbellek[anahtar]
    if t == nil then
        t = bul() or false
        if onbellekSay > 600 then onbellek, onbellekSay = {}, 0 end
        onbellek[anahtar] = t
        onbellekSay = onbellekSay + 1
    end
    return t or nil
end

local function guvenli(is, ...)
    if K.kapali or not turkce() then return nil end
    local ok, t = pcall(is, ...)
    if not ok then kapat(t) return nil end
    return t
end

-- Konuşma eki, kendi sözlüğünde ve şablonlarında bulamadığı cümleyi buraya sorar (nil: bilmiyorum)
function K.cumle(s)
    if type(s) ~= "string" or #s < 3 or #s > 600 then return nil end
    return guvenli(function()
        return sakla("k", s, function() return kuyruk(s) or soylenti(s) or kalipla("konusma", s, 0) end)
    end)
end

-- Konuşma ekinin şablonlarındaki bir değer ({where}, {faction}, {place} ...)
function K.deger(ad, v)
    if type(v) ~= "string" or v == "" then return nil end
    return guvenli(function()
        if GRUP_ALANI[ad] then
            local tr = grup(v)
            if tr ~= nil then return tr end
        end
        local kasabaDisi = ad == "where" and denDeger(kucukBas(v)) or nil
        return kasabaDisi or degerBak(v) or kalipla("deger", kucukBas(v), 1)
    end)
end

function K.bildirim(s)
    if type(s) ~= "string" or s == "" then return nil end
    return guvenli(function() return sakla("b", s, function() return tamBak(s, true) or kalipla("bildirim", s, 0) end) end)
end

-- Bildirimin tam karşılığını Konuşma eki ya da Text.ui koyar. Burada yalnız kalıplara bakılır; yoksa çevrilmiş
-- metin bir daha aranır ("Mixed" -> "Karma" -> "Eden bulur").
local function yalnizKalip(s)
    if type(s) ~= "string" or s == "" then return nil end
    return guvenli(function() return sakla("n", s, function() return kalipla("bildirim", s, 0) end) end)
end

-- Kişi kartındaki ev ve son görülme yeri: Talk5Home.areaOf biçimleri ("in the north side of X, a short walk ...")
local YERLER = {
    { "^in the middle of (.+)$", "at_orta" }, { "^in the (%a+) side of (.+)$", "at_yan" }, { "^in the (%a+) end of (.+)$", "at_uc" },
    { "^on the edge of (.+)$", "at_kenar" }, { "^out past (.+)$", "at_otesi" },
}
local function yer(s, derinlik)
    local ilk, son = string.match(s, "^(.-), (.+)$")
    if ilk ~= nil and derinlik == 0 then
        local a, b = ilk ~= "" and yer(ilk, 1) or "", yer(son, 1)
        if a == nil or b == nil then return nil end
        return a == "" and b or (a .. ", " .. b)
    end
    for _, y in ipairs(YERLER) do
        local a, b = string.match(s, y[1])
        if a ~= nil then
            local kalip = bak("RD_ALifeTR_Kalip_" .. y[2])
            return kalip and doldur(kalip, { town = b or a, side = b and (degerBak(a) or a) }) or nil
        end
    end
    local tezgah = string.match(s, "^stall (.+)$")
    if tezgah ~= nil then
        local nerede, ad = yer(tezgah, 1), degerBak("stall")
        if nerede ~= nil and ad ~= nil then return nerede .. ", " .. ad end
    end
    return degerBak(s) or kalipla("deger", s, 1)
end

function K.yer(s)
    if type(s) ~= "string" or s == "" then return nil end
    return guvenli(function() return sakla("y", s, function() return yer(s, 0) end) end)
end

-- Harita işaretinin adı. Mod adı eşleştirme ve silme için kullandığından yalnız gösterilirken çevrilir.
function K.isaret(s)
    if type(s) ~= "string" or s == "" or string.sub(s, 1, 6) == "Task: " then return nil end
    return guvenli(function() return sakla("i", s, function() return tamBak(s, true) or kalipla("isaret", s, 0) end) end)
end

function K.grup(v)
    if type(v) ~= "string" or v == "" then return nil end
    return guvenli(function() return sakla("g", v, function() return grup(v) end) end)
end

-- Metin gerçekten bir grubun adı mı (modun listesinde ya da sözlükte)?
function K.grupMu(v)
    if K.grup(v) ~= nil then return true end
    return guvenli(function()
        return sakla("m", v, function()
            local liste = ProjectALife.Catalog
            for _, f in pairs(liste ~= nil and type(liste.current) == "table" and liste.current.factions or {}) do
                if type(f) == "table" and type(f.general) == "table" and f.general.name == v then return true end
            end
        end)
    end) == true
end

-- Tablodaki grup adı alanlarını çevirir. Değişen bir şey varsa kopya döner; modun kendi tablosuna dokunulmaz.
local function grupAlanlari(t, ...)
    if type(t) ~= "table" then return t end
    local yeni = nil
    for _, alan in ipairs({ ... }) do
        local tr = K.grup(t[alan])
        if tr ~= nil and tr ~= t[alan] then
            yeni = yeni or kopya(t)
            yeni[alan] = tr
        end
    end
    return yeni or t
end

local function sar(hedef, alan, yap)
    if type(hedef) ~= "table" or type(hedef[alan]) ~= "function" then return end
    local iz = "ALifeTurkceKalan_" .. alan
    if hedef[iz] then return end
    hedef[iz] = true
    hedef[alan] = yap(hedef[alan])
end

-- Şablon + değerler alan fonksiyonlar: şablonun Türkçesi varsa onu ve çevrilmiş değerleri ver
local function sablonSar(alanlar)
    return function(asil)
        return function(sablon, degerler, ...)
            if type(sablon) == "string" and sablon ~= "" then
                local tr = guvenli(satirBak, sablon)
                if tr ~= nil then
                    local yeni = degerler
                    if type(degerler) == "table" and alanlar ~= nil then
                        yeni = guvenli(function()
                            local y = kopya(degerler)
                            for _, ad in ipairs(alanlar) do
                                if type(y[ad]) == "string" then y[ad] = GRUP_ALANI[ad] and grup(y[ad]) or deger("", y[ad], 0) or y[ad] end
                            end
                            return y
                        end) or degerler
                    end
                    return asil(tr, yeni, ...)
                end
            end
            -- Yazının çevirisi yok: grup adı yine Türkçe, itibar listesindekiyle aynı görünsün
            return asil(sablon, grupAlanlari(degerler, "faction", "hostile"), ...)
        end
    end
end

local function yukMetni(cevirici)
    return function(asil)
        return function(yuk, ...)
            local t = type(yuk) == "table" and cevirici(yuk.text) or nil
            if t ~= nil and #t <= 400 then
                yuk = kopya(yuk)
                yuk.text = t
            end
            return asil(yuk, ...)
        end
    end
end

local function kur()
    local P = ProjectALife
    if P == nil then return end

    -- Mektuplar, sığınak işaretleri
    sar(P.SafehouseDirector, "fill", sablonSar({ "faction", "place", "dir", "hostile", "town" }))
    -- Mektubun altındaki imza ("- Grup adı") doldurmadan sonra ekleniyor
    sar(P.SafehouseDirector, "compose", function(asil)
        return function(...)
            local mektup, neden = asil(...)
            if type(mektup) == "table" and type(mektup.body) == "string" then
                local govde, grup = string.match(mektup.body, "^(.*\n\n%- )([^\n]+)$")
                local tr = grup ~= nil and guvenli(function() return deger("faction", grup, 0) end) or nil
                if tr ~= nil then mektup.body = govde .. tr end
            end
            return mektup, neden
        end
    end)
    -- Grubun kendi arasındaki plan konuşması; {target} yer adı
    sar(P.PlanData, "render", sablonSar({ "target" }))
    -- Bitiş görevinin yayını, soruları, görev adımları
    sar(P.EndingRules, "fill", sablonSar({ "place", "name", "when" }))

    -- Bitiş sorusu: mod cümleleri ", " ile birleştiriyor; Türkçeleri noktayla bittiğinden "., " kalıyordu
    sar(P.EndingDirector, "offer", function(asil)
        return function(oyuncu, tur, ad, metin, ...)
            local t = type(metin) == "string" and guvenli(function() return (string.gsub(metin, "([%.%!%?]), ", "%1 ")) end) or nil
            return asil(oyuncu, tur, ad, t or metin, ...)
        end
    end)

    -- Telsiz olayları: Text.ui şablonu çevirir, içine giren yer ve yön İngilizce kalıyordu
    sar(P.RadioRules, "text", function(asil)
        return function(metin, vars, ...)
            if type(vars) == "table" and (vars.place ~= nil or vars.dir ~= nil) then
                vars = guvenli(function()
                    local y = kopya(vars)
                    if type(y.place) == "string" then y.place = deger("", y.place, 0) or y.place end
                    if type(y.dir) == "string" then y.dir = deger("", y.dir, 0) or y.dir end
                    return y
                end) or vars
            end
            return asil(metin, vars, ...)
        end
    end)

    -- Yol arkadaşının oda temizleme sesi ("Kitchen's clear"): baş üstü yazısı sayLine'dan, bildirim buradan geçer
    sar(P.CompanionClient, "receive", function(asil)
        return function(komut, yuk, ...)
            if komut == "companionCallout" and type(yuk) == "table" and type(yuk.text) == "string" then
                local t = guvenli(satirBak, yuk.text) or K.cumle(yuk.text)
                if t ~= nil then
                    yuk = kopya(yuk)
                    yuk.text = t
                end
            end
            return asil(komut, yuk, ...)
        end
    end)

    -- Baskın kartı ve itibar ekranları grup adını Text.ui'den geçirmeden çiziyor
    sar(P.RaidCard, "facts", function(asil)
        return function(...) return grupAlanlari(asil(...), "faction") end
    end)
    local function satirAdlari(asil)
        return function(...)
            local liste = asil(...)
            for _, satir in ipairs(type(liste) == "table" and liste or {}) do
                if type(satir) == "table" then satir.name = K.grup(satir.name) or satir.name end
            end
            return liste
        end
    end
    sar(P.UI2RepBar, "factionRows", satirAdlari)
    sar(P.RepTabModel, "factionRows", satirAdlari)
    sar(P.RepTabModel, "logRow", function(asil)
        return function(kayit, ...) return asil(grupAlanlari(kayit, "fn"), ...) end
    end)
    sar(P.RepTabModel, "relationRow", function(asil)
        return function(iliski, ...) return asil(grupAlanlari(iliski, "factionName"), ...) end
    end)
    -- Durum penceresi: "Grup adı: hostile (neden)" satırları
    sar(ALifeStatusWindow, "statusRows", function(asil)
        return function(...)
            local satirlar = asil(...)
            local depo = P.StatusStore
            local iliskiler = depo ~= nil and type(depo.reputation) == "table" and depo.reputation.relations or nil
            for _, i in ipairs(type(iliskiler) == "table" and type(satirlar) == "table" and iliskiler or {}) do
                local tr, on = K.grup(i.factionName), tostring(i.factionName) .. ": "
                for _, satir in ipairs(tr ~= nil and satirlar or {}) do
                    if type(satir.text) == "string" and string.sub(satir.text, 1, #on) == on then
                        satir.text = tr .. ": " .. string.sub(satir.text, #on + 1)
                    end
                end
            end
            return satirlar
        end
    end)
    -- Telsiz penceresindeki kişi satırı: "Grup adı - Camp near X". Grup adında da " - " olabilir, en uzun uyan alınır
    sar(P.FieldRadio, "wrap", function(asil)
        return function(liste, metin, ...)
            local yeni = guvenli(function()
                if type(metin) ~= "string" then return nil end
                local bul, bas = nil, 1
                while true do
                    local ilk, son = string.find(metin, " - ", bas, true)
                    if ilk == nil then return bul end
                    local ad, yeri = K.grup(string.sub(metin, 1, ilk - 1)), string.sub(metin, son + 1)
                    if ad ~= nil then bul = ad .. " - " .. (K.isaret(yeri) or yeri) end
                    bas = son + 1
                end
            end)
            return asil(liste, yeni or metin, ...)
        end
    end)
    -- Çok oyunculuda gözcü telsizi sunucuda İngilizce doldurulup geliyor
    sar(P.RadioClient, "card", function(asil)
        return function(yuk, ...)
            if type(yuk) == "table" and string.find(tostring(yuk.id or ""), "^scout:") ~= nil then
                local t = yalnizKalip(yuk.text)
                if t ~= nil then
                    yuk = kopya(yuk)
                    yuk.text = t
                end
            end
            return asil(yuk, ...)
        end
    end)

    sar(P.SafehouseClient, "notice", yukMetni(yalnizKalip))
    -- Kapı olaylarında evdeki telsizin sesi ("Radio: ..people say ...") ve baş üstü uyarıları
    sar(P.SafehouseFx, "handle", yukMetni(function(s) return K.bildirim(s) or K.cumle(s) end))
    sar(P.TalkInput, "showNotice", function(asil)
        return function(metin, ...) return asil(yalnizKalip(metin) or metin, ...) end
    end)

    -- Grup görevi (telsiz paneli): sunucudan gelen yükün kopyası çevrilir
    sar(P.FieldRadioData, "onParty", function(asil)
        return function(yuk, ...)
            if type(yuk) == "table" and yuk.active == true then
                yuk = guvenli(function()
                    local y = kopya(yuk)
                    if y.leader == "The group leader" then y.leader = K.bildirim(y.leader) or y.leader end
                    if y.group == "Survivors" then y.group = K.bildirim(y.group) or y.group end
                    if type(y.task) == "table" then
                        y.task = kopya(y.task)
                        y.task.text = K.bildirim(y.task.text) or y.task.text
                        y.task.progress = K.bildirim(y.task.progress) or y.task.progress
                    end
                    return y
                end) or yuk
            end
            return asil(yuk, ...)
        end
    end)

    -- Harita işaretleri: ipucu başlığı ve "... marked on your map" bildirimi
    sar(P.MapLabels, "tipLines", function(asil)
        return function(satir, ...)
            local liste = asil(satir, ...)
            if type(liste) == "table" and type(satir) == "table" then
                for _, l in ipairs(liste) do
                    if type(l) == "table" and l.head == true and l.text == satir.text then l.text = K.isaret(l.text) or l.text end
                end
            end
            return liste
        end
    end)
    sar(P.Text, "ui", function(asil)
        return function(en, vars, ...)
            if en == "{name} marked on your map" and type(vars) == "table" then
                local t = K.isaret(vars.name)
                if t ~= nil then
                    vars = kopya(vars)
                    vars.name = t
                end
            end
            -- Cümlenin içine giren grup adı: baskın telsizi, peşindeki grup, bulunan notlar, grup paneli
            if type(vars) == "table" and (vars.faction ~= nil or vars.group ~= nil) then
                vars = grupAlanlari(vars, "faction", "group")
            end
            return asil(en, vars, ...)
        end
    end)

    -- Kişi kartı: kayıt İngilizce kalır, yalnız gösterilen satır çevrilir
    sar(P.UI2Contacts, "fromEntry", function(asil)
        return function(kayit, ...)
            local kart = asil(kayit, ...)
            if type(kart) == "table" and type(kayit) == "table" then
                kart.faction = K.grup(kart.faction) or kart.faction
                local ev = type(kayit.home) == "table" and kayit.home.text or nil
                local son = type(kayit.seen) == "table" and kayit.seen.text or nil
                for _, l in ipairs(type(kart.lines) == "table" and kart.lines or {}) do
                    if type(l) == "table" and l.text ~= nil and (l.text == ev or l.text == son) then l.text = K.yer(l.text) or l.text end
                end
            end
            return kart
        end
    end)

    -- Düşük bellek uyarısı
    sar(P.MemHint, "text", function(asil)
        return function(...)
            local veri = P.MemHint.data
            local satirlar = veri and veri.lines
            if type(satirlar) ~= "table" then return asil(...) end
            local yeni = guvenli(function()
                local y = {}
                for i, s in ipairs(satirlar) do y[i] = s ~= "" and tamBak(s, true) or s end
                return y
            end)
            if yeni == nil then return asil(...) end
            veri.lines = yeni
            local ok, sonuc = pcall(asil, ...)
            veri.lines = satirlar
            if not ok then return asil(...) end
            return sonuc
        end
    end)
end

local function kurGuvenli()
    local ok, hata = pcall(kur)
    if not ok then kapat(hata) end
end

kurGuvenli()
-- server klasöründeki modüller (mektuplar, telsiz) istemci açılışında yoktur; oyun başlarken bağlanır
if type(Events) == "table" then
    if Events.OnGameBoot then Events.OnGameBoot.Add(kurGuvenli) end
    if Events.OnGameStart then Events.OnGameStart.Add(kurGuvenli) end
end
