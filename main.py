import os
import subprocess
import sys

def separate_audio(
    input_audio_path,
    output_dir="output",
    model="htdemucs"
):
    """
    Separates vocals and instruments using Demucs
    """
    
    if not os.path.exists(input_audio_path):
        print(f"Error: Input file '{input_audio_path}' not found!")
        sys.exit(1)

    os.makedirs(output_dir, exist_ok=True)

    command = [
        sys.executable, "-m", "demucs",
        "-n", model,
        input_audio_path,
        "-o", output_dir
    ]

    try:
        subprocess.run(command, check=True)
        print("Separation completed!")
        print(f"Results saved in: {output_dir}")
    except subprocess.CalledProcessError as e:
        print(f"Error during separation: {e}")
        sys.exit(1)
    except FileNotFoundError:
        print("Error: demucs module not found. Please install it with: pip install demucs")
        sys.exit(1)

if __name__ == "__main__":
    input_audio = "input/ani1.mp3"
    separate_audio(input_audio)
