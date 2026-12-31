# İlerleme

## 31 Aralık 2026 · Dışarıda çevrilen 56 girdi

Yeni skill'i görmemiş 12.806 satır 56 girdiye bölündü; Erdem bunları yeni skill ile dışarıda çevirtti ve kalitesini kendisi kontrol etti. 12.784 satır metne dokunulmadan işlendi: 10.734'ü değişti, 2.050'si aynı kaldı. Paketler: `paketler/N1OYUNCU` (3.854, oyuncunun cevapları, misafire sorular, Astra'dan kalan 347 misafir cevabı), `N2GORUNEN` (732), `N3SORU` (5.302, elle yazılan soruların cevapları), `N4ESIR` (37), `N5EKRAN` (663), `N6EKRANLUA` (504), `N7OLUSTURUCU` (1.669), `N8DUNYA` (45), `N9TUS` (2).

Teknik çakışma çıkaran 22 satırda önceki onaylı Türkçe kaldı, gelen metni alıp almamak Erdem'in kararı:

- Görev takip kutusundaki pusula kısaltmaları KD, KB, GD, GB (gelen “KUZEYDOĞU” gibi uzun adlar küçük daireye sığmıyor) ve Oluşturucu'daki dar “Far” etiketi (gelen “Göz farı”).
- GM listesinde “Ağır Silahçı” (gelen “Nişancı”, yanındaki seçenekle aynı ad oluyordu).
- Başka bir açıklamanın eski adıyla andığı düğme ve seçenekler: Çok bol, Az yaygın, Tam A-Life, Yalnızca Oluşturucu profilleri, Kapı dürbününden bak, Önce uyar, KLASÖRSÜZLERE TAŞI, Düşman Keşifçiler.
- Sözlükteki “malzeme toplama” ve “Leşçi” yerine “yağma” ve “yağmacı” gelen 8 ekran yazısı.

`son_kontrol.py` artık paketlerdeki gerekçeli `sozluk` istisnasını `paket_kontrol.py` gibi tanıyor; dört kılavuz satırında “editor” karşılığı “düzenleyici”. [Son kontrol](../rapor/son_kontrol.md) temiz. 131 testten 122'si geçti, yazı tipi dosyası isteyen 9'u bu ortamda çalışmadı. Oyun ekranında görülmedi. Dışarıda kalan 688 satırın 349'u modun 1.5.6 sürümünde bulunamadı, gerisi kullanılmayan ya da zaten onaylı yazılar.

## 31 Aralık 2026 · Ana menü kutusu ve Steam sayfası

Ana menüdeki bilgi kutusunun metni kısaldı, beğeni ikonu ve 5 yıldız görseli eklendi. "Yamayı Beğen" düğmesi yama sayfasını Steam'in oyun içi penceresinde, pencere kapalıysa tarayıcıda açıyor. Kutu her ana menü girişinde çıkmaya devam ediyor. Erdem görünümü beğendi.

Her güncellemede Steam'in İngilizce sayfasının kısa metne dönmesinin nedeni `workshop.txt` idi. Başlık ve açıklama artık [workshop_aciklama.txt](../medya/hazir/workshop_aciklama.txt) dosyasından geliyor, tarih ve A-Life sürümü paketlemede doluyor. Kutunun 17, sayfanın 3 testi geçti; yerel Workshop paketi yenilendi. Steam yüklemesi yapılmadı.

## 30 Aralık 2026 · Oyuncunun soruları, 1.600 satır

Konuşma penceresinde oyuncunun söylediği 1.600 satır 6 girdiye bölündü; Erdem bunları yeni skill ile dışarıda çevirtti ve kalitesini kendisi kontrol etti. Metinlere dokunulmadı: 1.386 satır değişti, 214'ü aynı kaldı. Paketler: `paketler/M1SORU` (1.269, konuşma açan sorular ve kısa cevaplar), `M2DUGME` (94) ve `M3DUGMELUA` (237, sabit düğmeler). Konuşmadaki “No” artık “Hayır.” oldu; `test_l152.py` ve `test_konusma_agac.py` içindeki beklenen iki metin yeni çeviriye uyduruldu. [Son kontrol](../rapor/son_kontrol.md) temiz. 125 testten 116'sı geçti, yazı tipi dosyası isteyen 9'u bu ortamda çalışmadı. Oyun ekranında görülmedi.

## 30 Aralık 2026 · Oluşturucu ve tırnak düzeltmeleri

