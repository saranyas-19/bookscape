

from models.book import Book

# Categories

categories = [
"Academics", "Fiction", "Non Fiction", "Children",
"Young Adults", "Comics & Graphic Novels", "Languages", "YT Educators"
]

# Book Data (4 books per category - realistic)

BOOKS = [

# Academics

Book(1, "Engineering Mathematics", "B.S. Grewal", "Academics", 29.99, 10, "http://127.0.0.1:5000/static/images/math.jpg"),
Book(2, "Computer Networks", "Andrew S. Tanenbaum", "Academics", 39.99, 15, "http://127.0.0.1:5000/static/images/comp.jpg"),
Book(3, "Operating System Concepts", "Silberschatz", "Academics", 45.00, 12, "http://127.0.0.1:5000/static/images/op.jpg"),
Book(4, "Digital Electronics", "Morris Mano", "Academics", 34.50, 8, "http://127.0.0.1:5000/static/images/dl.jpg"),

# Fiction

Book(5, "Harry Potter", "J.K. Rowling", "Fiction", 19.99, 10, "http://127.0.0.1:5000/static/images/hp.jpg"),
Book(6, "The Alchemist", "Paulo Coelho", "Fiction", 14.99, 5, "http://127.0.0.1:5000/static/images/alch.jpg"),
Book(7, "The Hobbit", "J.R.R. Tolkien", "Fiction", 18.99, 7, "http://127.0.0.1:5000/static/images/hob.jpg"),
Book(8, "Game of Thrones", "George R.R. Martin", "Fiction", 25.00, 12, "http://127.0.0.1:5000/static/images/game.jpg"),

# Non Fiction

Book(9, "Atomic Habits", "James Clear", "Non Fiction", 24.99, 5, "http://127.0.0.1:5000/static/images/atom.jpg"),
Book(10, "Rich Dad Poor Dad", "Robert Kiyosaki", "Non Fiction", 20.00, 10, "http://127.0.0.1:5000/static/images/dad.jpg"),
Book(11, "Think and Grow Rich", "Napoleon Hill", "Non Fiction", 18.50, 8, "http://127.0.0.1:5000/static/images/think.jpg"),
Book(12, "The Power of Now", "Eckhart Tolle", "Non Fiction", 21.00, 6, "http://127.0.0.1:5000/static/images/now.jpg"),

# Children
Book(13, "Charlie and the Chocolate Factory", "Roald Dahl", "Children", 12.99, 5, "http://127.0.0.1:5000/static/images/charlie.jpg"),
Book(14, "Matilda", "Roald Dahl", "Children", 10.99, 6, "http://127.0.0.1:5000/static/images/matilda.jpg"),
Book(15, "Winnie the Pooh", "A.A. Milne", "Children", 9.99, 5, "http://127.0.0.1:5000/static/images/pooh.jpg"),
Book(16, "The Gruffalo", "Julia Donaldson", "Children", 11.50, 7, "http://127.0.0.1:5000/static/images/gruffalo.jpg"),

# Young Adults
Book(17, "The Fault in Our Stars", "John Green", "Young Adults", 15.99, 10, "http://127.0.0.1:5000/static/images/fault.jpg"),
Book(18, "Divergent", "Veronica Roth", "Young Adults", 18.00, 8, "http://127.0.0.1:5000/static/images/divergent.jpg"),
Book(19, "Hunger Games", "Suzanne Collins", "Young Adults", 17.50, 9, "http://127.0.0.1:5000/static/images/hunger.jpg"),
Book(20, "Maze Runner", "James Dashner", "Young Adults", 16.99, 6, "http://127.0.0.1:5000/static/images/maze.jpg"),

# Comics & Graphic Novels
Book(21, "Marvel Avengers", "Stan Lee", "Comics & Graphic Novels", 22.99, 12, "http://127.0.0.1:5000/static/images/avengers.jpg"),
Book(22, "Batman Year One", "Frank Miller", "Comics & Graphic Novels", 20.50, 10, "http://127.0.0.1:5000/static/images/batman.jpg"),
Book(23, "Spider-Man", "Stan Lee", "Comics & Graphic Novels", 19.99, 8, "http://127.0.0.1:5000/static/images/spiderman.jpg"),
Book(24, "Naruto Vol 1", "Masashi Kishimoto", "Comics & Graphic Novels", 14.99, 5, "http://127.0.0.1:5000/static/images/naruto.jpg"),

# Languages
Book(25, "Spoken English", "Rapidex", "Languages", 12.00, 5, "http://127.0.0.1:5000/static/images/english.jpg"),
Book(26, "Learn French", "Collins", "Languages", 15.50, 7, "http://127.0.0.1:5000/static/images/french.jpg"),
Book(27, "Learn Spanish", "DK", "Languages", 16.00, 6, "http://127.0.0.1:5000/static/images/spanish.jpg"),
Book(28, "Hindi Grammar", "Lucent", "Languages", 11.99, 4, "http://127.0.0.1:5000/static/images/hindi.jpg"),
# YT Educators

Book(29, "Physics Wallah Notes", "Alakh Pandey", "YT Educators", 18.99, 10, "http://127.0.0.1:5000/static/images/ph.jpg"),
Book(30, "Apna College DSA", "Shradha Khapra", "YT Educators", 21.99, 12, "http://127.0.0.1:5000/static/images/alpha.jpg"),
Book(31, "Error makes clever-DSA", "Agnel john", "YT Educators", 17.50, 8, "http://127.0.0.1:5000/static/images/emc.jpg"),
Book(32, "Gate Smashers OS", "Gate Smashers", "YT Educators", 19.00, 9, "http://127.0.0.1:5000/static/images/gm.jpg"),
]

# Functions

def get_all_books():
    return [b.to_dict() for b in BOOKS]


def get_books_by_category(category_name):
    return [b.to_dict() for b in BOOKS if b.category.lower() == category_name.lower()]


def get_book_by_id(book_id):
    for b in BOOKS:
        if b.id == book_id:
            return b.to_dict()
    return None

