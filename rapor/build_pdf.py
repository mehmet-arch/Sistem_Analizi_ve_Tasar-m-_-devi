#!/usr/bin/env python3
"""
EgeMasraf — Sistem Tasarım Dosyası PDF Derleyici
=================================================
`rapor/sections/*.md` dosyalarını ve `ekranlar/stitch-istemleri.md` ekini
Yüregir (2001) Çizelge 7.1 yapısına uygun, A4 (11pt, 1.15 satır aralığı),
otomatik İçindekiler tablolu (gerçek sayfa numaralı) profesyonel PDF'e derler.

Kullanım (depo kök dizininden veya rapor/ klasöründen):
    python3 rapor/build_pdf.py

Gereksinimler:
    - Python 3.10+ (standart kütüphane)
    - Playwright + Chromium (`playwright` Python paketi)
"""

from __future__ import annotations

import html
import re
import tempfile
from dataclasses import dataclass
from pathlib import Path
from typing import Dict, List, Optional, Tuple

from playwright.sync_api import sync_playwright

# ---------------------------------------------------------------------------
# Yollar ve Bölüm Sırası (Çizelge 7.1)
# ---------------------------------------------------------------------------

SCRIPT_DIR = Path(__file__).resolve().parent
REPO_ROOT = SCRIPT_DIR.parent
SECTIONS_DIR = SCRIPT_DIR / "sections"
OUTPUT_PDF = SCRIPT_DIR / "sistem-tasarim-dosyasi.pdf"

SECTION_FILES = [
    "00-kapak-ozet.md",
    "01-planlama.md",
    "02-analiz.md",
    "03-tasarim.md",
    "04-veritabani-test-gecis.md",
    "05-degerlendirme-kaynakca-ekler.md",
]


@dataclass
class HeadingItem:
    level: int
    text: str
    slug: str
    is_appendix: bool = False
    page_num: Optional[int] = None


# ---------------------------------------------------------------------------
# Yardımcı Fonksiyonlar
# ---------------------------------------------------------------------------

TR_SLUG_MAP = str.maketrans({
    "ç": "c", "Ç": "c",
    "ğ": "g", "Ğ": "g",
    "ı": "i", "İ": "i", "I": "i",
    "ö": "o", "Ö": "o",
    "ş": "s", "Ş": "s",
    "ü": "u", "Ü": "u",
})


def make_slug(text: str, used: Dict[str, int]) -> str:
    plain = re.sub(r"<[^>]+>", "", text)
    plain = re.sub(r"[`*_~]", "", plain)
    base = plain.translate(TR_SLUG_MAP).lower()
    base = re.sub(r"[^a-z0-9]+", "-", base).strip("-")
    if not base:
        base = "bolum"
    base = "s-" + base[:48]
    count = used.get(base, 0) + 1
    used[base] = count
    return base if count == 1 else f"{base}-{count}"


def normalize_h1_title(raw_title: str) -> str:
    """Bölüm 1..6 başlık biçimini rapor genelinde tekdüze hale getirir."""
    t = raw_title.strip()
    if re.match(r"^3\.\s+Tasarım", t):
        return "Bölüm 3: Tasarım (Aşama 3)"
    if re.match(r"^4\.\s+Veritabanı", t):
        return "Bölüm 4: Veritabanı, Test ve Uygulamaya Geçiş (Aşama 4)"
    return t


def resolve_includes(text: str, repo_root: Path) -> str:
    """<!-- INCLUDE: path/to/file.md --> yer tutucularını dinamik olarak yerleştirir."""
    pattern = re.compile(r"<!--\s*INCLUDE:\s*([^\s]+)\s*-->")

    def _repl(match: re.Match) -> str:
        rel_path = match.group(1).strip()
        target = (repo_root / rel_path).resolve()
        if not target.exists():
            raise FileNotFoundError(f"INCLUDE dosyası bulunamadı: {target}")
        return target.read_text(encoding="utf-8").strip()

    return pattern.sub(_repl, text)


def parse_cover_metadata(md_text: str) -> Tuple[Dict[str, str], str]:
    """00-kapak-ozet.md içinden kapak künyesini ayırır, kalan gövdeyi döndürür."""
    meta: Dict[str, str] = {}
    cover_match = re.search(
        r"<div\s+class=[\"']cover-page[\"']>(.*?)</div>",
        md_text,
        flags=re.S | re.I,
    )
    rest = md_text
    if cover_match:
        cover_block = cover_match.group(1)
        rest = md_text[cover_match.end():].lstrip()
        rest = re.sub(r"^\s*---+\s*\n", "", rest)

        h1_m = re.search(r"^#\s+(.+)$", cover_block, flags=re.M)
        if h1_m:
            meta["title"] = h1_m.group(1).strip()
        h3_m = re.search(r"^###\s+(.+)$", cover_block, flags=re.M)
        if h3_m:
            meta["doc_type"] = h3_m.group(1).strip()

        for line in cover_block.splitlines():
            line = line.strip()
            if line.startswith("|") and line.endswith("|"):
                parts = [c.strip() for c in line.strip("|").split("|")]
                if len(parts) >= 2 and not re.match(r"^[-:]+$", parts[0]):
                    key = re.sub(r"[*`]", "", parts[0]).strip()
                    val = parts[1].strip()
                    if key and key != "Proje Künyesi":
                        meta[key] = val
    return meta, rest


def format_inline(text: str) -> str:
    """Markdown satır içi biçimlendirmesini güvenli HTML'e dönüştürür."""
    code_tokens: List[str] = []

    def _save_code(m: re.Match) -> str:
        idx = len(code_tokens)
        code_tokens.append(f"<code>{html.escape(m.group(1))}</code>")
        return f"\x00CODE{idx}\x00"

    text = re.sub(r"`([^`]+)`", _save_code, text)
    text = re.sub(r"<br\s*/?>", "\x00BR\x00", text, flags=re.I)

    esc_tokens: List[str] = []

    def _save_esc(m: re.Match) -> str:
        idx = len(esc_tokens)
        esc_tokens.append(html.escape(m.group(1)))
        return f"\x00ESC{idx}\x00"

    text = re.sub(r"\\([*_`\[\]()#\\])", _save_esc, text)
    text = html.escape(text, quote=False)

    text = re.sub(
        r"\[([^\]]+)\]\((https?://[^)\s]+)\)",
        r'<a href="\2">\1</a>',
        text,
    )

    text = re.sub(r"\*\*\*(.+?)\*\*\*", r"<strong><em>\1</em></strong>", text)
    text = re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", text)
    text = re.sub(r"(?<!\*)\*([^*\n]+?)\*(?!\*)", r"<em>\1</em>", text)

    text = re.sub(
        r"(?<!['\"=])(https?://[^\s<)]+)",
        r'<a href="\1">\1</a>',
        text,
    )

    text = text.replace("\x00BR\x00", "<br>")
    for idx, val in enumerate(esc_tokens):
        text = text.replace(f"\x00ESC{idx}\x00", val)
    for idx, val in enumerate(code_tokens):
        text = text.replace(f"\x00CODE{idx}\x00", val)

    return text