Erdem'in onayıyla arayüzde “No” karşılığı “Hayır” oldu, konuşmada “Olmaz.” kaldı. Oluşturucu'da kıyafet yuvası “Sırt”, önizleme pozu “Nişan alma” olarak ayrıldı. Ortak “Geri” ve “Nişancılık” korundu. Kıyafet çakışması uyarısını L152 eki gösteriyor. [DUZ30UI](../paketler/DUZ30UI.md) · [DUZ30CR](../paketler/DUZ30CR.md)

[DUZ30RD](../paketler/DUZ30RD.md) ile 169 repliğe yalnız eksik tırnak eklendi (137 açılış, 32 kapanış). 82'si arşiv çıktısıyla birebir eşleşti, kalan 87'si metne göre tamamlandı. RadioData'da tek sayıda çift tırnak içeren satır kalmadı. Harici aktarım aracı artık yalnız tüm satırı saran tek çifti çıkarıyor.

125 test geçti (161,86 saniye). [Son kontrol](../rapor/son_kontrol.md) temiz. Yerel Workshop 2.00 paketindeki 16 dosya doğrulandı. IG_UI, RadioData, Creator ve L152 değişti. Workshop kopyasıyla 169 replik iki cinsiyet için ve Oluşturucu seçenekleri Lua üzerinden denendi. Oyun ekranında denenmedi. Steam yüklemesi yapılmadı.

## 30 Aralık 2026 · Dışarıda çevrilen 20 girdi

Fable öncesinden kalan 4.859 satır (4.884 anahtar) 20 girdiye bölündü; Erdem bunları yeni skill ile dışarıda çevirtti ve kalitesini kendisi kontrol etti. Erdem'in isteğiyle iki satır düzeltildi, gerisine dokunulmadı: 4.313 anahtar değişti, 571'i aynı kaldı. Paketler: `paketler/L1SOHBET` (3.972, plan ve ilk gün sohbetleri, kısa sözler, menü konuşmaları), `L2EKRAN` (615), `L3EKRANLUA` (287), `L4UI` (6), `L5ESYA` (4). [Son kontrol](../rapor/son_kontrol.md) temiz; oyun ekranında görülmedi, `test_*.py` bu ortamda çalıştırılmadı. Fable öncesinden geriye yaklaşık 9.700 satır kaldı. Ayrıca eksik olan `HOME_LEAVE` düğmesi ("Burası benim evim, gitmen lazım.") ve ipucu eklendi: `paketler/L6DUGME`, `L7IPUCU`.

## 28 Aralık 2026 · İtibar ekranı

İtibar ekranının 139 yazısı ve NPC'lerin oyuncuya "the Villain" dediği 13 konuşma satırı yenilendi; Erdem tabloyu onayladı. Seviye adları [kararlar](KARARLAR.md) ve [sözlükte](SOZLUK.md). İtibar puanı ayarının açıklamasındaki örnek de ekrandaki adla eşlendi (Haydut). Paketler: `paketler/ITIBAR_UI`, `ITIBAR_IGLUA`, `ITIBAR_RD`, `ITIBAR_SB`. [Son kontrol](../rapor/son_kontrol.md) temiz; oyun ekranında görülmedi.

## 28 Aralık 2026 · Eski satırlardan 4.000'lik parti

Fable öncesinden kalan 3.998 satır daha yeni skill ile Claude'a çevirtildi: 3.785'i değişti, 213'ü aynı kaldı. Paketler: `paketler/J1SIGINAK` (1.346, sığınak sohbetlerinin kalanı), `J2KARSI` (1.235, yolda karşılaşma sahneleri), `J3PLAN` (1.417, plan sohbetlerinin ilk bölümü). [Son kontrol](../rapor/son_kontrol.md) temiz; oyun ekranında görülmedi, `test_*.py` bu ortamda çalıştırılmadı. Fable öncesinden geriye yaklaşık 14.650 satır kaldı.

## 28 Aralık 2026 · Eski satırlardan 2.000'lik parti

Fable öncesinden kalan satırların 2.000'i yeni skill ile Claude'a yeniden çevirtildi: 1.868'i değişti, 132'si aynı kaldı. Paketler: `paketler/H1HIKAYE` (409, "Bana bir hikaye anlat" cevapları), `H2SORU` (866, sorulan soruların kalan cevapları), `H3SIGINAK` (725, sığınakta 180 sohbet). [Son kontrol](../rapor/son_kontrol.md) temiz; oyun ekranında görülmedi. Fable öncesinden geriye yaklaşık 18.650 satır kaldı.

