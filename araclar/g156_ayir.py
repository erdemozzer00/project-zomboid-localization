"""G156'nın tek Fable çıktısını doğrular. --dizin ile harici_paket için ayırır."""
import argparse
import json
import re
from collections import Counter
from pathlib import Path

KOK = Path(__file__).resolve().parents[1]
KODLAR = ("G156UI", "G156LUA", "G156S", "G156RD", "G156R")
OZEL = re.compile(r"\{[^{}]*\}|%%|%|\\n|captive_low_needs")


def ayir(metin):
    satirlar = {}
    for satir in metin.splitlines():
        if not satir.strip():
            continue
        no, _, tr = satir.partition("|")
        tr = tr.strip()
        beklenen = str(len(satirlar) + 1)
        if no.strip() != beklenen or not tr or "|" in tr:
            raise ValueError(f"Beklenen satır {beklenen} | Türkçe")
        satirlar[beklenen] = tr
    if len(satirlar) != 158:
        raise ValueError(f"158 satır bekleniyor, gelen {len(satirlar)}")

    sonuc, numaralar, anahtarlar = {}, [], set()
    for kod in KODLAR:
        yol = KOK / "paketler/haritalar" / f"{kod}_harita.json"
        harita = json.loads(yol.read_text(encoding="utf-8"))
        parca = []
        for no, (anahtar, en, _) in harita["satirlar"].items():
            tr = satirlar[no]
            if Counter(OZEL.findall(tr)) != Counter(OZEL.findall(en.replace("\n", r"\n"))):
                raise ValueError(f"{no}. satırdaki özel diziler kaynakla uyuşmuyor")
            parca.append(f"{no} | {tr}\n")
            numaralar.append(no)
            anahtarlar.add(anahtar)
        sonuc[f"{kod}_1.txt"] = "".join(parca)
    if numaralar != list(satirlar) or len(anahtarlar) != 158:
        raise ValueError("G156 haritalarında eksik, sırasız veya tekrarlı kayıt var")
    return sonuc


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dizin", type=Path, help="Yeni, boş bir çalışma dizini")
    args = parser.parse_args()
    kaynak = KOK / "fable/cikti/G156_1.txt"
    parcalar = ayir(kaynak.read_text(encoding="utf-8-sig"))
    if args.dizin:
        args.dizin.mkdir(parents=True, exist_ok=False)
        for ad, veri in parcalar.items():
            with (args.dizin / ad).open("x", encoding="utf-8", newline="\n") as f:
                f.write(veri)
    for ad, veri in parcalar.items():
        print(ad, len(veri.splitlines()))
