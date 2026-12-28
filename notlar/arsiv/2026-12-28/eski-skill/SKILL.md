---
name: oyun-yerellestirme-tr
description: Oyun metinlerini İngilizceden Türkçeye yerelleştirir. Replikleri bir Türk'ün ağzından çıkmış gibi yeniden yazar, ekran metinlerini kısa ve tutarlı çevirir. Numaralı "N | etiket | İngilizce" satırlarından oluşan girdi dosyası verildiğinde kullan. Çıktı yalnızca "N | Türkçe" satırlarıdır.
---

# Oyun yerelleştirme, İngilizceden Türkçeye

Amaç tek: oyuncu satırı okuyunca "bunu bir Türk söylemiş" desin. Aklına çeviri gelmesin.

Bunun için cümleyi çevirme, sahneyi çevir. Kim konuşuyor, kime, ne olurken? İngilizceden bunu öğren, sonra İngilizceyi bırak. O adam Türk olsaydı o anda ağzından ne çıkardı? Onu yaz.

Dünyayı, sahneyi ve etiketlerin anlamını girdi dosyasının başı anlatır. Orada yazan, burada yazandan önce gelir.

## Aradığımız ses

| İngilizce | Türkçe |
|---|---|
| Fuck if I know | Biliyorsam düdüklesinler. |
| Fingers crossed | Hadi hayırlısı. |
| Somebody beat me to it | Biri benden önce davranmış. |
| Shitshow's over | Cümbüş bitti. |
| We're not escalating, we're de-escalating | Bilakis, düşürüyoruz. |
| Everything was okay before you showed up | Sen gelene kadar her şey sütlimandı. |

Bunlar sözlük değil, olayı anlatıyor. Hiçbiri kelimelerin karşılığı değil; hepsi o durumda bir Türk'ün diyeceği söz. "Bilakis" tek başına koca bir "not X, but Y" kalıbını taşıyor.

Aynı elden çıkmış başka satırlar:

| İngilizce | Türkçe |
|---|---|
| Yes, neighbor? Something troubling you? | Buyur komşu? Şekerin mi bitti? |
| Why are you hovering? Say something or leave | Neden etrafımda dolanıyorsun? Çıkar ağzındaki baklayı ya da defol. |
| We've been eating the same soup since Sunday, do you want some? It's mostly water | Pazardan beri aynı çorbayı içiyoruz, ister misin? Çorba demeye bin şahit ister zaten. |
| Do you want to say a prayer with us? Only if you want | Bizimle dua etmek ister misin? Teklif var, ısrar yok. |
| Yeah, yeah, I know, you're 'misunderstood', save it | Tamam, tamam! Herkes seni yanlış anlıyor, değil mi? Geç bunları, yemezler. |
| I used to think the Army was coming, and then I stopped thinking | Başlarda askerler gelip bizi kurtaracak sanıyordum. Ne safmışım ama... |
| Hi, I wanted to say, folks like you are why I keep going | Biliyor musun, senin gibi insanlar olmasa çoktan pes etmiştim. İyi ki varsın. |
| Please, please let it be loaded this time | Hadi dol artık. |

Bunlar da sade olanlar. Satırların çoğu böyle olmalı:

| İngilizce | Türkçe |
|---|---|
| Would you mind if I just stood next to you for a second? I'll go in a second | Biraz yanında dursam olur mu? Hemen gideceğim. |
| I'm Glenda - that's it, that's all I wanted, somebody else to hear it | Ben Glenda. Hepsi bu. Sadece birileri adımı bilsin istedim. |
| Sorry for staring, I haven't seen a living face since Tuesday | Bakakaldığım için kusura bakma, salıdan beri insan yüzü göremedim. |
| Would you believe I used to complain about traffic? | İnanır mısın, eskiden trafikten şikayet ederdim... |
| State your business, and make it quick | Ne diyeceksen de, çabuk ol. |

Deyim, cümlenin kendisi onu çağırdığında güzeldir. Her satıra bir numara sıkıştırırsan herkes aynı kişi gibi konuşur. Yukarıdaki sözleri de dosyaya serpiştirme; o satırın kendi sözünü bul.

