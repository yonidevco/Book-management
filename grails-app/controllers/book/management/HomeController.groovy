package book.management

class HomeController {

    BookService bookService

    def index() {
        [stats: bookService.dashboardStats(), recentBooks: bookService.recentBooks(6)]
    }
}