def split_md_table_row(line: str) -> List[str]:
    r"""Kaçışlı \| işaretini bozmadan Markdown tablo satırını hücrelere ayırır."""
    s = line.strip()
    if s.startswith("|"):
        s = s[1:]
    if s.endswith("|"):
        s = s[:-1]
    cells = re.split(r"(?<!\\)\|", s)
    return [c.replace("\\|", "|").strip() for c in cells]


def is_table_separator(line: str) -> bool:
    s = line.strip()
    if "|" not in s:
        return False
    parts = split_md_table_row(s)
    return bool(parts) and all(re.match(r"^:?-{2,}:?$", p.strip()) for p in parts)


def parse_alignments(sep_line: str) -> List[str]:
    aligns: List[str] = []
    for p in split_md_table_row(sep_line):
        p = p.strip()
        if p.startswith(":") and p.endswith(":"):
            aligns.append("center")
        elif p.endswith(":"):
            aligns.append("right")
        else:
            aligns.append("left")
    return aligns


class MarkdownCompiler:
    """Ödev raporunun tüm Markdown yapılarını temiz HTML5'e çevirir."""

    def __init__(self, base_dir: Path, used_slugs: Dict[str, int]):
        self.base_dir = base_dir
        self.used_slugs = used_slugs
        self.headings: List[HeadingItem] = []
        self.in_appendix = False
        self.embedded_images: List[Path] = []
        self._last_table_is_dict = False

    def resolve_image(self, src: str) -> Tuple[str, bool]:
        resolved = (self.base_dir / src).resolve()
        if not resolved.exists():
            raise FileNotFoundError(f"Görsel bulunamadı: {src} -> {resolved}")
        self.embedded_images.append(resolved)
        is_screen = "ekranlar" in resolved.parts
        return resolved.as_uri(), is_screen

    def compile(self, md_text: str) -> str:
        lines = md_text.splitlines()
        out: List[str] = []
        i = 0
        n = len(lines)

        while i < n:
            line = lines[i]
            stripped = line.strip()

            # Boş satır veya HTML yorumu
            if not stripped or re.match(r"^<!--.*-->$", stripped):
                i += 1
                continue

            # Yatay çizgi ---
            if re.match(r"^-{3,}$", stripped):
                out.append('<hr class="section-divider">')
                i += 1
                continue

            # Özel yan-yana Ekran Tanıtım Kartı (### 3.2.x Ekran E-0x ...)
            scr_h = re.match(r"^###\s+(3\.2\.\d+\s+Ekran\s+E-\d+.+)$", stripped)
            if scr_h:
                block_html, i = self._parse_screen_showcase(lines, i, scr_h.group(1).strip())
                out.append(block_html)
                continue

            # Kod bloğu ```lang
            fence_m = re.match(r"^```(\w*)\s*$", stripped)
            if fence_m:
                lang = fence_m.group(1) or "text"
                code_lines: List[str] = []
                i += 1
                while i < n and not lines[i].strip().startswith("```"):
                    code_lines.append(lines[i])
                    i += 1
                i += 1
                code_html = html.escape("\n".join(code_lines))
                cls = f"code-block lang-{lang}"
                if len(code_lines) > 10:
                    cls += " code-compact"
                out.append(f'<pre class="{cls}"><code>{code_html}</code></pre>')
                continue

            # Başlık # .. ####
            h_m = re.match(r"^(#{1,4})\s+(.+?)\s*$", stripped)
            if h_m:
                level = len(h_m.group(1))
                raw_title = h_m.group(2).strip()
                if level == 1:
                    raw_title = normalize_h1_title(raw_title)
                    if raw_title.lower().startswith("ekler"):
                        self.in_appendix = True
                slug = make_slug(raw_title, self.used_slugs)
                plain_title = re.sub(r"[`*_]", "", raw_title)
                if level <= 2:
                    self.headings.append(
                        HeadingItem(
                            level=level,
                            text=plain_title,
                            slug=slug,
                            is_appendix=self.in_appendix,
                        )
                    )
                extra_cls = ""
                if level == 1 and raw_title.lower().startswith("ekler"):
                    extra_cls = ' class="appendix-banner"'
                elif level == 1:
                    extra_cls = ' class="chapter-title"'
                elif level == 2 and self.in_appendix and raw_title.startswith("Ek-"):
                    extra_cls = ' class="appendix-sub"'
                out.append(
                    f'<h{level} id="{slug}"{extra_cls}>{format_inline(raw_title)}</h{level}>'
                )
                i += 1
                continue

            # Görsel paragrafı ![alt](src)
            img_m = re.match(r"^!\[([^\]]*)\]\(([^)]+)\)\s*$", stripped)
            if img_m:
                alt_text = img_m.group(1).strip()
                img_src = img_m.group(2).strip()
                uri, is_screen = self.resolve_image(img_src)

                caption_html = ""
                j = i + 1
                while j < n and not lines[j].strip():
                    j += 1
                if j < n and re.match(r"^\*\*Şekil\s+\d+\.\d+[:.]\*\*", lines[j].strip()):
                    caption_html = format_inline(lines[j].strip())
                    i = j + 1
                else:
                    if alt_text.startswith("Şekil "):
                        if ":" in alt_text:
                            lbl, rest = alt_text.split(":", 1)
                            caption_html = (
                                f"<strong>{html.escape(lbl.strip())}:</strong> "
                                f"{format_inline(rest.strip())}"
                            )
                        else:
                            caption_html = f"<strong>{html.escape(alt_text)}</strong>"
                    else:
                        caption_html = format_inline(alt_text)
                    i += 1

                fig_cls = "figure-box screen-figure" if is_screen else "figure-box diagram-figure"
                if "06-akis-cizelgesi" in img_src:
                    fig_cls += " tall-diagram"
                elif (
                    "04-vad-duzey1" in img_src
                    or "05-er-diyagrami" in img_src
                    or "09-uml-sinif" in img_src
                ):
                    fig_cls += " medium-diagram"

                out.append(
                    f'<figure class="{fig_cls}">'
                    f'<img src="{uri}" alt="{html.escape(alt_text)}">'
                    f"<figcaption>{caption_html}</figcaption>"
                    f"</figure>"
                )
                continue

            # Tablo bloğu
            if "|" in stripped and i + 1 < n and is_table_separator(lines[i + 1]):
                headers = split_md_table_row(lines[i])
                aligns = parse_alignments(lines[i + 1])
                rows: List[List[str]] = []
                i += 2
                while i < n and lines[i].strip().startswith("|"):
                    rows.append(split_md_table_row(lines[i]))
                    i += 1
                col_count = len(headers)
                tbl_cls = "data-table"
                if self._last_table_is_dict:
                    tbl_cls += " dict-table"
                    self._last_table_is_dict = False
                elif col_count >= 8:
                    tbl_cls += " wide-table"
                elif col_count >= 6:
                    tbl_cls += " compact-table"

                parts = [f'<table class="{tbl_cls}"><thead><tr>']
                for idx, h in enumerate(headers):
                    al = aligns[idx] if idx < len(aligns) else "left"
                    parts.append(f'<th style="text-align:{al}">{format_inline(h)}</th>')
                parts.append("</tr></thead><tbody>")
                for r in rows:
                    row_plain = " ".join(r).lower()
                    tr_cls = ""
                    if "toplam" in (r[0].lower() if r else "") or "genel toplam" in row_plain:
                        tr_cls = ' class="total-row"'
                    parts.append(f"<tr{tr_cls}>")
                    for idx in range(col_count):
                        cell = r[idx] if idx < len(r) else ""
                        al = aligns[idx] if idx < len(aligns) else "left"
                        parts.append(f'<td style="text-align:{al}">{format_inline(cell)}</td>')
                    parts.append("</tr>")
                parts.append("</tbody></table>")
                out.append("".join(parts))
                continue

            # Alıntı bloğu > ...
            if stripped.startswith(">"):
                bq_lines: List[str] = []
                while i < n and lines[i].strip().startswith(">"):
                    content = re.sub(r"^>\s?", "", lines[i].strip())
                    bq_lines.append(content)
                    i += 1
                joined = "<br>".join(format_inline(l) for l in bq_lines)
                cls = "callout-box sim-banner" if "SİMÜLASYON" in joined else "callout-box"
                out.append(f'<blockquote class="{cls}">{joined}</blockquote>')
                continue

            # Liste bloğu (* / - veya 1.)
            if re.match(r"^\s*([-*]|\d+\.)\s+", line):
                list_html, i = self._parse_list(lines, i)
                out.append(list_html)
                continue

            # Normal paragraf
            para_lines: List[str] = []
            while i < n:
                cur = lines[i]
                cur_s = cur.strip()
                if (
                    not cur_s
                    or re.match(r"^<!--.*-->$", cur_s)
                    or re.match(r"^-{3,}$", cur_s)
                    or cur_s.startswith("```")
                    or re.match(r"^#{1,4}\s+", cur_s)
                    or re.match(r"^!\[[^\]]*\]\([^)]+\)\s*$", cur_s)
                    or cur_s.startswith(">")
                    or re.match(r"^\s*([-*]|\d+\.)\s+", cur)
                    or ("|" in cur_s and i + 1 < n and is_table_separator(lines[i + 1]))
                ):
                    break
                para_lines.append(cur_s)
                i += 1

            raw_para = "\n".join(para_lines)
            if len(para_lines) > 1:
                para_html = "<br>".join(format_inline(pl) for pl in para_lines)
            else:
                para_html = format_inline(raw_para)

            p_cls = ""
            if re.match(r"^\*\*Tablo\s+[A-Z0-9]+\.[0-9]+[:.]\*\*", raw_para):
                p_cls = ' class="table-caption"'
                if "Fiziksel Veri Sözlüğü" in raw_para:
                    self._last_table_is_dict = True
            elif raw_para.startswith("**Karşılanan İhtiyaçlar:**"):
                p_cls = ' class="req-strip"'
            elif re.match(r"^\*\*S\d+\s*\(Analist\):", raw_para):
                p_cls = ' class="interview-qa"'
            out.append(f"<p{p_cls}>{para_html}</p>")

        return "\n".join(out)

    def _parse_screen_showcase(
        self, lines: List[str], start: int, title: str
    ) -> Tuple[str, int]:
        """
        Bölüm 3.2.x (Ekran E-01..E-07) alt bölümlerini büyük, net ekran görüntüsü
        solda + Ekran Tanım Kartı ve açıklama sağda olacak biçimde yan-yana
        kurumsal düzenle sarar.
        """
        n = len(lines)
        slug = make_slug(title, self.used_slugs)
        i = start + 1

        card_html = ""
        img_uri = ""
        img_alt = ""
        caption_html = ""
        desc_parts: List[str] = []
        req_html = ""

        while i < n:
            s = lines[i].strip()
            if not s:
                i += 1
                continue
            if re.match(r"^-{3,}$", s) or re.match(r"^#{1,3}\s+", s):
                break
            if s.startswith("* **Ekran Tanım Kartı:**"):
                card_html = format_inline(s[2:].strip())
                i += 1
                continue
            img_m = re.match(r"^!\[([^\]]*)\]\(([^)]+)\)\s*$", s)
            if img_m:
                img_alt = img_m.group(1).strip()
                img_uri, _ = self.resolve_image(img_m.group(2).strip())
                i += 1
                continue
            if re.match(r"^\*\*Şekil\s+\d+\.\d+[:.]\*\*", s):
                caption_html = format_inline(s)
                i += 1
                continue
            if s.startswith("**Karşılanan İhtiyaçlar:**"):
                req_html = format_inline(s)
                i += 1
                continue
            desc_parts.append(f"<p>{format_inline(s)}</p>")
            i += 1

        html_block = (
            f'<div class="screen-showcase">'
            f'<h3 id="{slug}" class="screen-showcase-title">{format_inline(title)}</h3>'
            f'<div class="screen-showcase-grid">'
            f'  <figure class="screen-showcase-fig">'
            f'    <img src="{img_uri}" alt="{html.escape(img_alt)}">'
            f'    <figcaption>{caption_html}</figcaption>'
            f'  </figure>'
            f'  <div class="screen-showcase-meta">'
            f'    <div class="screen-card-box">{card_html}</div>'
            f'    <div class="screen-desc">{"".join(desc_parts)}</div>'
            f'    <div class="screen-req">{req_html}</div>'
            f'  </div>'
            f'</div>'
            f'</div>'
        )
        return html_block, i

    def _parse_list(self, lines: List[str], start: int) -> Tuple[str, int]:
        """Tek veya 2 düzeyli sıralı/sırasız listeleri HTML'e dönüştürür."""
        n = len(lines)
        first_m = re.match(r"^(\s*)([-*]|\d+\.)\s+(.*)$", lines[start])
        assert first_m is not None
        base_indent = len(first_m.group(1))
        is_ordered = first_m.group(2)[0].isdigit()
        tag = "ol" if is_ordered else "ul"

        items: List[str] = []
        i = start
        while i < n:
            line = lines[i]
            if not line.strip():
                if i + 1 < n and re.match(r"^\s*([-*]|\d+\.)\s+", lines[i + 1]):
                    next_indent = len(re.match(r"^(\s*)", lines[i + 1]).group(1))
                    if next_indent >= base_indent:
                        i += 1
                        continue
                break

            m = re.match(r"^(\s*)([-*]|\d+\.)\s+(.*)$", line)
            if not m:
                break
            indent = len(m.group(1))
            marker_ordered = m.group(2)[0].isdigit()

            if indent < base_indent:
                break
            if indent > base_indent:
                sub_html, i = self._parse_list(lines, i)
                if items:
                    items[-1] = items[-1][:-5] + sub_html + "</li>"
                continue
            if marker_ordered != is_ordered:
                break

            item_text = format_inline(m.group(3).strip())
            items.append(f"<li>{item_text}</li>")
            i += 1

        return f"<{tag}>" + "".join(items) + f"</{tag}>", i


