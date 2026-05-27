package book.management

import grails.gorm.transactions.Transactional

@Transactional
class AuthorService {

    List<Author> list(Map params = [:]) {
        Author.createCriteria().list(max: params.max ?: 10, offset: params.offset ?: 0) {
            if (params.sort) {
                order(params.sort, params.order ?: 'asc')
            } else {
                order('name', 'asc')
            }
            if (params.q) {
                ilike('name', "%${params.q}%")
            }
        }
    }

    Long count(Map params = [:]) {
        Author.createCriteria().count {
            if (params.q) {
                ilike('name', "%${params.q}%")
            }
        }
    }

    Author get(Long id) {
        Author.get(id)
    }

    Author save(Author author) {
        author.save(failOnError: true, flush: true)
    }

    void delete(Long id) {
        Author author = Author.get(id)
        if (author) {
            author.delete(flush: true)
        }
    }

    List<Author> listAllForSelect() {
        Author.list(sort: 'name', order: 'asc')
    }
}
