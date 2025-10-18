# Stage 0 - Profile Endpoint with Cat Facts

## 🎯 Task Overview

Build a simple RESTful API endpoint that returns your profile information along with a dynamic cat fact fetched from an external API.

**Endpoint:** `GET /me`

## 📋 Requirements

- Create a GET endpoint at `/me`
- Return JSON with your profile info (email, name, stack)
- Fetch a random cat fact from external API on each request
- Return proper JSON response with current UTC timestamp (ISO 8601)
- Handle API failures gracefully

## 📦 Setup

### Prerequisites

- Node.js 18+
- npm or yarn

### Installation

```bash
npm install express
```

### Environment Setup

Create a `.env` file (optional):

```
PORT=3000
USER_EMAIL=your-email@example.com
USER_NAME=Your Full Name
STACK=Node.js/Express
```

### Running

```bash
npm start
```

Server will run on `http://localhost:3000`

## 🧪 Testing

```bash
# Test the endpoint
curl http://localhost:3000/me

# Pretty print JSON
curl http://localhost:3000/me | jq
```

## ✅ Expected Response

```json
{
  "status": "success",
  "user": {
    "email": "your-email@example.com",
    "name": "Your Full Name",
    "stack": "Node.js/Express"
  },
  "timestamp": "2025-10-18T14:30:45.123Z",
  "fact": "Cats have over 20 different vocal sounds..."
}
```

## 📝 Acceptance Criteria

- [x] GET `/me` endpoint returns 200 OK
- [x] Response follows exact JSON schema
- [x] All required fields present (status, user, timestamp, fact)
- [x] Timestamp updates on every request (ISO 8601 format)
- [x] Cat fact fetched from external API each request
- [x] Content-Type header is application/json
- [x] Graceful error handling with fallback fact
- [x] Code is well-structured

## 🔗 Resources

- [Express.js Documentation](https://expressjs.com)
- [Cat Facts API](https://catfact.ninja)
- [ISO 8601 Format](https://en.wikipedia.org/wiki/ISO_8601)

---

**Status:** In Progress
**Last Updated:** $(date)
