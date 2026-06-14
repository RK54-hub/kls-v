# API Testing Guide

This guide helps you test the authentication API using various tools.

## Testing with Postman

### 1. Register a New User

**Request Type:** `POST`  
**URL:** `http://localhost:5000/api/auth/register`

**Headers:**
```
Content-Type: application/json
```

**Body (JSON):**
```json
{
  "email": "newuser@example.com",
  "username": "newuser",
  "password": "SecurePass123!",
  "confirmPassword": "SecurePass123!"
}
```

**Expected Response:** `201 Created`
```json
{
  "message": "User registered successfully",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "email": "newuser@example.com",
    "username": "newuser"
  }
}
```

---

### 2. Login

**Request Type:** `POST`  
**URL:** `http://localhost:5000/api/auth/login`

**Headers:**
```
Content-Type: application/json
```

**Body (JSON):**
```json
{
  "email": "newuser@example.com",
  "password": "SecurePass123!"
}
```

**Expected Response:** `200 OK`
```json
{
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "email": "newuser@example.com",
    "username": "newuser"
  }
}
```

---

### 3. Get User Profile (Protected)

**Request Type:** `GET`  
**URL:** `http://localhost:5000/api/auth/profile`

**Headers:**
```
Authorization: Bearer <YOUR_JWT_TOKEN_HERE>
```

Replace `<YOUR_JWT_TOKEN_HERE>` with the token received from login/register.

**Expected Response:** `200 OK`
```json
{
  "user": {
    "id": 1,
    "email": "newuser@example.com",
    "username": "newuser",
    "created_at": "2024-01-15T10:30:00Z"
  }
}
```

---

### 4. Logout

**Request Type:** `POST`  
**URL:** `http://localhost:5000/api/auth/logout`

**Headers:**
```
Authorization: Bearer <YOUR_JWT_TOKEN_HERE>
```

**Expected Response:** `200 OK`
```json
{
  "message": "Logout successful"
}
```

---

## Testing with cURL

### Register
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "testuser@example.com",
    "username": "testuser",
    "password": "TestPass123!",
    "confirmPassword": "TestPass123!"
  }'
```

### Login
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "testuser@example.com",
    "password": "TestPass123!"
  }'
```

### Get Profile (with token)
```bash
curl -X GET http://localhost:5000/api/auth/profile \
  -H "Authorization: Bearer YOUR_JWT_TOKEN_HERE"
```

### Logout (with token)
```bash
curl -X POST http://localhost:5000/api/auth/logout \
  -H "Authorization: Bearer YOUR_JWT_TOKEN_HERE"
```

---

## Common Error Responses

### Invalid Email
**Status:** `400 Bad Request`
```json
{
  "errors": [
    {
      "param": "email",
      "msg": "Invalid value"
    }
  ]
}
```

### Email Already Exists
**Status:** `409 Conflict`
```json
{
  "message": "Email or username already exists"
}
```

### Weak Password
**Status:** `400 Bad Request`
```json
{
  "errors": [
    {
      "param": "password",
      "msg": "Password must be at least 6 characters"
    }
  ]
}
```

### Invalid Login Credentials
**Status:** `401 Unauthorized`
```json
{
  "message": "Invalid email or password"
}
```

### Missing Authorization Token
**Status:** `401 Unauthorized`
```json
{
  "message": "Access token required"
}
```

### Expired/Invalid Token
**Status:** `403 Forbidden`
```json
{
  "message": "Invalid or expired token"
}
```

---

## Password Requirements

- Minimum 6 characters
- Can contain letters, numbers, and special characters
- Passwords are case-sensitive

## Validation Rules

| Field | Rules |
|-------|-------|
| **Email** | Valid email format, unique in database |
| **Username** | Minimum 3 characters, unique in database |
| **Password** | Minimum 6 characters, matches confirmPassword |
| **ConfirmPassword** | Must match password field exactly |

---

## JWT Token Details

- **Algorithm:** HS256
- **Expiration:** 24 hours
- **Payload:**
  ```json
  {
    "id": 1,
    "email": "user@example.com",
    "username": "username",
    "iat": 1610000000,
    "exp": 1610086400
  }
  ```

---

## Tips for Testing

1. **Save Tokens:** After login/register, copy and save the token for testing protected routes
2. **Use Postman Collections:** Import these endpoints as a collection for easy testing
3. **Check Timestamps:** Tokens expire after 24 hours; get a new one if needed
4. **Database:** `auth.db` is created in the backend folder on first run
5. **CORS:** Frontend must be on same or CORS-enabled domain

---

## Testing Workflow

1. **Register a new user** → Save the returned token
2. **Login with credentials** → Get a fresh token
3. **Use token to access profile** → Verify user data
4. **Try invalid token** → Verify 403 error response
5. **Logout** → Clear token on frontend

---

For more details, see [README.md](../README.md)
