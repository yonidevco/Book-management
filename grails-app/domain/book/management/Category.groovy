package book.management

class Category {

    String name
    String description

    static constraints = {
        name blank: false, unique: true, maxSize: 80
        description nullable: true, maxSize: 500
    }

    String toString() {
        name
    }
}
