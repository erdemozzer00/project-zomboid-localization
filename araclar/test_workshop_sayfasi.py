"""Steam sayfası başlığı ve açıklamasının workshop.txt'ye doğru yazıldığını denetler.

Çalıştırma: python -B -X utf8 araclar/test_workshop_sayfasi.py
"""
import sys
import tempfile
import unittest
from datetime import date
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import workshop_kur as W  # noqa: E402


def oyun_gibi_oku(yol):
    """SteamWorkshopItem.readWorkshopTxt: satırı kırpar, description= satırlarını \\n ile birleştirir."""
    alan, aciklama = {}, ""
    for satir in yol.read_text(encoding="utf-8").splitlines():
        satir = satir.strip()
        if satir.startswith("description="):
            aciklama += ("\n" if aciklama else "") + satir.replace("description=", "")
        elif "=" in satir:
            anahtar, deger = satir.split("=", 1)
            alan[anahtar] = deger
    return alan, aciklama


class SayfaTesti(unittest.TestCase):
    def test_tarih_ve_surum_doldurulur(self):
        metin = W.sayfa_aciklamasi(date(2027, 2, 3))
        self.assertIn(f"A-Life {W.alife_surumu()} ile uyumlu · Son güncelleme: 3 Şubat[/b]", metin)
        self.assertNotIn("{", metin)

    def test_oyun_ayni_basligi_ve_aciklamayi_okur_diger_alanlar_korunur(self):
        with tempfile.TemporaryDirectory() as d:
            ws = Path(d) / "workshop.txt"
            ws.write_text("version=1\nid=42\ntitle=eski\ndescription=eski\ntags=A;B\nvisibility=private\n", encoding="utf-8")
            W.workshop_metaverisi_yaz(ws)
            W.workshop_metaverisi_yaz(ws)  # tekrar yazınca birikmesin
            alan, aciklama = oyun_gibi_oku(ws)
        self.assertEqual(alan, {"version": "1", "id": "42", "title": W.SAYFA_BASLIGI, "tags": "A;B", "visibility": "private"})
        self.assertEqual(aciklama, W.sayfa_aciklamasi())

    def test_oyun_ici_mod_listesinde_steam_kodu_yok(self):
        self.assertNotIn("[h1]", W.MOD_INFO)
        self.assertIn(f"name={W.MOD_ADI}\n", W.MOD_INFO)


if __name__ == "__main__":
    unittest.main()