`harici_paket.py al` satırın başındaki ve sonundaki tırnağı siliyor. Bu partide 21 satırın tırnağı pakete sonradan geri kondu. Eskiden işlenmiş 182 satırda tırnağın teki hala eksik.

## 28 Aralık 2026 · Yeniden çevrilen 19 girdi

F1KAPI_2'den F5SORU_7'ye kalan 19 girdi yeni skill ile Claude'a çevirtildi. Erdem eski ve yeni Türkçeyi yan yana tabloda onayladı. 2.001 satır işlendi: 1.910'u eski Türkçenin yerine geçti, 91'i zaten aynıydı. Paketler: `paketler/F1KAPI`, `F2ILAN`, `F3GRUP`, `F4ZIYARET`, `F5SORU`. Gerçek çoğul hitaplar ve konuşma ağzındaki "-dır" kalıpları paketlerde gerekçesiyle yazılı. [Son kontrol](../rapor/son_kontrol.md) temiz. Oyun ekranında henüz görülmedi.

Araba aküsü işinin iki yazısında "pil" Erdem'in onayıyla "akü" oldu (`paketler/AKU`).

## 28 Aralık 2026 · Atlanan satırlar

Modun Lua dosyalarında kalıp hiç çevrilmemiş 1.152 satır çevrildi: kapıdaki ziyaretçiler, mektuplar, plan konuşması, bitiş yayını, zırhlı düşman, yol arkadaşı emirleri, harita işaretleri ve Oluşturucu'nun kalan yazıları. Paketler: `paketler/KLKAPI`, `KLSOZ`, `KLYAYIN`, `KLZIRH`, `KLEKRAN`, `KLOLUS`. Erdem tabloyu onayladı. [Son kontrol](../rapor/son_kontrol.md) temiz.

[ALifeTR_Kalan.lua](../araclar/lua/ALifeTR_Kalan.lua) ile çevrilen şablonlar konuşma ekinin şablon listesine girmiyor (`Kalan_kalip.json`, `_konusma_sablonu_degil`); girince değerleri İngilizce kalıyordu. Satırlar modun Lua dosyaları oyun açılmadan çalıştırılarak denendi; oyun ekranında henüz görülmedi. Bilerek kalanlar: radyo yayınları ve Oluşturucu'nun kıyafet kartındaki tek sözcüklük değerler (warm, light, good gibi).

## 28 Aralık 2026 · Grup adları ve kod eki

130 grup adı Erdem'in onayıyla yenilendi, 82 ad aynı kaldı. Eski adları anan 57 onaylı satır da yeni adlara uyduruldu. Paketler: `paketler/GRUPAD*`. [Son kontrol](../rapor/son_kontrol.md) temiz.

Yeni kod eki [ALifeTR_Kalan.lua](../araclar/lua/ALifeTR_Kalan.lua), modun kodda parçalardan kurduğu yazıları çeviri yoluna bağlıyor. Grup adları baskın kartı, itibar listesi ve kapı mektubunda da sözlükteki Türkçesiyle çıkıyor. Oyunda İngilizce kalan 127 onaylı konuşma satırı da bağlandı. Ek, modun Lua dosyaları oyun açılmadan çalıştırılarak denendi; oyun ekranında henüz görülmedi. Kapıya gelen mektup, harita işareti ve kapıda alet isteyen ziyaretçi bu gönderimde henüz İngilizceydi; Türkçeleri aynı gün yukarıdaki "Atlanan satırlar" ile girdi. Onlar da oyun ekranında henüz görülmedi.

## 24 Aralık 2026 · Durum

4 Aralık'tan bu yana uzak karşılaşma altyazıları (6 Aralık), Oluşturucu aktarımı (7 Aralık), A-Life 1.5.5 ile ESKI31RD 46 ve 63–73 aktarımları (13 Aralık) ve 1.5.6 aktarımı (17 Aralık) yapıldı. Ayrıntılar aşağıda. Kurulu ana mod ve resmî EN tabanı 1.5.6.

Çeviri artık bu depoda, yerel AI ile yapılıyor. [Skill](../fable/oyun-yerellestirme-tr/SKILL.md) 28 Aralık'ta yenilendi, Erdem onayladı. 20 girdinin hepsi 28 Aralık'ta Claude ile çevrildi ve Erdem'in onayıyla işlendi (2.094 satır).

| Paket | Girdi | Satır |
|---|---:|---:|
| F1KAPI | 3 | 306 |
| F2ILAN | 3 | 275 |
| F3GRUP | 3 | 314 |
| F4ZIYARET | 4 | 447 |
| F5SORU | 7 | 752 |

