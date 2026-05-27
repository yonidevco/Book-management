package book.management

import java.time.LocalDate

class Book {

    String title
    String isbn
    BigDecimal price
    LocalDate publishedDate
    Integer pages
    String description
    BookStatus status = BookStatus.AVAILABLE

    static belongsTo = [author: Author, category: Category]

    static constraints = {
        title blank: false, maxSize: 200
        isbn blank: false, unique: true, maxSize: 20
        price nullable: false, min: 0.0g, scale: 2
        publishedDate nullable: true
        pages nullable: true, min: 1
        description nullable: true, maxSize: 4000
        status nullable: false
        author nullable: false
        category nullable: false
    }

    String toString() {
        title
    }
}
