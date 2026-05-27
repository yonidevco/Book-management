package book.management

import grails.gorm.transactions.Transactional

@Transactional
class BookService {

    List<Book> list(Map params = [:]) {
        Book.createCriteria().list(max: params.max ?: 10, offset: params.offset ?: 0) {
            if (params.sort) {
                order(params.sort, params.order ?: 'asc')
            } else {
                order('title', 'asc')
            }
            if (params.q) {
                or {
                    ilike('title', "%${params.q}%")
                    ilike('isbn', "%${params.q}%")
                }
            }
            if (params.status) {
                eq('status', BookStatus.valueOf(params.status.toString()))
            }
            if (params.authorId) {
                author {
                    eq('id', params.authorId as Long)
                }
            }
            if (params.categoryId) {
                category {
                    eq('id', params.categoryId as Long)
                }
            }
        }
    }

    Long count(Map params = [:]) {
        Book.createCriteria().count {
            if (params.q) {
                or {
                    ilike('title', "%${params.q}%")
                    ilike('isbn', "%${params.q}%")
                }
            }
            if (params.status) {
                eq('status', BookStatus.valueOf(params.status.toString()))
            }
            if (params.authorId) {
                author {
                    eq('id', params.authorId as Long)
                }
            }
            if (params.categoryId) {
                category {
                    eq('id', params.categoryId as Long)
                }
            }
        }
    }

    Book get(Long id) {
        Book.get(id)
    }

    Book save(Book book) {
        book.save(failOnError: true, flush: true)
    }

    void delete(Long id) {
        Book book = Book.get(id)
        if (book) {
            book.delete(flush: true)
        }
    }

    Map dashboardStats() {
        [
                bookCount    : Book.count(),
                authorCount  : Author.count(),
                categoryCount: Category.count(),
                available    : Book.countByStatus(BookStatus.AVAILABLE),
                borrowed     : Book.countByStatus(BookStatus.BORROWED)
        ]
    }

    List<Book> recentBooks(int max = 5) {
        Book.list(max: max, sort: 'id', order: 'desc')
    }
}