Erdem F1KAPI_1 çıktısının tonunu beğendi. O satırlar skill'in 24 Aralık sürümüyle çevrildi. Kalan 19 girdi skill'in 28 Aralık sürümüyle çevrildi.

Önceki girdi ve çıktılar [24 Aralık arşivinde](arsiv/2026-12-24/fable-dosyalari/). Çıktısı gelmemiş ESKI31 girdileri de orada. ESKI31RD'nin 51. parçası da 24 Aralık'ta Erdem'in kararıyla arşive taşındı. İşlenmeyen 17 satırın mevcut onaylı Türkçesi korunuyor.

## 27 Kasım 2026

| İş | Durum |
|---|---|
| Yerel yama | Ana mod 1.5.4 için Türkçe yama 2.00 hazır. [Son kontrol](../rapor/son_kontrol.md) temiz. |
| Canlı deneme ve yayın | Yönetici sürüş ekranı ve güncel eklerin çok oyunculu denemesi bekliyor. Steam yüklemesini Erdem yapacak. |
| 27 Kasım Fable aktarımı | [SND1Y](../paketler/SND1Y.md), [SNE9Y](../paketler/SNE9Y.md) ve [SNE10Y](../paketler/SNE10Y.md) onayla işlendi. 980 replik yerel Workshop 2.00 paketinde doğrulandı. Son kontrol temiz; 15 dosyada yalnız RadioData.json değişti. |
| UY54Y | 54 replik onaylandı. Yerel Workshop 2.00 paketinde doğrulandı. |
| 29 Kasım Fable aktarımı | [SNAY](../paketler/SNAY.md) · 47 parçada 16.732 NPC repliği onaylandı. Son kontrol temiz. Yerel Workshop 2.00 paketinde RadioData.json güncellendi ve doğrulandı. |
| Arşiv | Önceki 21 girdi ve 21 çıktı [27 Kasım arşivinde](arsiv/2026-11-27/fable-dosyalari/). |
| Voices | Erdem Türkçe seslendirmeyi sürdürüyor. Altyazı incelemesine konuyu yeniden açtığında dönülecek. |

[Fable kullanımı](../fable/NASIL_KULLANILIR.md) · [Depo başlangıç sayfası](../README.md) · [Sözlük](SOZLUK.md) · [21–26 Kasım çalışma geçmişi](arsiv/2026-11-26/ILERLEME.md) · [Kapanan işler](arsiv/2026-11-26/)

Son temizlik doğrulaması: `araclar` unittest keşfinde 117 test geçti; Python sözdizimi kontrolü temiz. Lua görünür metin raporundaki üç Fable girdi bağlantısı 23 Kasım arşivine yöneltildi.

## 30 Kasım 2026 · Eski Türkçelerin yeniden çevirisi

31.323 adayın 31.187 kaydı kurulu ana mod 1.5.4 kaynaklarında doğrulandı ve Fable girdisine alındı. 27.446 diyalog, 3.674 oyun içi arayüz/Oluşturucu, 54 Sandbox, 9 UI ve 4 eşya adı. Oyun oturumunda tek tek gözlenmedi. 92 diyalog ve 44 arayüz kaydı için güncel eşleşme doğrulanamadı. [Ayıklanan anahtarlar](../rapor/ESKI31_kaynakta_dogrulanamayan.txt). SNAY girdi ve çıktıları 30 Kasım arşivinde. ESKI31 paketlerinin Türkçe çıktıları bekleniyor.

## 4 Aralık 2026 · ESKI31RD çıktı denetimi

Gelen 14 parçada (51–62, 74 ve 75) aktarım öncesi düzeltme gerekiyor.

- 51–56. parçalarda satır sonu noktalaması denetim eşiğinin altında (%1–15). 53. parçanın dosya adında fazladan nokta var.
- 56–62. parçalarda sırasıyla 30, 13, 42, 57, 24, 13 ve 17 beklenen numara eksik. 58. parçada ayrıca girdide bulunmayan bir numara var.
- 74. parçada altı şapkalı harf kullanımı ve tekil hitap sahnelerinde üç çoğul hitap işaretlendi. 75. parçada beş şapkalı harf kullanımı işaretlendi.

Bu parçalar düzeltme ve aktarım onayı bekliyor. Mevcut onaylı teslimin [son kontrolü](../rapor/son_kontrol.md) temiz. Yerel Workshop 2.00 paketindeki 15 dosya doğrulandı. Arayüz JSON'u teslimdeki metinlerle dört onaylı bilgi kutusu anahtarını içeriyor.

