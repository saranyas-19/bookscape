from flask import Blueprint, request, jsonify
from database import get_db

address_bp = Blueprint('address', __name__)

@address_bp.route('/address', methods=['POST'])
def add_address():
    data = request.get_json()
    if not data or not data.get('user_id') or not data.get('address'):
        return jsonify({"success": False, "message": "Missing required fields"}), 400
        
    conn = get_db()
    c = conn.cursor()
    c.execute('INSERT INTO addresses (user_id, address) VALUES (?, ?)',
              (data['user_id'], data['address']))
    address_id = c.lastrowid
    conn.commit()
    conn.close()
    
    return jsonify({"success": True, "message": "Address added", "address_id": address_id}), 201

@address_bp.route('/address/<int:user_id>', methods=['GET'])
def get_addresses(user_id):
    conn = get_db()
    c = conn.cursor()
    c.execute('SELECT * FROM addresses WHERE user_id = ?', (user_id,))
    rows = c.fetchall()
    conn.close()
    
    return jsonify({"success": True, "addresses": [dict(r) for r in rows]}), 200

@address_bp.route('/address/<int:address_id>', methods=['DELETE'])
def delete_address(address_id):
    conn = get_db()
    c = conn.cursor()
    c.execute('DELETE FROM addresses WHERE id = ?', (address_id,))
    conn.commit()
    conn.close()
    
    return jsonify({"success": True, "message": "Address deleted"}), 200
