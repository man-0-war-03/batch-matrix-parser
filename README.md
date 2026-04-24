# Batch Matrix Parser

A Flutter desktop app for **Windows** that extracts matrix data from an uploaded image and exports the results to an Excel workbook (`.xlsx`).

## Features

- Upload an image containing matrix content
- Review the image before extraction
- Export detected matrices to Excel
- Save each detected matrix to its own worksheet
- Read matrix values row by row, from left to right

## Getting Started

### Download for Windows

1. Dowload Matrix Parser.zip from [releases](https://github.com/man-0-war-03/batch-matrix-parser/releases/tag/v3.0.0).
2. Open the folder and launch batch_matrix_processor.exe

### Basic Usage

1. Open the app.
2. Upload one image that contains matrix content.
3. Review the selected image.
4. Export and save the generated Excel file.

## Output Format

- **File type:** `.xlsx`
- **Worksheet organization:** one matrix per sheet
- **Reading order:** row by row, left to right

## Project Structure

```text
lib/
├── main.dart              # App entry point and global theme configuration
├── intro_screen.dart      # Intro / landing screen
├── home.dart              # Image upload screen
├── process_screen.dart    # Image review and extraction trigger screen
├── download_screen.dart   # Export and save flow for the Excel file
└── utils.dart             # Shared page shell and step progress UI