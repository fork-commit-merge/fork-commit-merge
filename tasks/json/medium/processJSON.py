import json
from pathlib import Path


directory = Path(__file__).resolve().parent
products = json.loads((directory / "data.json").read_text(encoding="utf-8"))
updated = [
    {**product, "price": product["price"] * 11 / 10}
    for product in products
    if product["status"] != "inactive"
]
(directory / "updated_data.json").write_text(
    json.dumps(updated, indent=4) + "\n", encoding="utf-8"
)