# ---------------------------------------------------------------------------
# Saf Python PDF Sayfa & Hedef Çözücü (Harici Kütüphanesiz %100 Doğru)
# ---------------------------------------------------------------------------

def inspect_pdf_pages_and_dests(pdf_bytes: bytes) -> Tuple[int, Dict[str, int]]:
    """
    Chromium'un ürettiği PDF içindeki /Pages ağacını ve /Dests sözlüğünü
    okuyarak toplam sayfa sayısını ve her HTML #id için kesin 1-tabanlı
    PDF sayfa numarasını döndürür.
    """
    objs: Dict[int, bytes] = {}
    for m in re.finditer(rb"(\d+)\s+0\s+obj\b(.*?)\bendobj", pdf_bytes, flags=re.S):
        objs[int(m.group(1))] = m.group(2)

    catalog_body = b""
    for body in objs.values():
        if re.search(rb"/Type\s*/Catalog\b", body):
            catalog_body = body
            break

    pages_root_m = re.search(rb"/Pages\s+(\d+)\s+0\s+R", catalog_body)
    if not pages_root_m:
        raise RuntimeError("PDF /Pages kökü bulunamadı.")
    pages_root_id = int(pages_root_m.group(1))

    ordered_pages: List[int] = []

    def _walk_pages(oid: int) -> None:
        body = objs.get(oid, b"")
        if re.search(rb"/Type\s*/Pages\b", body):
            km = re.search(rb"/Kids\s*\[([^\]]+)\]", body)
            if km:
                for child_id in re.findall(rb"(\d+)\s+0\s+R", km.group(1)):
                    _walk_pages(int(child_id))
        elif re.search(rb"/Type\s*/Page\b", body):
            ordered_pages.append(oid)

    _walk_pages(pages_root_id)
    page_obj_to_num = {oid: idx + 1 for idx, oid in enumerate(ordered_pages)}

    slug_to_page: Dict[str, int] = {}
    dests_m = re.search(rb"/Dests\s+(\d+)\s+0\s+R", catalog_body)
    if dests_m:
        dests_body = objs.get(int(dests_m.group(1)), b"")
        for dm in re.finditer(rb"/([A-Za-z0-9_.-]+)\s*\[\s*(\d+)\s+0\s+R", dests_body):
            slug = dm.group(1).decode("ascii", errors="ignore")
            page_oid = int(dm.group(2))
            if page_oid in page_obj_to_num:
                slug_to_page[slug] = page_obj_to_num[page_oid]

    return len(ordered_pages), slug_to_page


