// TypeScript - Hard

interface Product {
    id: number;
    title: string;
    price: number;
    rating: number;
}

let products: Product[] = [];

async function fetchData() {
    const response = await fetch("https://dummyjson.com/products");
    if (!response.ok) {
        throw new Error(`Unable to fetch products: ${response.status}`);
    }
    const data: { products: Product[] } = await response.json();
    products = data.products;
    displayProducts(products);
}

function displayProducts(products: Product[]) {
    const body = document.getElementById("productBody") as HTMLTableSectionElement;
    body.replaceChildren();
    for (const product of products) {
        const row = body.insertRow();
        row.insertCell().textContent = product.title;
        row.insertCell().textContent = String(product.price);
        row.insertCell().textContent = String(product.rating);
    }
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

    const filteredProducts = products.filter(
        (product) =>
            (Number.isNaN(minPrice) || product.price >= minPrice) &&
            (Number.isNaN(maxPrice) || product.price <= maxPrice) &&
            (Number.isNaN(minRating) || product.rating >= minRating) &&
            (Number.isNaN(maxRating) || product.rating <= maxRating)
    );

    displayProducts(filteredProducts);
}

fetchData();

(window as any).applyFilters = applyFilters;
