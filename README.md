# Audio Source Separation with Demucs

This project uses Meta's Demucs model to separate vocals and instruments from audio files.

## Prerequisites

- Python 3.8 or higher
- pip (Python package manager)

## Installation

1. **Clone or copy the project** to your desired location.

2. **Create a virtual environment** (recommended):
   ```bash
   python -m venv .venv
   ```

3. **Activate the virtual environment**:
   - On Linux/macOS:
     ```bash
     source .venv/bin/activate
     ```
   - On Windows:
     ```bash
     .venv\Scripts\activate
     ```

4. **Install dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

## Usage

1. **Place your audio file** in the `input/` directory (e.g., `input/ani1.mp3`)

2. **Run the script**:
   ```bash
   python main.py
   ```

3. **Output**: Separated audio tracks will be saved in `output/htdemucs/` with the following files:
   - `bass.wav`
   - `drums.wav`
   - `other.wav`
   - `vocals.wav`

## File Structure

```
SourceSeparation/
├── main.py              # Main script
├── requirements.txt     # Python dependencies
├── input/              # Place audio files here
│   └── ani1.mp3       # Example input file
└── output/            # Separated tracks are saved here
    └── htdemucs/
        └── ani1/      # Contains separated tracks
```

## Customization

Edit `main.py` to change:
- `input_audio` - path to your audio file
- `model` - use different Demucs models (default: "htdemucs")
- `output_dir` - output directory path

## Supported Audio Formats

- MP3
- WAV
- FLAC
- OGG
- M4A

## Troubleshooting

- **ImportError for torchcodec**: Run `pip install torchcodec`
- **CUDA issues**: If you have GPU but want CPU-only, modify the script or reinstall CPU-only PyTorch
- **Out of memory**: Process shorter audio files or reduce batch size in the code

## System Requirements

- **Disk Space**: ~5GB for dependencies, ~500MB per processed audio file
- **RAM**: 4GB minimum (8GB+ recommended)
- **GPU**: Optional but speeds up processing significantly

## Performance Notes

- Processing time depends on audio length and system specs
- GPU processing is ~10-50x faster than CPU
- ~10-second audio files typically take 10-30 seconds to process on modern hardware
