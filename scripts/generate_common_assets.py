"""DarkSpec の全画面共通アセット画像（lamp.png / diff_badge.png / panel_grad.png）を生成するスクリプト。"""

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

PROJECT_ROOT: Path = Path(__file__).resolve().parent.parent
PARTS_DIR: Path = PROJECT_ROOT / "DarkSpec" / "common" / "parts"

FONT_CANDIDATES: list[str] = [
    "ipaexg.ttf",
    "ipaexm.ttf",
    "ipag.ttf",
    "ipam.ttf",
    "font.ttf",
    "font.otf",
]

# クリアランプ 11種（theme.lamps の順序と一致）
LAMP_COLORS: list[tuple[int, int, int, int]] = [
    (72, 80, 96, 255),     # NO PLAY
    (239, 68, 68, 255),    # FAILED
    (192, 132, 252, 255),  # ASSIST EASY
    (232, 121, 249, 255),  # LIGHT ASSIST EASY
    (74, 222, 128, 255),   # EASY
    (56, 189, 248, 255),   # CLEAR
    (251, 146, 60, 255),   # HARD
    (250, 204, 21, 255),   # EX HARD
    (167, 139, 250, 255),  # FULL COMBO
    (253, 224, 71, 255),   # PERFECT
    (255, 255, 255, 255),  # MAX
]

# 難易度バッジ 6種（theme.difficulties の順序と一致）
DIFFICULTIES: list[tuple[str, tuple[int, int, int, int]]] = [
    ("OTHER",    (148, 158, 176, 255)),
    ("BEGINNER", (74, 222, 128, 255)),
    ("NORMAL",   (56, 189, 248, 255)),
    ("HYPER",    (251, 191, 36, 255)),
    ("ANOTHER",  (248, 113, 113, 255)),
    ("INSANE",   (192, 132, 252, 255)),
]


def find_font_path(parts_dir: Path, candidates: list[str]) -> Path:
    """parts_dir 内から利用可能なフォントファイルを探して返す。"""
    for filename in candidates:
        candidate = parts_dir / filename
        if candidate.is_file():
            return candidate
    raise FileNotFoundError(
        f"フォントファイルが見つかりませんでした。検索先: {parts_dir}"
    )


def generate_lamp_sheet(output_path: Path) -> Path:
    """クリアランプ用の縦バーシート (176x40 px, 11状態横並び) を生成する。"""
    cell_w, cell_h = 16, 40
    img = Image.new("RGBA", (cell_w * len(LAMP_COLORS), cell_h), (0, 0, 0, 0))
    draw = ImageDraw.Draw(img, "RGBA")

    for idx, color in enumerate(LAMP_COLORS):
        x0 = idx * cell_w + 2
        x1 = (idx + 1) * cell_w - 3
        draw.rounded_rectangle([x0, 2, x1, cell_h - 3], radius=3, fill=color)
        # 内側に薄いハイライトを重ねて視認性を高める
        draw.rounded_rectangle(
            [x0 + 2, 4, x0 + 4, cell_h - 5],
            radius=1,
            fill=(255, 255, 255, 90),
        )

    img.save(output_path, format="PNG")
    return output_path


def generate_diff_badge_sheet(font_path: Path, output_path: Path) -> Path:
    """難易度バッジシート (96x144 px, 6種縦並び) を生成する。"""
    badge_w, badge_h = 96, 24
    img = Image.new("RGBA", (badge_w, badge_h * len(DIFFICULTIES)), (0, 0, 0, 0))
    draw = ImageDraw.Draw(img)
    font = ImageFont.truetype(str(font_path), 14)

    for idx, (label, color) in enumerate(DIFFICULTIES):
        y0 = idx * badge_h + 2
        y1 = (idx + 1) * badge_h - 3
        # ダーク背景 + 色枠線 + 左アクセントバー
        draw.rounded_rectangle(
            [1, y0, badge_w - 2, y1],
            radius=4,
            fill=(18, 22, 30, 235),
            outline=color,
            width=1,
        )
        draw.rectangle([2, y0 + 2, 5, y1 - 2], fill=color)

        bbox = draw.textbbox((0, 0), label, font=font)
        tw = bbox[2] - bbox[0]
        th = bbox[3] - bbox[1]
        tx = 6 + (badge_w - 8 - tw) / 2 - bbox[0]
        ty = y0 + (y1 - y0 - th) / 2 - bbox[1]
        draw.text((tx, ty), label, font=font, fill=color)

    img.save(output_path, format="PNG")
    return output_path


def generate_panel_gradient(output_path: Path) -> Path:
    """ダークテーマ用の上下グラデーション画像 (64x64 px) を生成する。"""
    size = 64
    img = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    pixels = img.load()
    assert pixels is not None

    for y in range(size):
        ratio = y / (size - 1)
        # 上端はやや明るく、下端に向かって落ち着かせる（tint で色調整可能）
        value = int(255 - 85 * ratio)
        alpha = int(235 - 35 * ratio)
        for x in range(size):
            pixels[x, y] = (value, value, value, alpha)

    img.save(output_path, format="PNG")
    return output_path


def main() -> None:
    """エントリポイント。各共通アセットを生成する。"""
    PARTS_DIR.mkdir(parents=True, exist_ok=True)
    font_path = find_font_path(PARTS_DIR, FONT_CANDIDATES)
    print(f"使用フォント: {font_path.name}")

    lamp_path = generate_lamp_sheet(PARTS_DIR / "lamp.png")
    print(f"lamp.png を生成しました: {lamp_path}")

    diff_path = generate_diff_badge_sheet(font_path, PARTS_DIR / "diff_badge.png")
    print(f"diff_badge.png を生成しました: {diff_path}")

    grad_path = generate_panel_gradient(PARTS_DIR / "panel_grad.png")
    print(f"panel_grad.png を生成しました: {grad_path}")


if __name__ == "__main__":
    main()
