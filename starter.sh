#!/bin/bash

# Create root directory
mkdir -p cohort-submissions
cd cohort-submissions

# Initialize git repo
git init

# Create .gitignore
cat > .gitignore << 'EOF'
node_modules/
.env
.env.local
dist/
build/
.DS_Store
*.log
EOF

# Create root README
cat > README.md << 'EOF'
# Cohort Submissions - Frontend & Backend Tracks

Welcome! This repository contains my submissions for both the **Frontend Track** and **Backend Track**.

## 📁 Structure

```
├── frontend/     - Frontend track submissions
├── backend/      - Backend track submissions
└── README.md     - This file
```

## 🚀 Quick Links

- **[Frontend Track](./frontend/README.md)** - React, JavaScript, UI/UX projects
- **[Backend Track](./backend/README.md)** - Node.js, Express, API projects

## 📊 Progress

### Backend Track
- [ ] Stage 0 - Profile Endpoint with Cat Facts
- [ ] Stage 1 - Coming soon
- [ ] Stage 2 - Coming soon

### Frontend Track
- [ ] Stage 0 - Coming soon
- [ ] Stage 1 - Coming soon
- [ ] Stage 2 - Coming soon

## 💻 Setup Instructions

Each stage has its own setup instructions. Check the individual `README.md` files in each stage folder.

**Example for Backend Stage 0:**
```bash
cd backend/stage-0
npm install
npm start
```

---

Last updated: $(date)
EOF

# ============================================
# BACKEND TRACK
# ============================================

mkdir -p backend/stage-0 backend/stage-1 backend/stage-2

# Backend track README
cat > backend/README.md << 'EOF'
# Backend Track Submissions

This folder contains all backend track projects using **Node.js and Express**.

## 🎯 Projects

### Stage 0 - Profile Endpoint with Cat Facts
[View →](./stage-0)

Build a RESTful API that returns profile information with dynamic cat facts from an external API.

**Stack:** Node.js, Express
**Key Concepts:** REST APIs, External API Integration, Error Handling

---

### Stage 1 - Coming Soon
[View →](./stage-1)

---

### Stage 2 - Coming Soon
[View →](./stage-2)

---

## 📋 Setup Template

Each stage follows the same setup:

```bash
cd stage-X
npm install
npm start
```

Check individual stage READMEs for specific requirements.
EOF

# ============================================
# BACKEND STAGE 0
# ============================================

cat > backend/stage-0/README.md << 'EOF'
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
EOF

cat > backend/stage-0/package.json << 'EOF'
{
  "name": "stage-0-profile-api",
  "version": "1.0.0",
  "description": "Profile endpoint with cat facts",
  "type": "module",
  "main": "app.mjs",
  "scripts": {
    "start": "node app.mjs",
    "dev": "node --watch app.mjs"
  },
  "dependencies": {
    "express": "^4.18.2"
  }
}
EOF

cat > backend/stage-0/app.mjs << 'EOF'
import express from 'express';

const app = express();
const PORT = process.env.PORT || 3000;

app.get('/me', async (req, res) => {
  try {
    const catRes = await fetch('https://catfact.ninja/fact');
    const catData = await catRes.json();
    const fact = catData.fact || 'Cats are awesome!';

    res.json({
      status: 'success',
      user: {
        email: process.env.USER_EMAIL || 'your-email@example.com',
        name: process.env.USER_NAME || 'Your Full Name',
        stack: process.env.STACK || 'Node.js/Express'
      },
      timestamp: new Date().toISOString(),
      fact: fact
    });
  } catch (error) {
    console.log('Error:', error.message);
    res.json({
      status: 'success',
      user: {
        email: process.env.USER_EMAIL || 'your-email@example.com',
        name: process.env.USER_NAME || 'Your Full Name',
        stack: process.env.STACK || 'Node.js/Express'
      },
      timestamp: new Date().toISOString(),
      fact: 'Cats are curious creatures!'
    });
  }
});

app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
EOF

cat > backend/stage-0/.env.example << 'EOF'
PORT=3000
USER_EMAIL=your-email@example.com
USER_NAME=Your Full Name
STACK=Node.js/Express
EOF

# ============================================
# BACKEND STAGE 1 & 2 (Placeholder)
# ============================================

for stage in stage-1 stage-2; do
  cat > backend/$stage/README.md << EOF
# Backend - $stage

Coming soon...

---
**Status:** Not Started
**Last Updated:** $(date)
EOF

  cat > backend/$stage/task.md << EOF
# $stage - Task Description

## Task Overview

(Task description will be added here)

## Requirements

- Requirement 1
- Requirement 2
- Requirement 3

## Setup

\`\`\`bash
npm install
npm start
\`\`\`

## Testing

(Testing instructions coming soon)

## Resources

(Links and resources will be added here)

---
**Status:** Pending
EOF
done

# ============================================
# FRONTEND TRACK
# ============================================

mkdir -p frontend/stage-0 frontend/stage-1 frontend/stage-2

# Frontend track README
cat > frontend/README.md << 'EOF'
# Frontend Track Submissions

This folder contains all frontend track projects using **React and JavaScript**.

## 🎯 Projects

### Stage 0 - Coming Soon
[View →](./stage-0)

(Task description will be added here)

**Stack:** React, JavaScript, CSS
**Key Concepts:** TBA

---

### Stage 1 - Coming Soon
[View →](./stage-1)

---

### Stage 2 - Coming Soon
[View →](./stage-2)

---

## 📋 Setup Template

Each stage may have different setup instructions. Check individual stage READMEs.

```bash
cd stage-X
npm install
npm start
```
EOF

# ============================================
# FRONTEND STAGES (Placeholder)
# ============================================

for stage in stage-0 stage-1 stage-2; do
  cat > frontend/$stage/README.md << EOF
# Frontend - $stage

Coming soon...

---
**Status:** Not Started
**Last Updated:** $(date)
EOF

  cat > frontend/$stage/task.md << EOF
# $stage - Task Description

## Task Overview

(Task description will be added here)

## Requirements

- Requirement 1
- Requirement 2
- Requirement 3

## Setup

\`\`\`bash
npm install
npm start
\`\`\`

## Testing

(Testing instructions coming soon)

## Resources

(Links and resources will be added here)

---
**Status:** Pending
EOF

  cat > frontend/$stage/index.html << 'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Stage - Frontend</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <h1>Stage Submission</h1>
  <p>Coming soon...</p>
  <script src="script.js"></script>
</body>
</html>
EOF

  cat > frontend/$stage/style.css << 'EOF'
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
  padding: 20px;
}

h1 {
  color: #333;
}
EOF

  cat > frontend/$stage/script.js << 'EOF'
console.log('Frontend stage loaded');
EOF
done

# ============================================
# Final Setup
# ============================================

echo "✅ All directories and files created successfully!"
echo ""
echo "📁 Project structure:"
tree -L 3 2>/dev/null || find . -type f -o -type d | head -30
echo ""
echo "🚀 Next steps:"
echo "1. cd cohort-submissions"
echo "2. git add ."
echo "3. git commit -m 'Initial project setup'"
echo "4. git remote add origin <your-repo-url>"
echo "5. git push -u origin main"
echo ""
echo "Happy coding! 🎉"