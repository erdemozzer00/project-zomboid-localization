# İlerleme · 27 Kasım 2026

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
