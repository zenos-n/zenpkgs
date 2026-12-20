"""Stream a saved Krita canvas to Sushi without unpacking the document."""
import shutil
import sys
import zipfile

with zipfile.ZipFile(sys.argv[1]) as document:
    # Compressed Krita documents (.krz) can omit the full canvas.
    for name in ("mergedimage.png", "preview.png"):
        try:
            member = document.getinfo(name)
        except KeyError:
            continue
        if not 0 < member.file_size <= 256 * 1024 * 1024:
            continue
        with document.open(member) as image:
            shutil.copyfileobj(image, sys.stdout.buffer)
        break
    else:
        sys.exit("No usable Krita preview")
