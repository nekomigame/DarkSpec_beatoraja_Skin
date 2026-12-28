"""beatoraja の skin.value 用数字画像シート (num.png) を生成するスクリプト。

出力仕様は DarkSpec/common/refs.lua の refs.num_grid と一致させる:
- 出力先: DarkSpec/common/parts/num.png
- サイズ: 240x32 px (10桁横並び / 1セル 24x32 px)
- 形式: RGBA (透過背景 + 白文字)
"""

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

# グリッド仕様（DarkSpec/common/refs.lua の refs.num_grid と合わせる）
CELL_WIDTH: int = 24
CELL_HEIGHT: int = 32
DIGITS: str = "0123456789"
FONT_SIZE: int = 28

PROJECT_ROOT: Path = Path(__file__).resolve().parent.parent
PARTS_DIR: Path = PROJECT_ROOT / "DarkSpec" / "common" / "parts"
OUTPUT_PATH: Path = PARTS_DIR / "num.png"

FONT_CANDIDATES: list[str] = [
    "ipaexg.ttf",
    "ipaexm.ttf",
    "ipag.ttf",
    "ipam.ttf",
    "font.ttf",
    "font.otf",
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


def generate_num_sheet(
    font_path: Path,
    output_path: Path,
    cell_width: int = CELL_WIDTH,
    cell_height: int = CELL_HEIGHT,
    font_size: int = FONT_SIZE,
) -> Path:
    """0〜9 の数字を横一列に描画した透過 PNG 画像を生成する。"""
    image_width = cell_width * len(DIGITS)
    image_height = cell_height

    image = Image.new("RGBA", (image_width, image_height), (0, 0, 0, 0))
    draw = ImageDraw.Draw(image)
    font = ImageFont.truetype(str(font_path), font_size)

    for index, char in enumerate(DIGITS):
        bbox = draw.textbbox((0, 0), char, font=font)
        text_width = bbox[2] - bbox[0]
        text_height = bbox[3] - bbox[1]

        # 各セルの中心に配置（ベースラインのズレを bbox で補正）
        x = index * cell_width + (cell_width - text_width) / 2 - bbox[0]
        y = (cell_height - text_height) / 2 - bbox[1]
        draw.text((x, y), char, font=font, fill=(255, 255, 255, 255))

    output_path.parent.mkdir(parents=True, exist_ok=True)
    image.save(output_path, format="PNG")
    return output_path


def main() -> None:
    """エントリポイント。フォント探索と num.png 生成を実行する。"""
    font_path = find_font_path(PARTS_DIR, FONT_CANDIDATES)
    saved_path = generate_num_sheet(font_path, OUTPUT_PATH)
    print(f"使用フォント: {font_path.name}")
    print(f"num.png を生成しました: {saved_path} ({CELL_WIDTH * len(DIGITS)}x{CELL_HEIGHT} px)")


if __name__ == "__main__":
    main()
