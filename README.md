# BubbleReader

A Python-based bubble-sheet reader that processes scanned forms, detects marked bubbles, extracts handwritten digits, and exports structured results to CSV.

## Overview

**BubbleReader** automates the extraction of information from bubble-based forms using computer vision and digit recognition.

The project processes form images to identify selected options and extract information such as IDs, numbers, shifts, crews, unit values, and handwritten digits.

## Features

- Image preprocessing using OpenCV
- Grayscale conversion and Gaussian blur
- Automatic thresholding using Otsu's method
- Detection of filled bubbles
- Extraction of selected form fields
- Handwritten digit recognition using TensorFlow
- Data processing with Pandas
- Saving extracted images and results as CSV files

## Tech Stack

| Technology | Purpose |
|---|---|
| Python | Core programming language |
| OpenCV | Image processing |
| TensorFlow | Handwritten digit recognition |
| NumPy | Numerical operations |
| Pandas | Data processing and CSV export |
| Pillow | Image utilities |

## Project Structure

```text
BubbleReader/
│
├── public/                 # Saved images and generated results
│
├── BubbleReader.py         # Main bubble-sheet processing class
├── DigitReader.py          # Handwritten digit recognition
├── Utils.py                # Bubble detection and helper utilities
├── config.py               # Form labels and coordinate configuration
├── geometry.py              # Geometric utilities
├── index.py                # Main entry point
│
├── requirements.txt         # Python dependencies
└── README.md
```

## Requirements

Before running the project, make sure you have:

- Python 3.10 or a compatible version for the installed TensorFlow release
- pip
- Git

> TensorFlow and OpenCV compatibility can vary depending on your Python version and operating system.

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/AhmedMaherElSaeidi/BubbleReader.git
```

### 2. Navigate to the project directory

```bash
cd BubbleReader
```

### 3. Create a virtual environment

**Windows:**

```bash
python -m venv .venv
```

Activate it:

```bash
.venv\Scripts\activate
```

**Linux / macOS:**

```bash
python3 -m venv .venv
```

Activate it:

```bash
source .venv/bin/activate
```

### 4. Install dependencies

```bash
python -m pip install --upgrade pip
```

```bash
pip install -r requirements.txt
```

## Running the Project

Run the main entry point:

```bash
python index.py
```

Depending on how your input images and configuration are set up, the application processes the bubble sheets using the configured coordinates and recognition logic.

## Using BubbleReader as a Python Module

You can use the `BubbleReader` class directly to process a form image.

```python
from BubbleReader import BubbleReader

reader = BubbleReader()

result_path = reader.read_bubblesheet(
    bubble_path="path/to/bubble_sheet.png",
    save_path="./public"
)

print("Generated result:", result_path)
```

### Processing workflow

The processing pipeline follows these steps:

1. Load the input image.
2. Convert the image to grayscale.
3. Apply Gaussian blur.
4. Apply binary thresholding using Otsu's method.
5. Detect marked bubbles based on configured coordinates.
6. Extract handwritten digits.
7. Build a structured dataset.
8. Export the extracted information to a CSV file.

## Configuration

The `config.py` file contains the configuration required to interpret the bubble-sheet layout, including:

- Form labels
- Bubble positions
- ID field coordinates
- Number field coordinates
- Shift selection coordinates
- Crew selection coordinates
- Unit selection coordinates
- Handwritten digit locations

**Important:** The coordinates in the configuration file must match the layout and dimensions of the forms you want to process.

If your form layout changes, update the relevant coordinate definitions before processing the new forms.

## Output

The project generates output files in the `public/` directory.

### Extracted images

Images containing selected regions of the original forms can be saved for reference.

### CSV results

Processed information is exported as CSV files, which can be opened using:

- Microsoft Excel
- Google Sheets
- Pandas
- Other CSV-compatible applications

Example output filename:

```text
results_YYYYMMDD_HHMMSS_RANDOM.csv
```

The exported data contains extracted form information such as:

- ID
- Number
- Shift
- Crew
- Daily units
- Overtime units
- PA units
- DU units

## Dependencies

Dependencies are managed through `requirements.txt`.

Install them with:

```bash
pip install -r requirements.txt
```

## Troubleshooting

### ModuleNotFoundError

Make sure your virtual environment is activated and all dependencies are installed.

```bash
pip install -r requirements.txt
```

### Image cannot be loaded

Verify that the input image path is correct and that the image is in a supported format.

### Incorrect bubble detection

Check the following:

- The input image is aligned correctly.
- The image dimensions match the configured form coordinates.
- The form is sufficiently clear.
- The bubble coordinates in `config.py` are correct.

### Handwritten digit recognition issues

Ensure that the input image quality is sufficient and that the digit regions are correctly configured.

### TensorFlow installation errors

Check your Python version and operating system compatibility with the TensorFlow version specified in `requirements.txt`.

## Contributing

Contributions, suggestions, and bug reports are welcome.

1. Fork the repository.
2. Create a new branch.
3. Make your changes.
4. Test your changes.
5. Submit a pull request.

## Author

**Ahmed Maher ElSaeidi**

GitHub: [AhmedMaherElSaeidi](https://github.com/AhmedMaherElSaeidi)

## License

Please refer to the repository's license information before using or distributing this project.