# ---------------------------------------------------------------------------
# HTML Şablonu (Kapak, İçindekiler ve Kurumsal Baskı CSS'i)
# ---------------------------------------------------------------------------

def render_cover_html(meta: Dict[str, str]) -> str:
    sistem_adi = meta.get("Sistem Adı", "EgeMasraf — Kurumsal Masraf, Harcama ve Avans Onay Sistemi")
    kurum = meta.get("Kurgusal Kurum", "Ege Lojistik ve Mühendislik A.Ş.")
    ders = meta.get("Ders", "Bilişim Sistemleri ve Teknolojileri Bölümü – Sistem Analizi ve Tasarımı")
    ogretim = meta.get("Öğretim Elemanı", "Tuncay Sevindik")
    hazirlayan = meta.get("Hazırlayan", "[Ad Soyad]")
    ogrenci_no = meta.get("Öğrenci No", "[Öğrenci No]")
    tarih = meta.get("Teslim Tarihi", "25.12.2026")
    kitap = meta.get(
        "Kaynak Kitap",
        "Oya H. Yüregir, *Bilişimde Sistem Analizi ve Tasarımı* (Nobel Kitabevi, 2001)",
    )
    teknoloji = meta.get(
        "Veritabanı / Arayüz",
        "SQLite 3 (`PRAGMA foreign_keys = ON`) / Google Stitch (Masaüstü Kurumsal Web)",
    )

    return f"""
<section class="cover-page">
  <div class="cover-top-band">
    <div class="cover-monogram">EM</div>
    <div class="cover-dept">
      <div class="cover-univ">BİLİŞİM SİSTEMLERİ VE TEKNOLOJİLERİ BÖLÜMÜ</div>
      <div class="cover-course">Sistem Analizi ve Tasarımı — Dönem Sonu Ödevi</div>
    </div>
  </div>

  <div class="cover-hero">
    <div class="cover-pill">SİSTEM TASARIM DOSYASI • ÇİZELGE 7.1</div>
    <h1 class="cover-title">EgeMasraf</h1>
    <div class="cover-subtitle">Kurumsal Masraf, Harcama ve Avans Onay Sistemi</div>
    <div class="cover-org">{html.escape(kurum)}</div>
    <div class="cover-rule"></div>
    <p class="cover-lead">
      Planlama, Analiz, Tasarım, 3NF SQLite Veritabanı, Google Stitch Prototipi,
      Test Doğrulaması ve Uygulamaya Geçiş Dokümantasyonu
    </p>
  </div>

  <div class="cover-card">
    <div class="cover-card-title">Proje Künyesi</div>
    <table class="cover-meta-table">
      <tbody>
        <tr><th>Sistem Adı</th><td>{format_inline(sistem_adi)}</td></tr>
        <tr><th>Kurgusal Kurum</th><td>{format_inline(kurum)}</td></tr>
        <tr><th>Ders</th><td>{format_inline(ders)}</td></tr>
        <tr><th>Öğretim Elemanı</th><td><strong>{format_inline(ogretim)}</strong></td></tr>
        <tr><th>Hazırlayan</th><td><strong>{format_inline(hazirlayan)}</strong></td></tr>
        <tr><th>Öğrenci No</th><td><strong>{format_inline(ogrenci_no)}</strong></td></tr>
        <tr><th>Teslim Tarihi</th><td><strong>{format_inline(tarih)}</strong></td></tr>
        <tr><th>Kaynak Kitap</th><td>{format_inline(kitap)}</td></tr>
        <tr><th>Veritabanı / Arayüz</th><td>{format_inline(teknoloji)}</td></tr>
      </tbody>
    </table>
  </div>

  <div class="cover-footer">
    <span>Ege Lojistik ve Mühendislik A.Ş. • İzmir Merkez • Manisa OSB • Denizli</span>
    <span>A4 Kurumsal Tasarım Dosyası • {html.escape(tarih)}</span>
  </div>
</section>
"""