## 4 Aralık 2026 · ESKI31RD onaylı aktarım

Erdem'in aktarım onayıyla 52–55, 74 ve 75. parçaların 1.916 kaydı işlendi. Önceki onaylı metne göre 1.630 değer değişti. 53. parçanın dosya adı düzeltildi. Konuşma satırlarında eksik noktalama tamamlandı. Arayüz etiketleri ve kalıp parçaları bağlamlarına göre korundu. Şapkalı harfler ve doğrulanmış tekil hitaplar düzeltildi. Grup hitabı ve ettirgen emir istisnalarının gerekçeleri paket raporunda kayıtlı. [Paket kontrolü](../paketler/ESKI31RD_20261204.md)

Son kontrol temiz. Ana mod 1.5.4 için yerel Workshop 2.00 paketinde 15 dosya doğrulandı. Yalnız `RadioData.json` değişti. Aktarılan 1.916 değer onaylı dosya, teslim ve Workshop kopyasında birebir eşleşti. Başarıyla aktarılan altı girdi/çıktı çifti çalışma dizininden silindi. Oyun içi deneme ve Steam yüklemesi bekliyor. [Son kontrol](../rapor/son_kontrol.md)

51. parça numara olarak tam. `18607` için kaynakta geçen `Done. You gave one ` parçası, eşya adlarıyla birleştirilen takas sonucunun başlangıcı. Mevcut diyalog anahtarı tek başına bu cümleyi çevirmiyor. Satırın kapsam dışına alınması veya tam takas bildirimine yerelleştirme desteği eklenmesi gerekiyor. `18610` içerideki grubu soruyor ve çoğulu korunuyor. [Önceki kaynak tespiti](arsiv/2026-11-19/ILERLEME.md)

58. parçanın ilk numarası İngilizce anlam, konum ve sonraki numarayla doğrulanarak `1091` yerine `21091` yapıldı. 56–62. parçalarda kalan 195 eksik, dosyaların sonundaki aşağıdaki aralıklarda. Anahtarların tamamı eski Gemini Z1 paketinde var. Bu teslimin yeni Fable karşılıkları eldeki dosyalarda bulunamadı. 51 ve 56–62'nin girdi ve çıktı dosyaları çalışma dizininde duruyor.

| Parça | Eksik numaralar | Adet |
|---|---|---:|
| 56 | 20691–20720 | 30 |
| 57 | 21078–21090 | 13 |
| 58 | 21420–21460 | 41 |
| 59 | 21774–21830 | 57 |
| 60 | 22177–22200 | 24 |
| 61 | 22558–22570 | 13 |
| 62 | 22924–22940 | 17 |

56. parçanın mevcut satırlarında son noktalama oranı %1. Paket tamamlanınca noktalama denetimi de tekrarlanmalı. 60. parçadaki `22030` futbol takımı üyelerine yöneltilen söz olduğu için çoğul.

## 4 Aralık 2026 · ESKI31RDEK onaylı aktarım

56–62. parçaların eksik 195 repliği tek girdide birleştirildi ve Erdem'in bu pakete özel isteğiyle GPT-6.2 Sol yüksek düşünme düzeyinde çevrildi. Erdem'in onayıyla 195 kayıt işlendi ve 194 değer değişti. Son kontrol temiz. Bütün kayıtlar teslim ve yerel Workshop 2.00 kopyasında doğrulandı. Yerel paketin 15 dosyasından yalnız RadioData.json değişti. [Paket kontrolü](../paketler/ESKI31RDEK.md) · [Son kontrol](../rapor/son_kontrol.md)

Bu aktarım 56–62. parçaların eksik repliklerini kapsıyor. Bu parçaların daha önce gelen Fable satırları ile 51. parçadaki takas bildirimi ayrı olarak bekliyor.

## 4 Aralık 2026 · 51 ve 56–62. parçaların kalan Fable aktarımı

Erdem'in onayıyla 56–62. parçaların mevcut 2.395 Fable repliği ve 51. parçanın doğrulanabilen 353 satırı işlendi. Toplam 2.748 kaydın 2.682 değeri değişti. Önceden onaylı 195 ESKI31RDEK değeri korundu. 56. parçanın eksik son noktalaması ve şapkalı harfleri düzeltildi. 51. parçadaki yer adları özgün yazımlarıyla korundu. 18610 ve 22030'un gerçek çoğul hitabı muhafaza edildi. [Paket kontrolü](../paketler/ESKI31RDKALAN.md)

