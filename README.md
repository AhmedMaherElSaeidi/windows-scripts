# Windows Scripts & Utilities

A personal collection of scripts, utilities, and small automation tools for Windows and general-purpose tasks. This repository includes Batch scripts, JavaScript utilities, and Python notebooks for file management, system utilities, image processing, data analysis, and more.

[![Windows](https://img.shields.io/badge/Platform-Windows-blue?logo=windows)](https://www.microsoft.com/windows)
[![Batch](https://img.shields.io/badge/Scripts-Batch-4D4D4D)](https://en.wikipedia.org/wiki/Batch_file)
[![JavaScript](https://img.shields.io/badge/JavaScript-Utilities-yellow?logo=javascript)](https://developer.mozilla.org/en-US/docs/Web/JavaScript)
[![Python](https://img.shields.io/badge/Python-Notebooks-blue?logo=python)](https://www.python.org/)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

## Overview

This repository is a collection of practical tools created to simplify everyday tasks and automate repetitive workflows.

The scripts and notebooks cover different use cases, including:

- Managing and organizing files
- Comparing directory contents
- Managing local development ports
- Generating QR codes
- Displaying console animations
- Resizing images
- Exploring descriptive statistics
- Manipulating file metadata and datasets

Each utility is independent and can be used without running the entire repository.

---

## Table of Contents

- [Repository Contents](#repository-contents)
- [Requirements](#requirements)
- [Getting Started](#getting-started)
- [Utilities](#utilities)
  - [Directory Comparison](#1-directory-comparison)
  - [Organize Files](#2-organize-files)
  - [Local Port Killer](#3-local-port-killer)
  - [Earth Animation](#4-earth-animation)
  - [QR Code Generator](#5-qr-code-generator)
  - [Files Manipulator](#6-files-manipulator)
  - [Descriptive Statistics](#7-descriptive-statistics)
  - [Image Resizer](#8-image-resizer)
- [Usage Notes](#usage-notes)
- [Contributing](#contributing)
- [License](#license)

---

## Repository Contents

```text
windows-scripts/
│
├── Directory Comparison.bat
├── Earth Animation.bat
├── Organize files.bat
├── local port killer.bat
│
├── QRCode generator.js
│
├── Files Manipulator.ipynb
├── descriptive_statistics.ipynb
├── resize image script.ipynb
│
└── README.md
```

---

## Requirements

### Windows Batch Scripts

- Windows 10 or Windows 11
- Command Prompt

No additional installation is required for the standalone Batch scripts.

### JavaScript Utility

- Node.js
- npm

### Python Notebooks

- Python 3
- Jupyter Notebook or JupyterLab
- Required Python packages, depending on the notebook

---

## Getting Started

### Clone the Repository

```bash
git clone https://github.com/AhmedMaherElSaeidi/windows-scripts.git
```

### Navigate to the Repository

```bash
cd windows-scripts
```

### Run a Batch Script

You can run a Batch script by double-clicking the `.bat` file or executing it from Command Prompt:

```cmd
Directory Comparison.bat
```

Some scripts interactively ask you for paths, ports, or other inputs.

### Run a Python Notebook

Install Jupyter if it is not already installed:

```bash
pip install notebook
```

Launch Jupyter:

```bash
jupyter notebook
```

Open the desired `.ipynb` file and execute its cells sequentially.

---

# Utilities

## 1. Directory Comparison

**File:** [Directory Comparison.bat](Directory%20Comparison.bat)

Compare the contents of two directories and copy files that exist in the first directory but are missing from the second into a separate output directory.

### Features

- Recursively scans the source directory.
- Checks whether corresponding files exist in the comparison directory.
- Copies missing files to an output directory.
- Preserves relative directory structure.
- Creates the output directory when necessary.

### Usage

Run:

```cmd
Directory Comparison.bat
```

You will be prompted for three paths:

1. **First directory (recent):** The source directory containing files.
2. **Second directory (old):** The directory used to check which files already exist.
3. **Third directory (output):** The destination for missing files.

### Example

```text
Recent directory:
D:\Files\Recent

Old directory:
D:\Files\Backup

Output directory:
D:\Files\Missing
```

The script copies files from `Recent` that do not have corresponding paths in `Backup` into `Missing`.

> This script compares file existence and relative paths, not file contents or modification history.

---

## 2. Organize Files

**File:** [Organize files.bat](Organize%20files.bat)

Automatically organizes files into subdirectories based on their file extensions.

### Features

- Recursively processes files in a selected directory.
- Creates folders based on file extensions.
- Moves files into their corresponding extension folders.
- Creates an `Organized` directory inside the selected source directory.

### Usage

Run:

```cmd
Organize files.bat
```

Enter the directory path when prompted.

### Example

Before:

```text
Downloads/
├── report.pdf
├── photo.jpg
├── archive.zip
├── script.py
└── document.docx
```

After:

```text
Downloads/
└── Organized/
    ├── pdf/
    │   └── report.pdf
    ├── jpg/
    │   └── photo.jpg
    ├── zip/
    │   └── archive.zip
    ├── py/
    │   └── script.py
    └── docx/
        └── document.docx
```

**Important:** This script moves files from their original locations. Make sure you have a backup before running it on important directories.

Files without extensions are skipped.

---

## 3. Local Port Killer

**File:** [local port killer.bat](local%20port%20killer.bat)

A simple utility for identifying and terminating a process associated with a specified local port.

Useful when a development server cannot start because a port is already occupied.

### Features

- Accepts a port number.
- Searches network connections using `netstat`.
- Retrieves the associated process ID.
- Terminates the identified process.

### Usage

Run:

```cmd
local port killer.bat
```

Enter the port number when prompted.

### Example

```text
Enter the port number you want to free: 3000
```

The script attempts to find the associated process and terminate it.

### Common Development Ports

| Port | Common Usage |
|---|---|
| 3000 | Development servers |
| 4200 | Angular development server |
| 5000 | Flask / development applications |
| 5173 | Vite development server |
| 8000 | Local HTTP servers |
| 8080 | Web servers and development tools |

**Warning:** The script uses forced process termination. Make sure the process identified is safe to stop before terminating it.

---

## 4. Earth Animation

**File:** [Earth Animation.bat](Earth%20Animation.bat)

A terminal-based animated Earth illustration created using Batch commands and ASCII characters.

### Features

- Animated console frames
- ASCII-art Earth
- Frame-by-frame terminal rendering
- No external dependencies

### Usage

Double-click the file:

```cmd
Earth Animation.bat
```

The animation runs directly in the Windows Command Prompt.

---

## 5. QR Code Generator

**File:** [QRCode generator.js](QRCode%20generator.js)

A small JavaScript utility that generates a QR code image from a specified URL.

### Features

- Generates QR codes from URLs.
- Outputs a PNG image.
- Supports custom foreground and background colors.
- Uses the Node.js `qrcode` package.

### Requirements

Install [Node.js](https://nodejs.org/).

### Installation

Install the required dependency:

```bash
npm install qrcode
```

### Usage

Run:

```bash
node "QRCode generator.js"
```

The script generates a QR code image in the current directory.

### Customization

Edit the URL inside the script:

```javascript
const url = 'https://example.com/';
```

You can also change the QR code colors:

```javascript
color: {
    dark: '#000',
    light: '#fff'
}
```

The current script saves the generated image as:

```text
qrcode2.png
```

---

## 6. Files Manipulator

**File:** [Files Manipulator.ipynb](Files%20Manipulator.ipynb)

A Jupyter notebook for working with file listings and datasets, particularly useful for comparing file collections and manipulating file information.

The notebook uses Python to:

- Traverse directories recursively.
- Build file listings.
- Store file paths and names in Pandas DataFrames.
- Extract structured information from filenames.
- Work with file identifiers and titles.
- Explore and compare datasets.

### Requirements

Install the required packages:

```bash
pip install pandas eyed3
```

### Usage

1. Launch Jupyter Notebook.
2. Open `Files Manipulator.ipynb`.
3. Update directory paths to point to your own files.
4. Run the notebook cells sequentially.
5. Review the generated DataFrames and results.

The notebook contains example directory paths that must be replaced with paths available on your computer.

---

## 7. Descriptive Statistics

**File:** [descriptive_statistics.ipynb](descriptive_statistics.ipynb)

A Python notebook implementing fundamental descriptive statistical calculations.

### Implemented Methods

- Variance
- Standard deviation
- Median
- Mode
- Five-number summary
- Range
- Interquartile range
- Mean

### Requirements

```bash
pip install numpy
```

### Usage

1. Open the notebook in Jupyter.
2. Execute the import and function-definition cells.
3. Provide a numerical dataset.
4. Sort the dataset when required by the implemented methods.
5. Run the calculations and review the resulting statistics.

### Example Dataset

```python
import numpy as np

array = np.array([1, 4, 10, 4, 10, 12, 5, 1, 2, 10])
array.sort()
```

The notebook demonstrates calculating descriptive statistics from this dataset.

---

## 8. Image Resizer

**File:** [resize image script.ipynb](resize%20image%20script.ipynb)

A Jupyter notebook for resizing images to match the dimensions of a reference image.

### Features

- Loads a reference image.
- Reads the reference dimensions.
- Detects image files in the working directory.
- Loads individual images.
- Resizes an image to the reference dimensions.
- Saves the resized image.

### Supported Formats

The notebook searches for:

- JPG
- JPEG
- PNG
- BMP
- GIF

### Requirements

Install the required packages:

```bash
pip install numpy pillow matplotlib
```

### Usage

1. Open the notebook in Jupyter.
2. Place your reference image in the working directory.
3. Update the reference image path in the notebook.
4. Specify the input image you want to resize.
5. Run the resize cell.
6. Review the generated output image.

### Example

```python
from PIL import Image

template = Image.open("reference.jpg")
image = Image.open("input.jpg")

resized_image = image.resize(template.size)
resized_image.save("resized_output.jpg")
```

The output image will use the same dimensions as the reference image.

> The notebook includes a batch-processing section that currently inspects image dimensions; the resizing operation in that section is commented out. The individual-image resizing example is implemented.

---

## Usage Notes

- Each utility is independent.
- Review scripts before running them.
- Update paths and configuration values to match your environment.
- Some scripts move, copy, or terminate resources.
- Keep backups of important files before using file-management utilities.
- Python notebooks may contain example paths that need to be changed.
- Not all scripts are designed to run on every operating system.

---

## Contributing

Contributions and suggestions are welcome.

If you want to add a new utility:

1. Fork the repository.
2. Create a branch for your changes.
3. Add your script or notebook.
4. Include clear documentation and usage instructions.
5. Test your changes.
6. Submit a pull request.

---

## License

This project is licensed under the [MIT License](LICENSE).

---

## Author

**Ahmed Maher ElSaeidi**

- GitHub: [@AhmedMaherElSaeidi](https://github.com/AhmedMaherElSaeidi)
- Repository: [windows-scripts](https://github.com/AhmedMaherElSaeidi/windows-scripts)