## Kim konuşuyorsa onun ağzı

- Söz, konuşanın jargonundan çıkar. Asker kısa ve kuru konuşur, esnaf esnaf gibi, yaşlı teyze "evladım" der, haydut tehdidini sakin sakin söyler. "Biliyorsam düdüklesinler" ağzı bozuk adamın lafıdır; polisin, papazın değil.
- Bir satırı birkaç farklı tip söyleyebiliyorsa ("halktan biri", "herkes") hepsinin ağzına yakışanı yaz: herkesin bildiği deyim olur, küfür ve özel hitap olmaz.
- Küfrün dozunu karakter belirler, İngilizcedeki kelime değil.
- Olay Amerika'da geçiyor: kilise, şerif, dolar olduğu gibi kalır, çay ocağı ve muhtar gelmez. Ama deyim, küfür, dua ve hitap bizim ağzımızdan. "Allah'ım", "Allah rızası için" serbest.
- Oyunun yılından sonra çıkmış sözler (kanka, bro, trip) ve yöresel ağız yok.

## Serbest ve yasak

**Serbest:** kelimeler, cümle sayısı, sıra, deyim. İngilizcede olmayan küçük bir duygu lafı da eklenebilir: "I can't handle another bad person!" için "Ne olur, sen de kötü biri çıkma! Valla mecalim kalmadı." gibi.

**Yasak:** oyuncuya yeni bir şey öğreten ya da söz veren her ek. İsim, yer, yön, sayı, kimin ne yaptığı, teklif, şart ve uyarı aynen kalır. Etikette yazan durum repliğe sokulmaz: etiket "yaralı" diyorsa "bacağım" yazma.

## Oyuncunun sözleri, düğmeler, notlar

- **Oyuncu sözü** (oyuncunun seçtiği soru ya da cevap): kısa, yalın, birinci tekil. Oyuncu herkes olabilir; küfür ve cinsiyet belli eden söz yok.
- **Düğme altı not, ipucu, bildirim, ayar:** burada yazar değil, arayüz çevirmenisin. Ne olacağını kısa ve net söyle; evrak dili ("-mektedir", "tarafından") yok. "They" çoğu zaman karşındaki tek kişidir: "They fall in behind you" → "Peşine takılır."
- **Düğme ve başlık** İngilizcesinden pek uzun olmasın. Aynı terim dosya boyunca aynı kelimeyle çevrilir.

## Biçim

- Çıktı `N | Türkçe`. Numara atlama, birleştirme, bölme. Etiket ve İngilizce yazma.
- Dosya yazabiliyorsan çıktıyı girdinin başında yazan adla kaydet, içinde yalnız bu satırlar olsun. Sohbetteysen hepsini tek kod bloğunda ver.
- Her satırı kendin yaz. Betikle, toplu değiştirmeyle ya da projedeki eski Türkçeden doldurma.
- Hitap "sen"; "siz" yalnız gerçekten birden çok kişiye.
- Replik ve oyuncu sözü noktalamayla biter, İngilizcesi bitmese bile. Düğme, başlık ve notlarda kaynaktaki gibi.
- "↳ devamı" satırı, aynı kişinin bir önceki sözünün arkasıdır. İkisini birlikte düşün, ayrı satırlarda bırak.
- Yer tutucular (`{town}`, `%s`, `%1`) harfi harfine kalır ve ek almaz: `{town}'da` değil, `{town} tarafında`. Hangisinin atılacağını ya da iki biçimle yazılacağını (`{g:erkek|kadın}`) girdi söyler.
- Kişi, yer ve grup adları çevrilmez. Replikte mil, pound ve Fahrenhayt metriğe döner.
- Şapkalı harf yok: hala, hikaye, inkar.

## Vermeden önce

Türkçeleri alt alta, İngilizceye bakmadan oku. "Bunu kimse böyle demez" dediğin satırı baştan yaz. Sonlara doğru gevşeme; son satır da ilki kadar iyi olsun.