Son kontrol temiz. Yerel Workshop 2.00 paketindeki 15 dosyadan yalnız RadioData.json değişti. Aktarılan değerler teslim ve Workshop kopyasında birebir eşleşti. 56–62. parçalar, ek 195 replikle birlikte tam doğrulandı ve yedi girdi/çıktı çifti silindi. [Son kontrol](../rapor/son_kontrol.md)

51. parçanın girdi ve çıktı çifti duruyor. 18607 dinamik takas bildirimi. 18643–18649, 18651–18654 ve 18663–18667 hareket ve jest eşleştirme ifadeleri. Bunlar için aynı RadioData anahtarını kullanan bir altyazı yolu doğrulanamadı. 18643 yoldaş menüsünde Text.ui etiketi olarak da geçiyor. 18654 telsiz kayıtlarında da bulunuyor. Bu 17 kaydın mevcut onaylı değerleri korundu.

## 6 Aralık 2026 · Uzak karşılaşma altyazıları

Ana mod 1.5.4 için yerel Workshop 2.00 paketinde `Standoff.relay`, oyuncuya iletilen repliğin onaylı Türkçesini kullanıyor. Kurulu ana modun Lua dosyalarıyla ilk karşılaşma ve kimlik sorgusu havuzlarındaki 134 replik denendi. 12 karede uzak altyazısı oluşmadı, 13 karede 134 repliğin tamamı Türkçe çıktı. Yerel paketin 15 dosyası karşılaştırıldı ve yalnız konuşma eki değişti. Canlı oyun denemesi ve Steam yayını bekliyor. [Konuşma eki](../araclar/lua/ALifeTR_Konusma.lua) · [Regresyon testi](../araclar/test_konusma_font.py)

## 7 Aralık 2026 · Oluşturucu aktarımı

Erdem’in onayıyla GPT-6.2 Sol’un 61 yeni Oluşturucu çevirisi ve taşma denetimindeki 9 metin rötuşu işlendi. Oluşturucu eki değişkenli gösterimleri bağladı. Yerel Workshop 2.00 paketinin 15 dosyasından Oluşturucu Lua eki ve `IG_UI.json` değişti. 70 değer onaylı sözlük, teslim ve Workshop kopyasında eşleşti. Son kontrol temiz. Türkçe ve İngilizce için Lua gösterim denemeleri yapıldı. Canlı sığma kontrolü ve Steam yayını bekliyor. [Çeviri paketi](../paketler/OLUSTKACAK.md) · [Taşma denetimi](../rapor/olusturucu_tasma_2026-12-06.md)

## 12 Aralık 2026 · A-Life 1.5.5 için Fable girdileri

Resmî İngilizce tabanı Steam manifesti `5828370435519641215` ile eşlendi. 58 yeni arayüz anahtarından `Wait here` onaylı Türkçede zaten var. 55 yeni Sandbox anahtarı ve 4 değişen ipucu girdiye girdi. `IG_UI` içindeki iki eski telsiz anahtarı resmî tabandan çıktı. Bunlar `UI155` onaylı aktarımında teslimden de çıkacak. Wi-Fi konuşmasının üç eski diyalog anahtarı artık etkin ağaçta bulunmuyor. Yeni kablolu TV dalı `AGAC155` içinde.

| Paket | Satır | Çıktı dosyası |
|---|---:|---|
| Resmî arayüz farkı | 57 | [UI155_1.txt](arsiv/2026-12-24/fable-dosyalari/girdi/UI155_1.txt) |
| Sandbox farkı | 59 | [S155_1.txt](arsiv/2026-12-24/fable-dosyalari/girdi/S155_1.txt) |
| Lua arayüzü ve Dünya Durumu | 21 | [LUA155_1.txt](arsiv/2026-12-24/fable-dosyalari/girdi/LUA155_1.txt) |
| Görevler sekmesi açılışları | 133 | [TASK155_1.txt](arsiv/2026-12-24/fable-dosyalari/girdi/TASK155_1.txt) |
| NPC sözleri ve sahneler | 224 | [RD155_1.txt](arsiv/2026-12-24/fable-dosyalari/girdi/RD155_1.txt) · [RD155_2.txt](arsiv/2026-12-24/fable-dosyalari/girdi/RD155_2.txt) |
| Konuşma ağaçları | 47 | [AGAC155_1.txt](arsiv/2026-12-24/fable-dosyalari/girdi/AGAC155_1.txt) |

