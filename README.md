# Batch Matrix Parser

This Flutter app for **Windows** is designed to extract matrix data from an uploaded image and export the results to an Excel workbook (`.xlsx`), with each detected matrix written to its own worksheet.

## User Flow

1. Start on the intro screen.
2. Upload one image that contains matrix content.
3. Review the selected image before extraction.
4. Export and save the generated Excel file.

## Output

- File format: `.xlsx`
- Worksheet organization: one matrix per sheet
- Matrix reading order: row by row, from left to right

## Project Structure (`lib/`)

- `main.dart`: App entry point and global theme configuration.
- `intro_screen.dart`: Intro/landing screen.
- `home.dart`: Image upload screen.
- `process_screen.dart`: Image review and extraction trigger screen.
- `download_screen.dart`: Export and save flow for the Excel file.
- `utils.dart`: Shared page shell and step progress UI.

## Using the Tool

### Download Built App (**Windows**)

[Download link](link.com)
