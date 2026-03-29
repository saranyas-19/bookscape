from flask import Blueprint, request, jsonify
from werkzeug.security import generate_password_hash, check_password_hash
from database import get_db

auth_bp = Blueprint('auth', __name__)

@auth_bp.route('/signup', methods=['POST'])
def signup():
    data = request.get_json()
    if not data or not data.get('name') or not data.get('email') or not data.get('password'):
        return jsonify({"success": False, "message": "Missing required fields"}), 400
    
    conn = get_db()
    c = conn.cursor()
    
    # check if user exists
    c.execute('SELECT * FROM users WHERE email = ?', (data['email'],))
    if c.fetchone():
        return jsonify({"success": False, "message": "Email already exists"}), 400
        
    hashed_password = generate_password_hash(data['password'])
    c.execute('INSERT INTO users (name, email, password) VALUES (?, ?, ?)',
              (data['name'], data['email'], hashed_password))
    conn.commit()
    
    user_id = c.lastrowid
    conn.close()
    
    return jsonify({"success": True, "message": "User created successfully", "user": {"id": str(user_id), "name": data['name'], "email": data['email']}}), 201

@auth_bp.route('/login', methods=['POST'])
def login():
    data = request.get_json()
    if not data or not data.get('email') or not data.get('password'):
        return jsonify({"success": False, "message": "No data provided"}), 400

    conn = get_db()
    c = conn.cursor()
    c.execute('SELECT * FROM users WHERE email = ?', (data['email'],))
    user = c.fetchone()
    conn.close()

    if user and check_password_hash(user['password'], data['password']):
        return jsonify({
            "success": True, 
            "message": "Login successful", 
            "user": {
                "id": str(user['id']), 
                "name": user['name'], 
                "email": user['email']
            }
        }), 200

    return jsonify({"success": False, "message": "Authentication failed. Invalid email or password."}), 401
    
@auth_bp.route('/user/<int:user_id>', methods=['GET'])
def get_user(user_id):
    conn = get_db()
    c = conn.cursor()
    c.execute('SELECT id, name, email FROM users WHERE id = ?', (user_id,))
    user = c.fetchone()
    conn.close()
    
    if user:
        return jsonify({
            "success": True, 
            "user": {
                "id": str(user['id']), 
                "name": user['name'], 
                "email": user['email']
            }
        }), 200
        
    return jsonify({"success": False, "message": "User not found"}), 404
