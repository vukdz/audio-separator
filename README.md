# Audio Separator

Simple Python tool for separating vocals and instrumental tracks from MP3 files using **Demucs**.

## Features

- Separate vocals from music
- Generate individual audio stems:
  - vocals.wav
  - no_vocals.wav
  - bass.wav
  - drums.wav
  - other.wav
- Simple command-line interface
- Automatic setup script
- Windows support

---

## Requirements

- Windows 10 / Windows 11
- Python 3.11 or newer
- Internet connection (only for the first installation)

---

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/vukdz/voice_extract.git
cd voice_extract
```

Or download the project as a ZIP file and extract it.

---

### 2. Run setup

Double-click:

```
setup.bat
```

The setup script will automatically:

- create a virtual environment
- upgrade pip
- install all required Python packages

This only needs to be done once.

---

## Usage

### 1. Copy your MP3 files

Place one or more MP3 files inside:

```
input/
```

Example:

```
input/
├── Song1.mp3
├── Song2.mp3
└── Song3.mp3
```

---

### 2. Run the application

Double-click:

```
run.bat
```

The program will display all available songs:

```
Available songs:

1. Song1.mp3
2. Song2.mp3
3. Song3.mp3

Select song:
```

Enter the number of the desired song.

---

## Output

After processing, Demucs creates the following files:

```
output/
└── htdemucs/
    └── Song1/
        ├── bass.wav
        ├── drums.wav
        ├── other.wav
        ├── vocals.wav
        └── no_vocals.wav
```

---

## Project Structure

```
voice_extract/
│
├── input/
│   └── .gitkeep
│
├── output/
│   └── .gitkeep
│
├── src/
│   ├── __init__.py
│   ├── config.py
│   ├── separator.py
│   └── main.py
│
├── .gitignore
├── README.md
├── requirements.txt
├── setup.bat
└── run.bat
```

---

## Technologies

- Python
- Demucs
- PyTorch

---

## Notes

- The first run may take a little longer because Demucs downloads the required AI model.
- Output files are stored inside the `output` directory.
- Existing output files may be overwritten if the same song is processed again.
