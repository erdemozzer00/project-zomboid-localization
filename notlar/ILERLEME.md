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