541 satırın TXT numarası, İngilizcesi ve hedef anahtarı altı haritayla karşılaştırıldı. `S155` içindeki dört değişen ipucu daha eski `M2b`, `SB1` ve `SB559R` haritalarında da bulunuyor. 1.5.5 aktarımında `S155` metni geçerli.

Dünya Durumu eki baskın özeti, karakolun en yaygın ret nedeni ve mevcut dünya için değişen nüfus havuzu açıklamasını bağladı. Dinamik değerler kaynakla eşlendi. Çoklu vuruşun resmî İngilizce ipucu eski davranışı anlatıyor. Anahtar karşılaştırması bu ipucunu değişiklik olarak saymıyor. Yalın gün adı ve mermi sayısı kullanan iki sahne repliği, genel ses çevirisine bağlandığında başka bağlamlarda da eşleşebileceği için ayrı gösterim incelemesi bekliyor.

1.5.5 kaynaklarıyla 119 test geçti. Son yüzde biçimi değişikliğinin hedefli Dünya Durumu testi de geçti. Build 42.22.2’de ayrı test profiliyle ana mod ve Türkçe yama birlikte yüklendi. Ana menüde Oluşturucu açıldı, bir konuşma satırı Türkçe döndü, Görevler bağlantısı kuruldu ve Dünya Durumu ekinin yeni baskın yolu çalıştı. Oluşturucu açılışında sekiz mevcut yüzde etiketinde Java biçim uyarısı görüldü. Yeni baskın şablonuna yüzde işareti Lua’da ekleniyor. Canlı bir oyun kaydında ve çok oyunculuda deneme bekliyor.

[Dünya Durumu eki](../araclar/lua/ALifeTR_L152.lua) · [Resmî EN sürümü](../kaynak/en/SURUM.txt)

## 13 Aralık 2026 · 1.5.5 ve ESKI31RD aktarımı

Erdem'in teknik kontrol koşullu onayıyla 1.5.5 için 541 kayıt işlendi. İki eski telsiz anahtarı teslimden çıktı. Beş ortak arayüz anahtarının karşılığı Lua sözlüğünden geliyor. Resmî anahtarlarda eksik yok. Dünya Durumu testi gerçek baskın ve karakol metinlerini ve çeviri bulunmadığında İngilizce gösterimi ayrı ayrı deniyor.

ESKI31RD 46 ve 63–73 parçalarından 4.091 kayıt işlendi, 3.944 değer değişti. 51. parçanın önceki aktarımı ve kapsam kararları korundu. Özgün TXT dosyaları notlarıyla duruyor. Birleşik aktarımda 788, 1466 ve 3961'in açılış tırnakları özgün çıktıyla eşlendi. Çoğul hitaplar, doğum anlatımları ve konuşma dilindeki ekler için gerekçeler [paket raporunda](../paketler/ESKI31RDARALIK.md).

63–72 parçalarının sırasıyla 61, 50, 62, 28, 51, 18, 4, 26, 22 ve 27 eksik satırı [ESKI31RDEK2_1.txt](arsiv/2026-12-24/fable-dosyalari/girdi/ESKI31RDEK2_1.txt) içinde. 349 kaydın eski Türkçesi yayımdaki değerlerle aynı. İki yeni haritadaki `_eski_numaralar` özgün sırayı saklıyor. Ek çeviri aynı adla fable/cikti içine geldiğinde ESKI31RDEK2 koduyla alınacak.

[Son kontrol](../rapor/son_kontrol.md) temiz. Yerel Workshop klasörü bulunmadığı için SteamCMD'deki 3833513956 paketinin posteri ve projenin yayın ayarlarıyla yeniden oluşturuldu. Sürüm 2.00, görünürlük public. 15 dosya ve 4.632 aktarım doğrulandı. Yayımlanmış kopyaya göre IG_UI, Sandbox, RadioData, Creator ve L152 değişti. Steam güncellemesini Erdem yapacak.

## 13 Aralık 2026 · ESKI31RDEK2 tamamlandı

Erdem'in bu pakete özel isteğiyle GPT-6.3 Astra'nın çevirdiği 349 replik onayla işlendi. 347 değer değişti, ikisi aynı kaldı. Aktarımda düşen 52, 179 ve 290 numaralı açılış tırnakları çıktıdaki gibi korundu. 106'daki gündelik kıyas için gerekçe [paket raporunda](../paketler/ESKI31RDEK2.md). [Son kontrol](../rapor/son_kontrol.md) temiz. Tüm 349 metin çıktı, onaylı sözlük, teslim ve yerel Workshop kopyasında eşleşti. 15 dosyadan yalnız RadioData.json değişti. Workshop 3833513956 için Steam yayını bekleniyor.


