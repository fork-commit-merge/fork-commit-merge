const fs = require("fs");
const path = require("path");

const data = JSON.parse(
  fs.readFileSync(path.join(__dirname, "data.json"), "utf8")
);

const updatedData = data
  .filter((product) => product.status !== "inactive")
  .map((product) => ({
    ...product,
    price: Math.round(product.price * 1.1 * 100) / 100,
  }));

fs.writeFileSync(
  path.join(__dirname, "updated_data.json"),
  JSON.stringify(updatedData, null, 4) + "\n"
);

console.log("Updated data written to updated_data.json");
