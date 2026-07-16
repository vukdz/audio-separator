from pathlib import Path

from src.config import INPUT_DIR
from src.separator import separate_audio


def get_song_list() -> list[Path]:
    return sorted(INPUT_DIR.glob("*.mp3"))


def choose_song(songs: list[Path]) -> Path:
    print("\nAvailable songs:\n")

    for index, song in enumerate(songs, start=1):
        print(f"{index}. {song.name}")

    while True:
        try:
            choice = int(input("\nSelect song: "))

            if 1 <= choice <= len(songs):
                return songs[choice - 1]

            print("Invalid number.")

        except ValueError:
            print("Please enter a number.")


def main():
    songs = get_song_list()

    if not songs:
        print("No MP3 files found in input folder.")
        return

    selected_song = choose_song(songs)

    print(f"\nSeparating: {selected_song.name}\n")

    separate_audio(selected_song.name)

    print("\nDone!")


if __name__ == "__main__":
    main()