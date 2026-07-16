import subprocess
import sys

from src.config import INPUT_DIR, MODEL, OUTPUT_DIR


def separate_audio(file_name: str) -> None:
    input_file = INPUT_DIR / file_name

    if not input_file.exists():
        raise FileNotFoundError(f"File not found: {input_file}")

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

    subprocess.run(
        [
            sys.executable,
            "-m",
            "demucs.separate",
            "-n",
            MODEL,
            "-o",
            str(OUTPUT_DIR),
            str(input_file),
        ],
        check=True,
    )