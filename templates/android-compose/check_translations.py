"""Check required locale string keys before building the starter."""
from pathlib import Path
import xml.etree.ElementTree as ET

root = Path(__file__).resolve().parent / "app/src/main/res"

def keys(folder):
    path = root / folder / "strings.xml"
    result = set()
    for node in ET.parse(path).getroot().findall("string"):
        name = node.attrib["name"]
        if node.get("translatable") == "false":
            continue
        if name in result or not "".join(node.itertext()).strip():
            raise ValueError(f"{path}: duplicate or empty string: {name}")
        result.add(name)
    return result

expected = keys("values")
if not expected:
    raise ValueError("No default translatable strings")
for locale in ("values-ar", "values-en-rGB", "values-pt-rBR"):
    actual = keys(locale)
    if actual != expected:
        raise ValueError(f"{locale}: missing={sorted(expected-actual)}, extra={sorted(actual-expected)}")
print("Required locale string keys match.")