def render_toc_html(headings: List[HeadingItem], page_map: Dict[str, int]) -> str:
    rows: List[str] = []
    for h in headings:
        if h.slug == "icindekiler":
            continue
        pnum = page_map.get(h.slug)
        pstr = str(pnum) if pnum is not None else "—"
        cls = f"toc-row toc-l{h.level}"
        if h.is_appendix and h.level == 1:
            cls += " toc-appendix-root"
        rows.append(
            f'<a class="{cls}" href="#{h.slug}">'
            f'<span class="toc-label">{html.escape(h.text)}</span>'
            f'<span class="toc-dots"></span>'
            f'<span class="toc-num">{pstr}</span>'
            f"</a>"
        )
    return (
        '<section class="toc-block">'
        '<h1 id="icindekiler" class="chapter-title toc-heading">İçindekiler</h1>'
        '<div class="toc-list">'
        + "\n".join(rows)
        + "</div>"
        "</section>"
    )


CSS_STYLES = """
@page {
  size: A4 portrait;
  margin: 16mm 16mm 16mm 16mm;
  @top-left {
    content: "EgeMasraf — Sistem Tasarım Dosyası";
    font-family: 'Liberation Sans', 'DejaVu Sans', sans-serif;
    font-size: 7.8pt;
    color: #5B6B80;
    border-bottom: 0.5pt solid #CBD5E1;
    padding-bottom: 2.5pt;
    margin-bottom: 3pt;
  }
  @top-right {
    content: "Ege Lojistik ve Mühendislik A.Ş.";
    font-family: 'Liberation Sans', 'DejaVu Sans', sans-serif;
    font-size: 7.8pt;
    color: #5B6B80;
    border-bottom: 0.5pt solid #CBD5E1;
    padding-bottom: 2.5pt;
    margin-bottom: 3pt;
  }
  @bottom-left {
    content: "Bilişim Sistemleri ve Teknolojileri — Sistem Analizi ve Tasarımı";
    font-family: 'Liberation Sans', 'DejaVu Sans', sans-serif;
    font-size: 7.8pt;
    color: #64748B;
    border-top: 0.5pt solid #E2E8F0;
    padding-top: 2.5pt;
  }
  @bottom-right {
    content: "Sayfa " counter(page) " / " counter(pages);
    font-family: 'Liberation Sans', 'DejaVu Sans', sans-serif;
    font-size: 7.8pt;
    font-weight: 700;
    color: #0F2D52;
    border-top: 0.5pt solid #E2E8F0;
    padding-top: 2.5pt;
  }
}

@page :first {
  margin: 0;
  @top-left { content: none; }
  @top-right { content: none; }
  @bottom-left { content: none; }
  @bottom-right { content: none; }
}

* {
  box-sizing: border-box;
}

html, body {
  margin: 0;
  padding: 0;
  font-family: 'Liberation Sans', 'DejaVu Sans', sans-serif;
  font-size: 11pt;
  line-height: 1.15;
  color: #1A2433;
  background: #FFFFFF;
}

/* ==================== KAPAK SAYFASI ==================== */
.cover-page {
  width: 210mm;
  height: 296.8mm;
  overflow: hidden;
  page-break-after: always;
  break-after: page;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  background: #FFFFFF;
}

.cover-top-band {
  background: linear-gradient(135deg, #0B223F 0%, #0F2D52 60%, #1D63B8 100%);
  color: #FFFFFF;
  padding: 18mm 18mm 14mm 18mm;
  display: flex;
  align-items: center;
  gap: 14px;
  border-bottom: 4pt solid #0F766E;
}

.cover-monogram {
  width: 52px;
  height: 52px;
  border-radius: 10px;
  background: rgba(255, 255, 255, 0.14);
  border: 1.5pt solid rgba(255, 255, 255, 0.45);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 18pt;
  font-weight: 700;
  letter-spacing: 1px;
  color: #FFFFFF;
  flex-shrink: 0;
}

.cover-univ {
  font-size: 10pt;
  font-weight: 700;
  letter-spacing: 0.9px;
  color: #E2E8F0;
}

.cover-course {
  font-size: 11.5pt;
  font-weight: 400;
  color: #FFFFFF;
  margin-top: 3px;
}

.cover-hero {
  padding: 12mm 18mm 6mm 18mm;
}

.cover-pill {
  display: inline-block;
  background: #EFF6FF;
  color: #1D63B8;
  border: 0.75pt solid #BFDBFE;
  border-radius: 999px;
  padding: 4px 12px;
  font-size: 8.5pt;
  font-weight: 700;
  letter-spacing: 0.8px;
  margin-bottom: 12px;
}

.cover-title {
  margin: 0;
  padding: 0;
  border: none;
  font-size: 32pt;
  line-height: 1.08;
  font-weight: 700;
  color: #0F2D52;
  letter-spacing: -0.5px;
}

.cover-subtitle {
  font-size: 15.5pt;
  font-weight: 700;
  color: #1D63B8;
  margin-top: 6px;
  line-height: 1.2;
}

.cover-org {
  font-size: 12pt;
  font-weight: 700;
  color: #334155;
  margin-top: 8px;
}

.cover-rule {
  width: 68mm;
  height: 3pt;
  background: linear-gradient(90deg, #0F2D52, #0F766E);
  margin: 14px 0 12px 0;
  border-radius: 2px;
}

.cover-lead {
  margin: 0;
  font-size: 10.5pt;
  line-height: 1.35;
  color: #475569;
  max-width: 160mm;
}

.cover-card {
  margin: 4mm 18mm 10mm 18mm;
  background: #F8FAFC;
  border: 1pt solid #CBD5E1;
  border-left: 4pt solid #0F2D52;
  border-radius: 6px;
  padding: 14px 16px;
}

.cover-card-title {
  font-size: 9.5pt;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 0.8px;
  color: #0F2D52;
  margin-bottom: 8px;
}

.cover-meta-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 9.8pt;
  line-height: 1.25;
}

.cover-meta-table th,
.cover-meta-table td {
  padding: 5.5px 8px;
  border-bottom: 0.5pt solid #DDE3EC;
  text-align: left;
  vertical-align: top;
}

.cover-meta-table tr:last-child th,
.cover-meta-table tr:last-child td {
  border-bottom: none;
}

.cover-meta-table th {
  width: 32%;
  color: #475569;
  font-weight: 700;
}

.cover-meta-table td {
  color: #0F172A;
}

.cover-footer {
  background: #0F2D52;
  color: #CBD5E1;
  padding: 10px 18mm;
  font-size: 8.5pt;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

/* ==================== İÇİNDEKİLER (2 SÜTUNLU KOMPAKT) ==================== */
.toc-block {
  margin-bottom: 6px;
}

.toc-heading {
  margin-top: 0 !important;
  margin-bottom: 5px !important;
}

.toc-list {
  column-count: 2;
  column-gap: 14px;
  column-rule: 0.4pt solid #E2E8F0;
}

.toc-row {
  display: flex;
  align-items: baseline;
  text-decoration: none;
  color: #1A2433;
  font-size: 7.7pt;
  line-height: 1.16;
  margin-bottom: 1.5px;
  break-inside: avoid;
}

.toc-l1 {
  font-weight: 700;
  color: #0F2D52;
  margin-top: 2.5px;
  font-size: 8.2pt;
}

.toc-l2 {
  padding-left: 8px;
  font-weight: 400;
  color: #334155;
  font-size: 7.5pt;
}

.toc-appendix-root {
  margin-top: 3px;
  padding-top: 2px;
  border-top: 0.4pt solid #CBD5E1;
  color: #0F766E;
}

.toc-label {
  flex-shrink: 1;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  max-width: 88%;
}

.toc-dots {
  flex: 1;
  border-bottom: 0.7pt dotted #94A3B8;
  margin: 0 3px;
  min-width: 6px;
}

.toc-num {
  font-weight: 700;
  color: #0F2D52;
  flex-shrink: 0;
  font-variant-numeric: tabular-nums;
}

/* ==================== BAŞLIKLAR & BÖLÜMLER ==================== */
h1.chapter-title {
  font-size: 13pt;
  line-height: 1.15;
  font-weight: 700;
  color: #0F2D52;
  border-bottom: 1.4pt solid #0F2D52;
  padding-bottom: 2px;
  margin: 6px 0 3.5px 0;
  page-break-after: avoid;
  break-after: avoid;
}

h1.appendix-banner {
  page-break-before: always;
  break-before: page;
  font-size: 14pt;
  font-weight: 700;
  color: #FFFFFF;
  background: linear-gradient(90deg, #0F2D52, #1D63B8);
  padding: 5.5px 12px;
  border-radius: 4px;
  margin: 0 0 6px 0;
  letter-spacing: 0.6px;
  text-transform: uppercase;
  page-break-after: avoid;
  break-after: avoid;
}

h2 {
  font-size: 11.3pt;
  line-height: 1.15;
  font-weight: 700;
  color: #0F2D52;
  margin: 5px 0 2.5px 0;
  padding-left: 5px;
  border-left: 2.5pt solid #1D63B8;
  page-break-after: avoid;
  break-after: avoid;
}

h2.appendix-sub {
  margin-top: 7px;
  border-left-color: #0F766E;
}

h3 {
  font-size: 10.6pt;
  line-height: 1.15;
  font-weight: 700;
  color: #1E3A5F;
  margin: 4px 0 1.5px 0;
  page-break-after: avoid;
  break-after: avoid;
}

h4 {
  font-size: 9.6pt;
  line-height: 1.15;
  font-weight: 700;
  color: #334155;
  margin: 3.5px 0 1.5px 0;
  page-break-after: avoid;
  break-after: avoid;
}

p {
  margin: 0 0 2.5px 0;
  text-align: justify;
  hyphens: none;
  orphans: 3;
  widows: 3;
}

ul, ol {
  margin: 1px 0 3px 0;
  padding-left: 15px;
}

li {
  margin-bottom: 0.8px;
  text-align: justify;
}

li > ul, li > ol {
  margin-top: 0.8px;
  margin-bottom: 0.8px;
}

a {
  color: #1D63B8;
  text-decoration: none;
}

code {
  font-family: 'DejaVu Sans Mono', 'Liberation Mono', monospace;
  font-size: 8.0pt;
  background: #F1F5F9;
  color: #0F2D52;
  padding: 0 2px;
  border-radius: 2px;
  overflow-wrap: anywhere;
}

hr.section-divider {
  border: none;
  border-top: 0.4pt solid #E2E8F0;
  margin: 2px 0;
}

/* ==================== TABLOLAR ==================== */
p.table-caption {
  font-size: 8.5pt;
  font-weight: 700;
  color: #0F2D52;
  margin: 3.5px 0 1px 0;
  text-align: left;
  page-break-after: avoid;
  break-after: avoid;
}

table.data-table {
  width: 100%;
  border-collapse: collapse;
  margin: 1px 0 3.5px 0;
  font-size: 7.2pt;
  line-height: 1.09;
  table-layout: auto;
}

table.compact-table {
  font-size: 6.8pt;
  line-height: 1.07;
}

table.wide-table {
  font-size: 6.5pt;
  line-height: 1.06;
}

table.dict-table {
  font-size: 6.3pt;
  line-height: 1.05;
  table-layout: fixed;
}

table.dict-table th:nth-child(1) { width: 13%; }
table.dict-table th:nth-child(2) { width: 7%; }
table.dict-table th:nth-child(3) { width: 34%; }
table.dict-table th:nth-child(4) { width: 7%; }
table.dict-table th:nth-child(5) { width: 7%; }
table.dict-table th:nth-child(6) { width: 8%; }
table.dict-table th:nth-child(7) { width: 24%; }

table.dict-table th,
table.dict-table td {
  padding: 1.2px 2.5px;
}

table.data-table thead {
  display: table-header-group;
}

table.data-table tr {
  page-break-inside: avoid;
  break-inside: avoid;
}

table.data-table th {
  background: #0F2D52;
  color: #FFFFFF;
  font-weight: 700;
  padding: 2px 3px;
  border: 0.45pt solid #0F2D52;
  vertical-align: middle;
}

table.data-table td {
  padding: 1.5px 3px;
  border: 0.45pt solid #CBD5E1;
  vertical-align: top;
  overflow-wrap: break-word;
}

table.data-table tbody tr:nth-child(even) {
  background: #F8FAFC;
}

table.data-table tbody tr.total-row td {
  background: #E2E8F0;
  font-weight: 700;
  color: #0F2D52;
  border-top: 0.9pt solid #0F2D52;
}

table.data-table code {
  font-size: 6.4pt;
  padding: 0 1px;
}

table.data-table th code {
  background: transparent;
  color: #FFFFFF;
  font-size: 6.3pt;
  padding: 0;
}

/* ==================== ŞEKİLLER & DİYAGRAMLAR ==================== */
figure.figure-box {
  margin: 2px 0 2.5px 0;
  padding: 2.5px 4px 2px 4px;
  background: #FFFFFF;
  border: 0.5pt solid #CBD5E1;
  border-radius: 3.5px;
  text-align: center;
  page-break-inside: avoid;
  break-inside: avoid;
}

figure.diagram-figure img {
  max-width: 100%;
  max-height: 41mm;
  width: auto;
  height: auto;
  display: block;
  margin: 0 auto;
}

figure.medium-diagram img {
  max-height: 49mm;
}

figure.tall-diagram img {
  max-height: 54mm;
}

figure.figure-box figcaption {
  margin-top: 1.5px;
  font-size: 7.8pt;
  line-height: 1.10;
  color: #334155;
  text-align: center;
}

p.req-strip {
  font-size: 7.9pt;
  line-height: 1.10;
  background: #F0F9FF;
  border-left: 2pt solid #1D63B8;
  padding: 1.2px 6px;
  margin: 1px 0 2.5px 0;
  color: #0F2D52;
  text-align: left;
  page-break-inside: avoid;
  break-inside: avoid;
}

/* ==================== BÖLÜM 3.2 YAN-YANA EKRAN TANITIM KARTI ==================== */
.screen-showcase {
  margin: 2.5px 0 3.5px 0;
  padding: 3.5px 4.5px;
  border: 0.5pt solid #CBD5E1;
  border-radius: 4px;
  background: #FFFFFF;
  page-break-inside: avoid;
  break-inside: avoid;
}

h3.screen-showcase-title {
  margin: 0 0 2.5px 0;
  padding-bottom: 1.5px;
  border-bottom: 0.5pt solid #E2E8F0;
  font-size: 9.4pt;
  color: #0F2D52;
}

.screen-showcase-grid {
  display: flex;
  gap: 6px;
  align-items: flex-start;
}

figure.screen-showcase-fig {
  flex: 0 0 49%;
  margin: 0;
  padding: 2px;
  background: #F8FAFC;
  border: 0.5pt solid #DDE3EC;
  border-radius: 2.5px;
  text-align: center;
}

figure.screen-showcase-fig img {
  width: 100%;
  height: auto;
  display: block;
  border: 0.4pt solid #CBD5E1;
  border-radius: 2px;
}

figure.screen-showcase-fig figcaption {
  margin-top: 1.5px;
  font-size: 7.0pt;
  line-height: 1.10;
  color: #334155;
  text-align: center;
}

.screen-showcase-meta {
  flex: 1;
  min-width: 0;
  display: flex;
  flex-direction: column;
  gap: 2.5px;
}

.screen-card-box {
  background: #F8FAFC;
  border: 0.45pt solid #CBD5E1;
  border-left: 2pt solid #0F2D52;
  border-radius: 2px;
  padding: 2px 4.5px;
  font-size: 6.8pt;
  line-height: 1.09;
  color: #1E293B;
}

.screen-card-box code {
  font-size: 6.3pt;
  padding: 0 1px;
}

.screen-desc p {
  font-size: 7.8pt;
  line-height: 1.12;
  margin: 0;
  text-align: justify;
  color: #1A2433;
}

.screen-desc code {
  font-size: 7.0pt;
}

.screen-req {
  font-size: 7.2pt;
  background: #F0F9FF;
  border-left: 2pt solid #1D63B8;
  padding: 1.2px 5px;
  color: #0F2D52;
}

.screen-req code {
  font-size: 6.8pt;
}

/* ==================== ALINTI & KOD BLOKLARI ==================== */
blockquote.callout-box {
  margin: 2px 0 3.5px 0;
  padding: 3px 7px;
  background: #F8FAFC;
  border-left: 2.5pt solid #1D63B8;
  border-radius: 0 3px 3px 0;
  font-size: 8.5pt;
  line-height: 1.12;
  color: #1E293B;
  page-break-inside: avoid;
  break-inside: avoid;
}

blockquote.sim-banner {
  background: #FFFBEB;
  border-left-color: #D97706;
  color: #78350F;
}

pre.code-block {
  background: #F8FAFC;
  border: 0.5pt solid #CBD5E1;
  border-left: 2.4pt solid #0F2D52;
  border-radius: 3px;
  padding: 3px 5.5px;
  margin: 1.5px 0 3px 0;
  font-family: 'DejaVu Sans Mono', 'Liberation Mono', monospace;
  font-size: 6.4pt;
  line-height: 1.06;
  white-space: pre-wrap;
  word-break: break-word;
  color: #0F172A;
}

pre.code-block code {
  background: transparent;
  padding: 0;
  font-size: inherit;
  color: inherit;
}

pre.code-compact {
  font-size: 6.1pt;
  line-height: 1.05;
}

p.interview-qa {
  font-size: 9.5pt;
  line-height: 1.14;
  margin-bottom: 3px;
}
"""


