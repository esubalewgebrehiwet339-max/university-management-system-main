# 🎓 University Management System - Setup Guide

This guide will help you set up the University Management System on your local machine.

---

## 📋 Prerequisites

Before you begin, ensure you have installed:

| Requirement | Version | Download |
|-------------|---------|----------|
| Node.js | v18+ | [nodejs.org](https://nodejs.org) |
| PostgreSQL | v14+ | [postgresql.org](https://www.postgresql.org/download/) |
| npm | Latest | (Comes with Node.js) |

---

## 🚀 Step-by-Step Installation

### Step 1: Clone the Repository

```
bash
# Open terminal and run:
git clone https://github.com/ibrahimsaleh8/university-management-system.git
cd university-management-system-main
```

### Step 2: Install Dependencies

```
bash
# Install all required packages
npm install
```

### Step 3: Configure Environment Variables

Create a new file named `.env` in the root directory and add the following:

```
env
# ===========================================
# DATABASE CONFIGURATION
# ===========================================
DATABASE_URL="postgresql://postgres:password@localhost:5432/university_db"

# ===========================================
# AUTHENTICATION
# ===========================================
JWT_SECRET="your-super-secret-jwt-key-change-this-in-production"

# ===========================================
# CLOUDINARY (File Uploads)
# ===========================================
NEXT_PUBLIC_CLOUDINARY_CLOUD_NAME="your-cloud-name"
CLOUDINARY_API_KEY="your-api-key"
CLOUDINARY_API_SECRET="your-api-secret"

# ===========================================
# EMAIL CONFIGURATION (Nodemailer)
# ===========================================
NODMAILER_EMAIL_USER="your-email@gmail.com"
NODMAILER_EMAIL_PASS="your-app-password"

# ===========================================
# APPLICATION URL
# ===========================================
NEXT_PUBLIC_MAIN_DOMAIN="http://localhost:3000"
```

**Important:** Replace the placeholder values with your actual credentials:

- **PostgreSQL:** Replace `postgres:password` with your PostgreSQL username and password
- **JWT Secret:** Generate a secure random string
- **Cloudinary:** Sign up at [cloudinary.com](https://cloudinary.com) for free account
- **Email:** Use Gmail app password (not your regular password)

### Step 4: Set Up Database

```
bash
# Generate Prisma Client
npx prisma generate

# Push schema to database
npx prisma db push

# (Optional) View database in Prisma Studio
# npx prisma studio
```

### Step 5: Run the Application

```
bash
# Start development server
npm run dev
```

### Step 6: Access the Application

Open your browser and navigate to:
```
http://localhost:3000
```

---

## 🔑 Login Credentials

Use these test accounts to explore the system:

| Role    | Email                        | Password                      |
|---------|------------------------------|-------------------------------|
| Admin   | ebrihm576@gmail.com          | 12345678                     |
| Teacher | xalyrubeco@mailinator.com   | xalyrubeco@mailinator.com   |
| Student | gulaxejic@mailinator.com     | gulaxejic@mailinator.com    |

---

## 🎯 First-Time Setup (Admin)

After logging in as Admin, follow this order:

1. ✅ **Create Departments** 
   - Go to: Dashboard → Departments → Add Department
   
2. ✅ **Create Academic Years**
   - Go to: Dashboard → Students → Academic Years
   
3. ✅ **Create Semesters**
   - Go to: Dashboard → Semesters → Add Semester
   
4. ✅ **Create Main Courses**
   - Go to: Dashboard → Courses → Add Course
   
5. ✅ **Add Teachers**
   - Go to: Dashboard → Teachers → Add Teacher
   
6. ✅ **Add Students**
   - Go to: Dashboard → Students → Add Student
   
7. ✅ **Create Course Offerings**
   - Go to: Dashboard → Courses → Course Offerings → Add Offering
   
8. ✅ **Set Course Schedules**
   - Go to: Dashboard → Courses → Course Schedules

---

## 🛠️ Common Issues & Solutions

### Issue: "Cannot connect to database"
**Solution:** 
- Make sure PostgreSQL is running
- Check your DATABASE_URL in .env
- Verify username/password is correct

### Issue: "Module not found"
**Solution:**
```
bash
# Delete node_modules and reinstall
rm -rf node_modules package-lock.json
npm install
```

### Issue: "Cloudinary error"
**Solution:**
- Check your Cloudinary credentials in .env
- Verify API key and secret are correct

---

## 📦 Available Scripts

```
bash
npm run dev      # Start development server
npm run build    # Build for production
npm run start    # Start production server
npm run lint     # Run ESLint
```

---

## 📚 Next Steps

Once the project is running, you can:

1. **Explore the demo** - Use the test credentials above
2. **Add your own data** - Follow the First-Time Setup order
3. **Customize the UI** - Modify components in `/src/components/`
4. **Add new features** - Extend the API in `/src/app/api/`

---

Need help? Feel free to ask specific questions!
