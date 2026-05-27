package book.management

import java.time.LocalDate

class BootStrap {

    def init = { servletContext ->
        if (Book.count() == 0) {
            def fiction = new Category(name: 'Fiction', description: 'Novels and stories').save(failOnError: true)
            def tech = new Category(name: 'Technology', description: 'Programming and IT').save(failOnError: true)
            def science = new Category(name: 'Science', description: 'Science and nature').save(failOnError: true)

            def king = new Author(name: 'Stephen King', email: 'sk@example.com', bio: 'Horror and fiction author').save(failOnError: true)
            def martin = new Author(name: 'George R. R. Martin', email: 'grrm@example.com').save(failOnError: true)
            def martinFowler = new Author(name: 'Martin Fowler', email: 'mf@example.com', bio: 'Software architecture').save(failOnError: true)

            new Book(
                    title: 'The Shining',
                    isbn: '978-0385121675',
                    price: 14.99,
                    pages: 447,
                    publishedDate: LocalDate.of(1977, 1, 28),
                    description: 'A horror novel set in an isolated hotel.',
                    status: BookStatus.AVAILABLE,
                    author: king,
                    category: fiction
            ).save(failOnError: true)

            new Book(
                    title: 'A Game of Thrones',
                    isbn: '978-0553103540',
                    price: 18.50,
                    pages: 694,
                    publishedDate: LocalDate.of(1996, 8, 1),
                    status: BookStatus.BORROWED,
                    author: martin,
                    category: fiction
            ).save(failOnError: true)

            new Book(
                    title: 'Refactoring',
                    isbn: '978-0134757599',
                    price: 42.00,
                    pages: 448,
                    publishedDate: LocalDate.of(2018, 11, 20),
                    description: 'Improving the design of existing code.',
                    status: BookStatus.AVAILABLE,
                    author: martinFowler,
                    category: tech
            ).save(failOnError: true)

            new Book(
                    title: 'A Brief History of Time',
                    isbn: '978-0553380163',
                    price: 15.99,
                    pages: 256,
                    publishedDate: LocalDate.of(1988, 4, 1),
                    status: BookStatus.RESERVED,
                    author: new Author(name: 'Stephen Hawking', email: 'sh@example.com').save(failOnError: true),
                    category: science
            ).save(failOnError: true)

            log.info('Sample books, authors, and categories loaded.')
        }
    }

    def destroy = {
    }
}
