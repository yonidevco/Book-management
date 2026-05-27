package book.management

import static org.springframework.http.HttpStatus.*

class CategoryController {

    CategoryService categoryService

    static allowedMethods = [
            save  : 'POST',
            update: 'PUT',
            delete: 'DELETE'
    ]

    def index(Integer max, Integer offset, String q) {
        params.max = Math.min(max ?: 10, 50)
        params.offset = offset ?: 0
        params.q = q
        [categoryList: categoryService.list(params), categoryCount: categoryService.count(params)]
    }

    def show(Long id) {
        Category category = categoryService.get(id)
        if (!category) {
            notFound()
            return
        }
        [category: category, books: Book.findAllByCategory(category)]
    }

    def create() {
        [category: new Category()]
    }

    def save(Category category) {
        if (category == null) {
            notFound()
            return
        }
        categoryService.save(category)
        flash.message = "Category '${category.name}' created."
        redirect category
    }

    def edit(Long id) {
        Category category = categoryService.get(id)
        if (!category) {
            notFound()
            return
        }
        [category: category]
    }

    def update(Category category) {
        if (category == null) {
            notFound()
            return
        }
        categoryService.save(category)
        flash.message = "Category '${category.name}' updated."
        redirect category
    }

    def delete(Long id) {
        Category category = categoryService.get(id)
        if (!category) {
            notFound()
            return
        }
        if (Book.countByCategory(category) > 0) {
            flash.error = "Cannot delete category with books. Reassign or delete books first."
            redirect(action: 'show', id: id)
            return
        }
        String name = category.name
        categoryService.delete(id)
        flash.message = "Category '${name}' deleted."
        redirect(action: 'index')
    }

    protected void notFound() {
        request.withFormat {
            form multipartForm {
                flash.message = "Category not found."
                redirect action: 'index'
            }
            '*' { render status: NOT_FOUND }
        }
    }
}
