class Library {
  constructor(books = []) {
    this.books = books;
  }

  searchBooks(query) {
    if (!query || typeof query !== "string") {
      return [];
    }

    const normalizedQuery = query.toLowerCase().trim();

    return this.books.filter((book) => {
      const titleMatch = book.title && book.title.toLowerCase().includes(normalizedQuery);
      const authorMatch = book.author && book.author.toLowerCase().includes(normalizedQuery);
      const idMatch = book.id !== undefined && String(book.id).toLowerCase() === normalizedQuery;

      return titleMatch || authorMatch || idMatch;
    });
  }

  filterBooks(criteria = {}) {
    if (!criteria || typeof criteria !== "object") {
      return [...this.books];
    }

    return this.books.filter((book) => {
      if (criteria.id !== undefined && String(book.id) !== String(criteria.id)) {
        return false;
      }

      if (
        criteria.title &&
        (!book.title || !book.title.toLowerCase().includes(String(criteria.title).toLowerCase()))
      ) {
        return false;
      }

      if (
        criteria.author &&
        (!book.author || !book.author.toLowerCase().includes(String(criteria.author).toLowerCase()))
      ) {
        return false;
      }

      return true;
    });
  }
}