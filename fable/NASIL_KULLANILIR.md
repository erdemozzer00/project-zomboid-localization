# Yerel AI ile Türkçe oyun çevirisi

1. Çeviri bu depoda yapılır. Çeviren yalnızca [oyun-yerellestirme-tr](oyun-yerellestirme-tr/SKILL.md) dosyasını ve verilen girdiyi okur. İkinci bir skill gerekmez.
2. Her TXT'yi temiz bir oturumda ya da kendi alt ajanında çevirt. Girdiler `fable/girdi/` içinde. Klasörlerin adları eski araçlarla uyumluluk için korunuyor.
3. Şu istemi kullan.

> `fable/oyun-yerellestirme-tr/SKILL.md` dosyasını oku, sonra `fable/girdi/<AD>.txt` dosyasını ona göre çevir. Çıktıyı `fable/cikti/<AD>.txt` dosyasına yaz. Başka dosya açma, satırları tek tek kendin yaz.

4. Çıktı aynı adla `fable/cikti/` içinde, UTF-8 ve yalnızca `N | Türkçe` satırlarından oluşur.
5. Üretim paketlerinde teknik kontrol ve Erdem'in onayından sonra aktarım yapılır. Özel çıktı adı verilen eski paketlerde paket talimatını izle.

## İlk deneme

Önce yalnız [F1KAPI_1.txt](girdi/F1KAPI_1.txt) çevrildi, Erdem tonu onayladı, ardından kalan 19 girdi çevrildi. `fable/girdi/` içindeki 20 girdinin hepsi 28 Aralık 2026'da işlendi; bekleyen girdi yok.

## Proje içindeki kaynaklar

`araclar/sahne/` paket hazırlama aracının bağlam notlarını, `paketler/haritalar/` üretim paketlerinin satır eşlemelerini içerir. [İlerleme](../notlar/ILERLEME.md) açık işleri gösterir. Tarihli arşivler iş kuyruğu değildir.

[Örnek N153_2 girdisi](../notlar/arsiv/2026-11-23/fable-dosyalari/girdi/N153_2.txt) ile [onaylı çıktısı](../notlar/arsiv/2026-11-23/fable-dosyalari/cikti/N153_2.txt) biçim örneğidir.
