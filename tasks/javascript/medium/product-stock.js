// JavaScript - Medium

const products = [
    { name: "Book", inStock: true },
    { name: "Pen", inStock: false },
    { name: "Phone", inStock: true },
    { name: "Mug", inStock: false }
  ];

const productsInStock = products.filter((product) => product.inStock);
console.log(productsInStock);

// Extra challenge: only the names of the products in stock
const namesInStock = productsInStock.map((product) => product.name);
console.log(namesInStock);
