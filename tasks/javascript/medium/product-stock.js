
const products = [
    { name: "Book", inStock: true },
    { name: "Pen", inStock: false },
    { name: "Phone", inStock: true },
    { name: "Mug", inStock: false }
  ];

const inStockProducts = products.filter(product => product.inStock);
console.log(inStockProducts);

const inStockNames = inStockProducts.map(product => product.name);
console.log(inStockNames);