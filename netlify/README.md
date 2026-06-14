# Login & Registration Authentication System

A complete authentication system with login and registration built with Node.js, Express, SQLite, JWT, and a modern frontend.

## 📋 Features

✅ **User Registration** - Create new accounts with validation
✅ **User Login** - Secure login with JWT authentication
✅ **Password Hashing** - Using bcryptjs for secure password storage
✅ **Token-based Auth** - JWT for stateless authentication
✅ **Protected Routes** - Middleware to protect endpoints
✅ **User Profile** - Retrieve user information
✅ **Responsive UI** - Modern, mobile-friendly interface
✅ **Input Validation** - Server and client-side validation

## 🗂️ Project Structure

```
Login & Auth/
├── backend/
│   ├── config/
│   │   └── database.js           # SQLite database configuration
│   ├── middleware/
│   │   ├── authenticateToken.js  # JWT verification middleware
│   │   └── validators.js         # Input validation middleware
│   ├── routes/
│   │   └── auth.js               # Authentication routes (register, login, profile)
│   ├── server.js                 # Express server setup
│   ├── package.json              # Node dependencies
│   ├── .env.example              # Environment variables template
│   └── .gitignore
│
└── frontend/
    ├── index.html                # Login/Register UI
    ├── styles.css                # Modern styling
    └── app.js                    # Client-side logic & API calls
```

## 🚀 Getting Started

### Prerequisites
- Node.js (v14+)
- npm or yarn

### Backend Setup

1. **Navigate to backend directory:**
   ```bash
   cd backend
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Create `.env` file** (copy from `.env.example`):
   ```bash
   cp .env.example .env
   ```

4. **Update `.env` with your settings:**
   ```
   PORT=5000
   JWT_SECRET=your_super_secret_jwt_key_change_this
   NODE_ENV=development
   DB_PATH=./auth.db
   ```

5. **Start the backend server:**
   ```bash
   npm start
   ```
   Or for development with auto-reload:
   ```bash
   npm run dev
   ```

The server will run on `http://localhost:5000`

### Frontend Setup

1. **Navigate to frontend directory:**
   ```bash
   cd frontend
   ```

2. **Open `index.html` in a browser** or use a local server:
   ```bash
   # Using Python
   python -m http.server 8000
   
   # Or using Node.js
   npx http-server
   ```

Open your browser and go to `http://localhost:8000`

## 📚 API Endpoints

### POST `/api/auth/register`
**Register a new user**

**Request:**
```json
{
  "email": "user@example.com",
  "username": "john_doe",
  "password": "securePassword123",
  "confirmPassword": "securePassword123"
}
```

**Response (Success):**
```json
{
  "message": "User registered successfully",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "username": "john_doe"
  }
}
```

### POST `/api/auth/login`
**Login with email and password**

**Request:**
```json
{
  "email": "user@example.com",
  "password": "securePassword123"
}
```

**Response (Success):**
```json
{
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "username": "john_doe"
  }
}
```

### GET `/api/auth/profile`
**Get current user profile (Protected Route)**

**Headers:**
```
Authorization: Bearer <your_jwt_token>
```

**Response:**
```json
{
  "user": {
    "id": 1,
    "email": "user@example.com",
    "username": "john_doe",
    "created_at": "2024-01-15T10:30:00Z"
  }
}
```

### POST `/api/auth/logout`
**Logout user (Protected Route)**

## 🔐 Security Features

- **Password Hashing**: Passwords are hashed using bcryptjs with salt rounds of 10
- **JWT Tokens**: Secure token-based authentication with 24-hour expiration
- **Input Validation**: Email format, password strength, and data validation
- **CORS Protection**: Configured CORS middleware
- **Environment Variables**: Sensitive data stored in `.env`
- **Unique Constraints**: Email and username are unique in database

## 📝 Usage Example

### Frontend Usage
1. Open the application in your browser
2. **Register**: Click "Register" link, fill in email, username, password, and confirm password
3. **Login**: Enter your email and password
4. **Dashboard**: After successful login, you'll see your profile information
5. **Logout**: Click the Logout button to clear your session

### Testing with cURL

**Register:**
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "username": "testuser",
    "password": "password123",
    "confirmPassword": "password123"
  }'
```

**Login:**
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

**Get Profile:**
```bash
curl -X GET http://localhost:5000/api/auth/profile \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

## 🛠️ Technologies Used

- **Backend:**
  - Express.js - Web framework
  - SQLite3 - Database
  - bcryptjs - Password hashing
  - jsonwebtoken - JWT authentication
  - express-validator - Input validation
  - CORS - Cross-origin resource sharing

- **Frontend:**
  - HTML5
  - CSS3 (with gradients and animations)
  - Vanilla JavaScript (fetch API)
  - LocalStorage for token persistence

## 📦 Database Schema

**users table:**
```sql
CREATE TABLE users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  email TEXT UNIQUE NOT NULL,
  username TEXT UNIQUE NOT NULL,
  password TEXT NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

## 🔄 Flow Diagram

```
User Registration/Login
         ↓
   Frontend Form
         ↓
  Validate Input
         ↓
    API Request
         ↓
   Backend Validation
         ↓
Database Query/Insert
         ↓
  Hash Password (bcryptjs)
         ↓
  Generate JWT Token
         ↓
  Return Token to Client
         ↓
 Store Token (LocalStorage)
         ↓
    Show Dashboard
```

## 🐛 Troubleshooting

**CORS Error?**
- Make sure backend is running on port 5000
- Check CORS settings in server.js

**Database Error?**
- Ensure write permissions in the backend directory
- Check `auth.db` file exists after first server start

**Frontend can't connect?**
- Verify backend is running: `http://localhost:5000/api/health`
- Check browser console for error messages
- Ensure API_URL in app.js matches your backend URL

## 📄 License

MIT

## 👨‍💻 Support

For issues or questions, check the endpoint responses and browser/server logs for detailed error messages.

---

**Happy Coding! 🎉**
