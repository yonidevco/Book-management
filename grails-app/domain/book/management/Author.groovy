package book.management

class Author {

    String name
    String email
    String bio

    static constraints = {
        name blank: false, maxSize: 120
        email nullable: true, email: true, maxSize: 120
        bio nullable: true, maxSize: 2000
    }

    String toString() {
        name
    }
}
