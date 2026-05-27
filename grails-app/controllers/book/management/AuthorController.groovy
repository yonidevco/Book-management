package book.management

import static org.springframework.http.HttpStatus.*

class AuthorController {

    AuthorService authorService

    static allowedMethods = [
            save  : 'POST',
            update: 'PUT',
            delete: 'DELETE'
    ]

    def index(Integer max, Integer offset, String q) {
        params.max = Math.min(max ?: 10, 50)
        params.offset = offset ?: 0
        params.q = q
        [authorList: authorService.list(params), authorCount: authorService.count(params)]
    }

    def show(Long id) {
        Author author = authorService.get(id)
        if (!author) {
            notFound()
            return
        }
        [author: author, books: Book.findAllByAuthor(author)]
    }

    def create() {
        [author: new Author()]
    }

    def save(Author author) {
        if (author == null) {
            notFound()
            return
        }
        authorService.save(author)
        flash.message = "Author '${author.name}' created."
        redirect author
    }

    def edit(Long id) {
        Author author = authorService.get(id)
        if (!author) {
            notFound()
            return
        }
        [author: author]
    }

    def update(Author author) {
        if (author == null) {
            notFound()
            return
        }
        authorService.save(author)
        flash.message = "Author '${author.name}' updated."
        redirect author
    }

    def delete(Long id) {
        Author author = authorService.get(id)
        if (!author) {
            notFound()
            return
        }
        if (Book.countByAuthor(author) > 0) {
            flash.error = "Cannot delete author with books. Reassign or delete books first."
            redirect(action: 'show', id: id)
            return
        }
        String name = author.name
        authorService.delete(id)
        flash.message = "Author '${name}' deleted."
        redirect(action: 'index')
    }

    protected void notFound() {
        request.withFormat {
            form multipartForm {
                flash.message = "Author not found."
                redirect action: 'index'
            }
            '*' { render status: NOT_FOUND }
        }
    }
}
