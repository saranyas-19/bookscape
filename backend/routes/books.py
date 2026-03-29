from flask import Blueprint, jsonify
from data.books_data import get_all_books, get_books_by_category, get_book_by_id

books_bp = Blueprint('books', __name__)

@books_bp.route('/books', methods=['GET'])
def all_books():
    return jsonify({"data": get_all_books()})


@books_bp.route('/books/category/<category>', methods=['GET'])
def books_by_category(category):
    return jsonify({"data": get_books_by_category(category)})


@books_bp.route('/book/<int:book_id>', methods=['GET'])
def book_by_id(book_id):
    book = get_book_by_id(book_id)
    if book:
        return jsonify({"data": book})
    return jsonify({"error": "Book not found"}), 404