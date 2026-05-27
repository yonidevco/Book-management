package book.management

import grails.gorm.transactions.Transactional

@Transactional
class CategoryService {

    List<Category> list(Map params = [:]) {
        Category.createCriteria().list(max: params.max ?: 10, offset: params.offset ?: 0) {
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
        Category.createCriteria().count {
            if (params.q) {
                ilike('name', "%${params.q}%")
            }
        }
    }

    Category get(Long id) {
        Category.get(id)
    }

    Category save(Category category) {
        category.save(failOnError: true, flush: true)
    }

    void delete(Long id) {
        Category category = Category.get(id)
        if (category) {
            category.delete(flush: true)
        }
    }

    List<Category> listAllForSelect() {
        Category.list(sort: 'name', order: 'asc')
    }
}
