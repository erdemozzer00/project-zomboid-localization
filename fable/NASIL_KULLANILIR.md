# Gemini veya Claude ile Türkçe oyun çevirisi

1. [oyun-yerellestirme-tr](oyun-yerellestirme-tr/SKILL.md) dosyasını kullandığın ortamda bir kez yükle. Eski sürüm yüklüyse aynı isimli skill'i güncelle. Depoya erişim veya ikinci bir skill gerekmez.
2. Her TXT için yeni sohbet aç. Yalnızca o paketi `fable/girdi/` içinden ekle. Klasörlerin adları eski araçlarla uyumluluk için korunuyor.
3. Şu istemi kullan.

> /oyun-yerellestirme-tr skill'ine uyarak ekteki TXT'yi çevir.

4. Modelin verdiği UTF-8 TXT'yi `fable/cikti/` içine aynı adla koy. Sohbet yanıtı aldıysan yalnızca `N | Türkçe` satırlarını kaydet. Kod bloğu sınırlarını dosyaya ekleme.
5. Paketi Codex'e bildir. Üretim paketlerinde teknik kontrol ve Erdem'in onayından sonra aktarım yapılır. Özel çıktı adı verilen eski paketlerde paket talimatını izle.

## İlk deneme

[DENE20_1.txt](girdi/DENE20_1.txt) dosyasında 18 konuşma satırı ve iki arayüz ipucu var. Çıktıyı mevcut Türkçeyle karşılaştırmak için geri getir. Bu deneme üretim paketlerinden ayrıdır ve yamaya aktarılmaz.

## Proje içindeki kaynaklar

`araclar/sahne/` paket hazırlama aracının bağlam notlarını, `paketler/haritalar/` üretim paketlerinin satır eşlemelerini içerir. [İlerleme](../notlar/ILERLEME.md) açık işleri gösterir. Tarihli arşivler iş kuyruğu değildir.

[Örnek N153_2 girdisi](../notlar/arsiv/2026-11-23/fable-dosyalari/girdi/N153_2.txt) ile [onaylı çıktısı](../notlar/arsiv/2026-11-23/fable-dosyalari/cikti/N153_2.txt) biçim örneğidir.
