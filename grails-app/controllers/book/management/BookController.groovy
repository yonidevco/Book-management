package book.management

import static org.springframework.http.HttpStatus.*

class BookController {

    BookService bookService
    AuthorService authorService
    CategoryService categoryService

    static allowedMethods = [
            save  : 'POST',
            update: 'PUT',
            delete: 'DELETE'
    ]

    def index(Integer max, Integer offset, String q, String status, Long authorId, Long categoryId) {
        params.max = Math.min(max ?: 10, 50)
        params.offset = offset ?: 0
        params.q = q
        params.status = status
        params.authorId = authorId
        params.categoryId = categoryId

        [
                bookList     : bookService.list(params),
                bookCount    : bookService.count(params),
                authorList   : authorService.listAllForSelect(),
                categoryList : categoryService.listAllForSelect(),
                statusList   : BookStatus.values()
        ]
    }

    def show(Long id) {
        Book book = bookService.get(id)
        if (!book) {
            notFound()
            return
        }
        [book: book]
    }

    def create() {
        [book: new Book()] + formModel()
    }

    def save(Book book) {
        if (book == null) {
            notFound()
            return
        }
        bookService.save(book)
        flash.message = "Book '${book.title}' created."
        redirect book
    }

    def edit(Long id) {
        Book book = bookService.get(id)
        if (!book) {
            notFound()
            return
        }
        [book: book] + formModel()
    }

    def update(Book book) {
        if (book == null) {
            notFound()
            return
        }
        bookService.save(book)
        flash.message = "Book '${book.title}' updated."
        redirect book
    }

    def delete(Long id) {
        Book book = bookService.get(id)
        if (!book) {
            notFound()
            return
        }
        String title = book.title
        bookService.delete(id)
        flash.message = "Book '${title}' deleted."
        redirect(action: 'index')
    }

    protected void notFound() {
        request.withFormat {
            form multipartForm {
                flash.message = "Book not found."
                redirect action: 'index'
            }
            '*' { render status: NOT_FOUND }
        }
    }

    private Map formModel() {
        [
                authorList  : authorService.listAllForSelect(),
                categoryList: categoryService.listAllForSelect(),
                statusList  : BookStatus.values()
        ]
    }
}