def build_full_html(
    cover_meta: Dict[str, str],
    body_blocks: List[Tuple[str, str]],
    headings: List[HeadingItem],
    page_map: Dict[str, int],
) -> str:
    cover_html = render_cover_html(cover_meta)
    toc_html = render_toc_html(headings, page_map)

    sections_html: List[str] = []
    for fname, sec_html in body_blocks:
        sections_html.append(f'<section class="section-wrapper">{sec_html}</section>')

    return f"""<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="utf-8">
  <title>EgeMasraf — Sistem Tasarım Dosyası</title>
  <style>{CSS_STYLES}</style>
</head>
<body>
{cover_html}
{toc_html}
{''.join(sections_html)}
</body>
</html>
"""


def render_pdf_bytes(html_content: str, output_path: Optional[Path] = None) -> bytes:
    with tempfile.NamedTemporaryFile("w", suffix=".html", encoding="utf-8", delete=False) as tf:
        tf.write(html_content)
        tmp_html = Path(tf.name)

    try:
        with sync_playwright() as p:
            browser = p.chromium.launch()
            page = browser.new_page()
            page.goto(tmp_html.as_uri(), wait_until="networkidle")
            broken = page.evaluate("""() => {
                return Array.from(document.images)
                    .filter(img => !img.complete || img.naturalWidth === 0)
                    .map(img => img.src);
            }""")
            if broken:
                browser.close()
                raise RuntimeError(f"Yüklenemeyen görseller tespit edildi: {broken}")

            pdf_kwargs = dict(
                format="A4",
                print_background=True,
                prefer_css_page_size=True,
                display_header_footer=False,
            )
            if output_path is not None:
                pdf_bytes = page.pdf(path=str(output_path), **pdf_kwargs)
            else:
                pdf_bytes = page.pdf(**pdf_kwargs)
            browser.close()
            return pdf_bytes
    finally:
        if tmp_html.exists():
            tmp_html.unlink()


