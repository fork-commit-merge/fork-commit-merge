// JavaScript - Medium

// Return in-stock products and their names using filter and map.

const products = [
    { name: "Book", inStock: true },
    { name: "Pen", inStock: false },
    { name: "Phone", inStock: true },
    { name: "Mug", inStock: false }
  ];
const inStockProducts = products.filter((product) => product.inStock);
console.log(inStockProducts);
console.log(inStockProducts.map((product) => product.name));
  // Expected output = [ { name: 'Book', inStock: true }, { name: 'Phone', inStock: true } ];
  // Challenge output = ['Book', 'Phone'];
