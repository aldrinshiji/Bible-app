import re
import json
from pathlib import Path

# Folder containing the original USFM files
BIBLE_FOLDER = Path("assets/bible")

# Output JSON file
OUTPUT_FILE = BIBLE_FOLDER / "kjv.json"


def clean_verse(text):

    # Remove footnotes and cross-references
    text = re.sub(r"\\f\b.*?\\f\*", "", text)
    text = re.sub(r"\\x\b.*?\\x\*", "", text)

    # Remove word-level Strong's markup
    # Supports both \w and \+w formats
    text = re.sub(
        r"\\\+?w\s+(.*?)\|[^\\]*?\\\+?w\*",
        r"\1",
        text
    )

    # Remove remaining USFM markers, including nested markers
    text = re.sub(r"\\\+?[a-zA-Z0-9]+\*?", "", text)

    # Remove formatting symbols
    text = text.replace("|", "")
    text = text.replace("¶", "")
    text = text.replace("\\*", "")

    # Clean extra spaces
    text = re.sub(r"\s+", " ", text)

    return text.strip()


bible = {}

usfm_files = sorted(BIBLE_FOLDER.glob("*.usfm"))

print(f"Found {len(usfm_files)} USFM files.")

for file_path in usfm_files:

    print("Processing:", file_path.name)

    current_book = None
    current_chapter = None
    current_verse = None

    with open(file_path, "r", encoding="utf-8-sig") as file:

        for line in file:

            line = line.strip()

            if not line:
                continue

            # Identify Bible book
            book_match = re.match(r"\\id\s+(\w+)", line)

            if book_match:
                current_book = book_match.group(1)
                bible[current_book] = {}
                continue

            # Identify chapter
            chapter_match = re.match(r"\\c\s+(\d+)", line)

            if chapter_match:
                current_chapter = chapter_match.group(1)

                bible[current_book][current_chapter] = {}

                current_verse = None
                continue

            # Identify verse
            verse_match = re.match(r"\\v\s+(\d+)\s*(.*)", line)

            if verse_match:

                current_verse = verse_match.group(1)
                verse_text = verse_match.group(2)

                cleaned = clean_verse(verse_text)

                bible[current_book][current_chapter][current_verse] = cleaned

                continue

            # Append continuation lines to the current verse
            if current_verse is not None:

                continuation = clean_verse(line)

                if continuation:
                    existing = bible[current_book][current_chapter][current_verse]

                    bible[current_book][current_chapter][current_verse] = (
                        existing + " " + continuation
                    ).strip()


# Save the complete Bible as JSON
with open(OUTPUT_FILE, "w", encoding="utf-8") as file:

    json.dump(
        bible,
        file,
        ensure_ascii=False,
        indent=2
    )


print("\nConversion completed!")
print("Books converted:", len(bible))
print("Output file:", OUTPUT_FILE)