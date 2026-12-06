// TypeScript - Hard

interface Product {
    id: number;
    title: string;
    price: number;
    rating: number;
}

let products: Product[] = [];
async function fetchData() {
    const response=await fetch ("https://dummyjson.com/products");
    const data =await response.json();
    products= data.products;
    displayProducts(products);
}



function displayProducts(products: Product[]) {
  const table = document.getElementById("productTable") as HTMLTableElement;
  const tbody = table.querySelector("tbody");
  if (!tbody) return;

  tbody.innerHTML = "";

  products.forEach((product) => {
    const row = document.createElement("tr");
    row.innerHTML = `
      <td>${product.id}</td>
      <td>${product.title}</td>
      <td>${product.price}</td>
      <td>${product.rating}</td>
    `;
    tbody.appendChild(row);
  });
}
function applyFilters() {
    const minPrice = parseFloat(
        (document.getElementById("minPrice") as HTMLInputElement).value
    );
    const maxPrice = parseFloat(
        (document.getElementById("maxPrice") as HTMLInputElement).value
    );
    const minRating = parseFloat(
        (document.getElementById("minRating") as HTMLInputElement).value
    );
    const maxRating = parseFloat(
        (document.getElementById("maxRating") as HTMLInputElement).value
    );

      const filteredProducts = products.filter((product) => {
    const matchesMinPrice = isNaN(minPrice) || product.price >= minPrice;
    const matchesMaxPrice = isNaN(maxPrice) || product.price <= maxPrice;
    const matchesMinRating = isNaN(minRating) || product.rating >= minRating;
    const matchesMaxRating = isNaN(maxRating) || product.rating <= maxRating;

    return matchesMinPrice && matchesMaxPrice && matchesMinRating && matchesMaxRating;
  });

    displayProducts(filteredProducts);
}

fetchData();

(window as any).applyFilters = applyFilters;
