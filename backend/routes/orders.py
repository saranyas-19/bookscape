from flask import Blueprint, request, jsonify
from database import get_db
import datetime

orders_bp = Blueprint('orders', __name__)

@orders_bp.route('/orders', methods=['POST'])
def create_order():
    data = request.get_json()
    if not data or not data.get('user_id') or not data.get('items') or not data.get('total_price'):
        return jsonify({"success": False, "message": "Missing required fields"}), 400
        
    conn = get_db()
    c = conn.cursor()
    date_str = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    
    c.execute('INSERT INTO orders (user_id, total_price, status, date) VALUES (?, ?, ?, ?)',
              (data['user_id'], data['total_price'], "Confirmed", date_str))
    order_id = c.lastrowid
    
    for item in data['items']:
        c.execute('INSERT INTO order_items (order_id, book_id, title, price, image_url) VALUES (?, ?, ?, ?, ?)',
                  (order_id, item['id'], item['title'], item['price'], item.get('imageUrl', '')))
                  
    conn.commit()
    conn.close()
    
    return jsonify({"success": True, "message": "Order created successfully", "order_id": order_id}), 201

@orders_bp.route('/orders/<int:user_id>', methods=['GET'])
def get_orders(user_id):
    conn = get_db()
    c = conn.cursor()
    c.execute('SELECT * FROM orders WHERE user_id = ? ORDER BY id DESC', (user_id,))
    orders_rows = c.fetchall()
    
    orders_list = []
    for row in orders_rows:
        order = dict(row)
        c.execute('SELECT * FROM order_items WHERE order_id = ?', (order['id'],))
        items_rows = c.fetchall()
        order['items'] = [dict(i) for i in items_rows]
        orders_list.append(order)
        
    conn.close()
    return jsonify({"success": True, "orders": orders_list}), 200
