import unittest

from harici_paket import dis_tirnagi_temizle


class TirnakTesti(unittest.TestCase):
    def test_dis_cift(self):
        for line in ['  "Tamam." ', '“Tamam.”', '  Tamam.  ']:
            self.assertEqual(dis_tirnagi_temizle(line), 'Tamam.')

    def test_alinti_ve_tek_tirnak_korunur(self):
        for line in ['"Bırakın beni" diyor.', 'Cevap belli: "Hayır."',
                     '“İmdat” diye seslendi.', 'Dedi ki: “Bekle.”',
                     '"Evet" dedi, "hayır"', '"Eksik', 'Eksik"', '“Eksik', 'Eksik”',
                     '"Karışık”', '"', '“', '”']:
            with self.subTest(line=line):
                self.assertEqual(dis_tirnagi_temizle(line), line)
