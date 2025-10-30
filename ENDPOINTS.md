# 📘 Documented API Endpoints — ReqRes

These are the public endpoints from [ReqRes](https://reqres.in) used in this automation project.

---

## 🔹 1. GET Requests

| Endpoint | Method | Purpose | Type |
|-----------|---------|----------|------|
| `/api/users/2` | GET | Fetch details of a valid existing user | ✅ Positive |
| `/api/users/999` | GET | Fetch a non-existing user (expect error) | ❌ Negative |
| `/api/users?page=2` | GET | Get paginated list of users | ✅ Positive |

---

## 🔹 2. POST Requests

| Endpoint | Method | Purpose | Type |
|-----------|---------|----------|------|
| `/api/users` | POST | Create a new user with valid data | ✅ Positive |
| `/api/users` | POST | Create a user with missing fields | ❌ Negative |
| `/api/users` | POST | Create a user with invalid data type | ❌ Negative |

---

## 🔹 3. PUT Requests

| Endpoint | Method | Purpose | Type |
|-----------|---------|----------|------|
| `/api/users/2` | PUT | Update existing user details | ✅ Positive |
| `/api/users/999` | PUT | Attempt to update non-existing user | ❌ Negative |
| `/api/users/2` | PUT | Send invalid JSON body | ❌ Negative |

---

## 🔐 API Key Used

An API key was generated from ReqRes for authorization:
reqres-free-v1

This key was passed in request headers for authentication:

```json
{
  "x-api-key": "reqres-free-v1",
  "Content-Type": "application/json"
}
