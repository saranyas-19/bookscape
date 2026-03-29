from flask import Flask
from flask_cors import CORS
from routes.books import books_bp
from routes.auth import auth_bp
from routes.orders import orders_bp
from routes.address import address_bp
import database

app = Flask(__name__)
CORS(app)

# Initialize DB
database.init_db()

app.register_blueprint(books_bp, url_prefix='/api')
app.register_blueprint(auth_bp, url_prefix='/api')
app.register_blueprint(orders_bp, url_prefix='/api')
app.register_blueprint(address_bp, url_prefix='/api')

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
