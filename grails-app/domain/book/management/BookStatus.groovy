package book.management

enum BookStatus {
    AVAILABLE('Available'),
    BORROWED('Borrowed'),
    RESERVED('Reserved'),
    ARCHIVED('Archived')

    final String label

    BookStatus(String label) {
        this.label = label
    }
}
