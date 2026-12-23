"""Şema sorgusunun çıktısını (CSV) rehberle karşılaştırır.
Kullanım: python dogrulama/karsilastir.py sema.csv"""
import csv
import io
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "arac"))
from veri_uret import oku

BASLIK = ("TABLO", "ALAN", "TIP", "UZUNLUK", "ANAHTAR")


def csv_oku(yol):
    ham = Path(yol).read_bytes()
    kodlar = ["utf-8-sig", "cp1254", "latin-1"]
    if ham[:2] in (b"\xff\xfe", b"\xfe\xff"):
        kodlar = ["utf-16"]
    for kod in kodlar:
        try:
            metin = ham.decode(kod)
            break
        except UnicodeDecodeError:
            pass
    ayrac = max(",;\t|", key=metin.split("\n", 1)[0].count)
    satirlar = []
    for s in csv.DictReader(io.StringIO(metin), delimiter=ayrac):
        s = {(k or "").strip().upper(): (v or "").strip() for k, v in s.items() if not isinstance(v, list)}
        satirlar.append({a: s.get(a, "") for a in BASLIK})
    if not satirlar or not satirlar[0]["TABLO"] or not satirlar[0]["ALAN"]:
        sys.exit("CSV'de TABLO ve ALAN başlıkları bulunamadı.")
    return satirlar


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    sizde = {}
    for s in csv_oku(sys.argv[1]):
        sizde.setdefault(s["TABLO"].upper(), {})[s["ALAN"].upper()] = s
    rehber = {t[0]: t for _, _, liste in oku() for t in liste if t[2]}
    ortak = [t for t in rehber if t in sizde]
    yok = [t for t in rehber if t not in sizde]
    tamam, detay = 0, []
    for t in ortak:
        ad, _, alanlar, _, anahtar, _, _ = rehber[t]
        eksik = [a[0] for a in alanlar if a[0].upper() not in sizde[t]]
        tip = []
        for a, r_tip, _, _ in alanlar:
            g = sizde[t].get(a.upper())
            if not g or not g["TIP"] or r_tip == "-":
                continue
            if g["TIP"].lower() != r_tip:
                tip.append(f"`{a}` (rehber {r_tip}, sizde {g['TIP']})")
        s_anahtar = {a for a, g in sizde[t].items() if g["ANAHTAR"].upper() == "X"}
        r_anahtar = set(filter(None, anahtar.upper().split(", ")))
        anahtar_farki = bool(s_anahtar and r_anahtar and s_anahtar != r_anahtar)
        if not (eksik or tip or anahtar_farki):
            tamam += 1
            continue
        detay += [f"## {t}", ""]
        if eksik:
            detay += ["Sizde olmayan alanlar: " + ", ".join(f"`{a}`" for a in eksik), ""]
        if anahtar_farki:
            detay += ["Sizdeki anahtar: " + ", ".join(f"`{a}`" for a in sizde[t] if a in s_anahtar), ""]
        if tip:
            detay += ["Tipi farklı: " + ", ".join(tip), ""]
    ozet = [f"- Karşılaştırılan tablo: {len(ortak)}", f"- Tamamen uyuşan: {tamam}",
            f"- Farklı: {len(ortak) - tamam}", f"- Çıktıda bulunmayan tablo: {len(yok)}"]
    o = ["# Fark Raporu", ""] + ozet + [""]
    if yok:
        o += ["## Çıktıda bulunmayan tablolar", "", ", ".join(f"`{t}`" for t in yok), ""]
    Path("fark-raporu.md").write_text("\n".join(o + detay), encoding="utf-8")
    print("\n".join(ozet) + "\nAyrıntı: fark-raporu.md")


if __name__ == "__main__":
    main()