def build_pdf() -> None:
    used_slugs: Dict[str, int] = {}
    compiler = MarkdownCompiler(base_dir=SCRIPT_DIR, used_slugs=used_slugs)

    cover_meta: Dict[str, str] = {}
    body_blocks: List[Tuple[str, str]] = []

    for fname in SECTION_FILES:
        path = SECTIONS_DIR / fname
        if not path.exists():
            raise FileNotFoundError(f"Bölüm dosyası eksik: {path}")
        raw_md = path.read_text(encoding="utf-8")
        raw_md = resolve_includes(raw_md, REPO_ROOT)

        if fname == "00-kapak-ozet.md":
            cover_meta, raw_md = parse_cover_metadata(raw_md)

        compiled_html = compiler.compile(raw_md)
        body_blocks.append((fname, compiled_html))

    # 1. Geçiş: Gerçek sayfa numaralarını hesapla
    pass1_html = build_full_html(cover_meta, body_blocks, compiler.headings, {})
    pass1_pdf = render_pdf_bytes(pass1_html, output_path=None)
    total_p1, page_map = inspect_pdf_pages_and_dests(pass1_pdf)

    # 2. Geçiş: Gerçek sayfa numaralarını İçindekiler'e yerleştir ve nihai PDF'i yaz
    pass2_html = build_full_html(cover_meta, body_blocks, compiler.headings, page_map)
    pass2_pdf = render_pdf_bytes(pass2_html, output_path=OUTPUT_PDF)
    total_pages, final_map = inspect_pdf_pages_and_dests(pass2_pdf)

    # Sayfa kayması olduysa 3. geçiş
    if final_map != page_map or total_pages != total_p1:
        pass3_html = build_full_html(cover_meta, body_blocks, compiler.headings, final_map)
        pass3_pdf = render_pdf_bytes(pass3_html, output_path=OUTPUT_PDF)
        total_pages, final_map = inspect_pdf_pages_and_dests(pass3_pdf)

    ekler_page = None
    for h in compiler.headings:
        h.page_num = final_map.get(h.slug)
        if h.is_appendix and h.level == 1:
            ekler_page = h.page_num

    body_excl_appendices = (ekler_page - 1) if ekler_page else total_pages
    body_excl_cover_app = (ekler_page - 2) if ekler_page else total_pages - 1

    print("=" * 68)
    print(f"PDF başarıyla üretildi : {OUTPUT_PDF}")
    print(f"Dosya boyutu           : {OUTPUT_PDF.stat().st_size / 1024:.1f} KB")
    print(f"Gömülen görsel sayısı  : {len(compiler.embedded_images)} (0 kırık görsel)")
    print(f"Toplam sayfa sayısı    : {total_pages}")
    print(f"Ekler başlangıç sayfası: {ekler_page}")
    print(f"Ekler hariç toplam     : {body_excl_appendices} sayfa (Kapak dahil)")
    print(f"Ekler hariç içerik     : {body_excl_cover_app} sayfa (Kapak hariç)")
    print("-" * 68)
    print("İçindekiler Sayfa Haritası:")
    for h in compiler.headings:
        indent = "  " if h.level == 2 else ""
        print(f"  {indent}s.{str(h.page_num or '?'):>2} | {h.text}")
    print("=" * 68)


if __name__ == "__main__":
    build_pdf()