## 16 Aralık 2026 · 1.5.6 için tek Fable girdisi

Kurulu 1.5.6 (Steam manifesti `1432380111393854620`) ile 1.5.5 resmî EN tabanı karşılaştırıldı. IG_UI 32, Sandbox 14 yeni anahtar içeriyor. Silinen veya değeri değişen resmî anahtar yok. Accept deal, Refuse deal, Orders ve Search onaylı Lua sözlüklerinde mevcut. Search için ortak “Arama” karşılığını Oluşturucu ve esir panelinde birlikte değerlendir. Eski Lua kopyası bulunmadığından tüm eksiklerin 1.5.6'da eklendiği varsayılmıyor.

Fable'a yalnız [G156_1.txt](arsiv/2026-12-24/fable-dosyalari/girdi/G156_1.txt) verilecek. Çıktı `fable/cikti/G156_1.txt`. 157 eksik metin ve ayrı tutulan bir rötuş var. 22 ek eksik 32–35 ve 140–157 arasında. Beş standart harita özgün numaraları koruyor.

| Satırlar | Kod | Hedef |
|---|---|---|
| 1–28 | G156UI | IG_UI |
| 29–35 | G156LUA | IG_UI_lua |
| 36–49 | G156S | Sandbox |
| 50–157 | G156RD | RadioData_lua |
| 158 | G156R | Sandbox · MultiHit_tooltip için ayrı rötuş önerisi |

Çıktı gelince [ayırıcıyı](../araclar/g156_ayir.py) önce parametresiz çalıştır. `--dizin` ile yeni bir geçici dizine böl. Her kod için `harici_paket.py al KOD <dizin>/KOD_1.txt` ve `paket_kontrol.py KOD` kullan. Önce kurulu EN sürümünü yeniden doğrula ve resmî tabanı eşle. G156R mevcut onaylı değeri değiştirir, öneriyi ayrıca göster. 140–143 gerçek ekip hitabıdır. Satır 35 için `ALifeTR_L152.lua` içindeki görev günlüğüne `alifetr.mission.log` bağlamıyla `Report back to {who}` eşlemesi eklenmeli. İsimsiz geri dönüşü koru. Varsayılan çoklu vuruş yolu eski kutuyu kullanmıyor (ALifeCombatStrike.lua, 1269–1277).

158 satırın geçici dizinde örnek çıktıyla dağıtımı ve harita eşleşmesi doğrulandı. Gerçek aktarım yapılmadı. EN tabanı, onaylı metinler, teslim ve Workshop değişmedi. Oyun açılmadı.

## 17 Aralık 2026 · 1.5.6 yerel Workshop paketi hazır

Erdem’in teknik kontrol temizse aktarım onayıyla [G156 çıktısı](arsiv/2026-12-24/fable-dosyalari/cikti/G156_1.txt) beş pakete ayrıldı ve 158 satırın tamamı işlendi. Kurulu manifest değişmedi. Resmî EN tabanı 1.5.6 ile eşlendi. Teslime 35 arayüz metni, 14 Sandbox metni ve 108 replik eklendi. Değişen tek eski değer 158. satırdaki çoklu vuruş ipucu. Hiçbir eski anahtar silinmedi.

[G156RD raporundaki](../paketler/G156RD.md) “tamam” ve “bir” başlangıçları farklı sahnelerdeki alternatifler. 140–143 ekibe söyleniyor. Çoğullar ve teslimdeki yazım korundu. Görev günlüğünde ad içeren geri dönüş satırı yalnız ilgili görevin günlük kaydı eşleştiğinde çevriliyor. İsimsiz karşılık korunuyor.

[Son kontrol](../rapor/son_kontrol.md) temiz. Oyun açılmadan 120 test geçti. 143 arayüz ve diyalog kaydı Lua üzerinden sınandı. Sağlık yüzdesi için Java biçimlendirmesinin çift yüzdeyi teke indirmesi testte taklit edildi. 158 değer TXT, paketler, onaylı dosyalar, teslim ve yerel Workshop arasında eşleşti. Beş Lua eki ve ana menü bilgi kutusu korundu. Yerel paketin 15 dosyasından IG_UI.json, RadioData.json, Sandbox.json ve ALifeTR_L152.lua değişti. Yama sürümü 2.00. Steam 3833513956 güncellemesini Erdem yapacak.
