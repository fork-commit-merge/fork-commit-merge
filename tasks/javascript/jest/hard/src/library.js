// JavaScript - Hard

class Library {
  constructor() {
    this.books = [];
  }

  createBook(title, author) {
    const book = {
      title,
      author,
      id: this.books.length + 1,
    };
    this.books.push(book);
    return book;
  }

  getBook(id) {
    return this.books.find((book) => book.id === id);
  }

  updateBook(id, title, author) {
    const bookIndex = this.books.findIndex((book) => book.id === id);
    if (bookIndex !== -1) {
      this.books[bookIndex] = { id, title, author };
    }
    return this.books[bookIndex];
  }

  deleteBook(id) {
    const bookIndex = this.books.findIndex((book) => book.id === id);
    if (bookIndex !== -1) {
      this.books.splice(bookIndex, 1);
    }
    return this.books;
  }

  searchBooks(query) {
    const search = String(query).toLowerCase();
    return this.books.filter(
      (book) =>
        book.title.toLowerCase().includes(search) ||
        book.author.toLowerCase().includes(search) ||
        String(book.id) === search
    );
  }

  filterBooks(criteria) {
    return this.books.filter((book) =>
      Object.entries(criteria).every(([key, value]) => {
        if (typeof book[key] === "string") {
          return book[key].toLowerCase().includes(String(value).toLowerCase());
        }
        return book[key] === value;
      })
    );
  }
}

module.exports = Library;
