# VemgalMart - Local Shopping Website

A comprehensive shopping website for your town featuring groceries, stationery, and more. Built with Spring Boot backend and modern frontend.

## 🌟 Features

### Customer Features
- 🛍️ Browse products by category
- 🔍 Search products
- 🛒 Shopping cart functionality
- 📱 Responsive design
- 🏪 Multiple product categories (Groceries, Stationery, etc.)

### Admin Features
- 👤 Admin dashboard
- 📦 Product management (Add, Edit, Delete)
- 🏷️ Category management
- 📋 Order tracking and management
- 📊 Inventory management

## 🛠️ Complete Installation Guide (From Scratch)

This guide will help you install everything needed to run VemgalMart on a fresh Windows system.

### 📋 Prerequisites Checklist
- [ ] Windows 10/11
- [ ] Internet connection
- [ ] Administrator privileges

---

## 🔧 Step 1: Install Java Development Kit (JDK 17)

### Download and Install Java
1. **Go to Oracle's website:**
   - Visit: https://www.oracle.com/java/technologies/javase/jdk17-archive-downloads.html
   - Or download from: https://adoptium.net/ (recommended - free)

2. **Download JDK 17:**
   - Choose "Windows x64 Installer" (.msi file)
   - File size: ~150MB

3. **Install Java:**
   - Run the downloaded .msi file
   - Follow the installation wizard
   - **Important:** Remember the installation path (usually `C:\Program Files\Java\jdk-17.x.x`)

4. **Set Environment Variables:**
   - Press `Win + R`, type `sysdm.cpl`, press Enter
   - Click "Environment Variables"
   - Under "System Variables", click "New"
   - Variable name: `JAVA_HOME`
   - Variable value: `C:\Program Files\Java\jdk-17.x.x` (your actual path)
   - Click "OK"
   - Find "Path" in System Variables, click "Edit"
   - Click "New" and add: `%JAVA_HOME%\bin`
   - Click "OK" on all dialogs

5. **Verify Installation:**
   - Open Command Prompt (cmd)
   - Type: `java -version`
   - You should see: `openjdk version "17.x.x"`

---

## 🗄️ Step 2: Install MySQL Database

### Option A: MySQL Community Server (Recommended)

1. **Download MySQL:**
   - Go to: https://dev.mysql.com/downloads/mysql/
   - Click "Download" for MySQL Community Server
   - Choose "Windows (x86, 64-bit), MSI Installer"
   - File size: ~400MB

2. **Install MySQL:**
   - Run the downloaded .msi file
   - Choose "Developer Default" installation
   - Follow the setup wizard
   - **Important:** Set a root password (remember this!)
   - Keep default port: 3306
   - Complete installation

3. **Verify Installation:**
   - Open Command Prompt
   - Type: `mysql --version`
   - You should see MySQL version info

### Option B: XAMPP (Easier Alternative)

1. **Download XAMPP:**
   - Go to: https://www.apachefriends.org/download.html
   - Download XAMPP for Windows
   - File size: ~150MB

2. **Install XAMPP:**
   - Run the installer
   - Select components: Apache, MySQL, phpMyAdmin
   - Install to default location: `C:\xampp`

3. **Start XAMPP:**
   - Open XAMPP Control Panel
   - Start "MySQL" service
   - MySQL will run on port 3306

---

## 📦 Step 3: Install Maven (Build Tool)

1. **Download Maven:**
   - Go to: https://maven.apache.org/download.cgi
   - Download "Binary zip archive" (apache-maven-3.9.x-bin.zip)
   - File size: ~10MB

2. **Extract Maven:**
   - Extract to: `C:\Program Files\Apache\maven`
   - Create the folder if it doesn't exist

3. **Set Environment Variables:**
   - Press `Win + R`, type `sysdm.cpl`, press Enter
   - Click "Environment Variables"
   - Under "System Variables", click "New"
   - Variable name: `MAVEN_HOME`
   - Variable value: `C:\Program Files\Apache\maven\apache-maven-3.9.x`
   - Click "OK"
   - Find "Path" in System Variables, click "Edit"
   - Click "New" and add: `%MAVEN_HOME%\bin`
   - Click "OK" on all dialogs

4. **Verify Installation:**
   - Open Command Prompt
   - Type: `mvn -version`
   - You should see Maven version info

---

## 🗃️ Step 4: Setup Database

### Create Database
1. **Open MySQL Command Line Client** (or MySQL Workbench)
2. **Login with your root password**
3. **Run these commands:**
   ```sql
   CREATE DATABASE vemgalmart_db;
   SHOW DATABASES;
   ```
4. **Verify database exists:**
   - You should see `vemgalmart_db` in the list

### Alternative: Using XAMPP phpMyAdmin
1. Open browser, go to: `http://localhost/phpmyadmin`
2. Click "New" in the left sidebar
3. Database name: `vemgalmart_db`
4. Click "Create"

---

## ⚙️ Step 5: Configure Application

### Update Database Password
1. **Open the file:** `vemgal-mart-backend/src/main/resources/application.properties`
2. **Find this line:**
   ```properties
   spring.datasource.password=YOUR_MYSQL_PASSWORD_HERE
   ```
3. **Replace with your actual MySQL password:**
   ```properties
   spring.datasource.password=your_actual_password
   ```

---

## 🚀 Step 6: Run the Application

### Start the Backend
1. **Open Command Prompt**
2. **Navigate to project folder:**
   ```cmd
   cd C:\Users\paree\OneDrive\Desktop\VemgalMart
   ```
3. **Start the backend:**
   - **Option A:** Double-click `start-backend.bat`
   - **Option B:** Run manually:
     ```cmd
     cd vemgal-mart-backend
     mvn spring-boot:run
     ```

4. **Wait for startup:**
   - You'll see: "Started VemgalMartApplication in X.XXX seconds"
   - Backend runs on: `http://localhost:8080`

### Start the Frontend
1. **Open File Explorer**
2. **Navigate to:** `C:\Users\paree\OneDrive\Desktop\VemgalMart`
3. **Double-click:** `index.html`
4. **Website opens in your browser**

---

## 🎯 Step 7: Verify Everything Works

### Test the Application
1. **Backend API Test:**
   - Open browser, go to: `http://localhost:8080/api/categories`
   - You should see JSON data with categories

2. **Frontend Test:**
   - Open `index.html`
   - You should see the VemgalMart homepage
   - Categories and products should load automatically

3. **Admin Dashboard:**
   - Click "Admin" button in navigation
   - Admin panel should open with tabs for Products, Categories, Orders

---

## 🔧 Troubleshooting

### Common Issues and Solutions

#### Java Issues
- **Problem:** `'java' is not recognized`
- **Solution:** Check JAVA_HOME environment variable is set correctly

#### MySQL Issues
- **Problem:** Connection refused
- **Solution:** 
  - Make sure MySQL is running
  - Check password in application.properties
  - Verify database `vemgalmart_db` exists

#### Maven Issues
- **Problem:** `'mvn' is not recognized`
- **Solution:** Check MAVEN_HOME environment variable is set correctly

#### Port Issues
- **Problem:** Port 8080 already in use
- **Solution:** 
  - Change port in `application.properties`: `server.port=8081`
  - Update frontend API URL in `index.html`

#### Database Connection Issues
- **Problem:** Database connection failed
- **Solution:**
  - Check MySQL is running
  - Verify database credentials
  - Ensure database `vemgalmart_db` exists

---

## 📁 Project Structure
```
VemgalMart/
├── vemgal-mart-backend/          # Spring Boot backend
│   ├── src/main/java/com/vemgalmart/
│   │   ├── entity/               # Database models
│   │   ├── repository/           # Data access layer
│   │   ├── service/              # Business logic
│   │   └── controller/           # REST API endpoints
│   └── src/main/resources/
│       ├── application.properties
│       └── data.sql             # Sample data
├── index.html                    # Frontend website
├── README.md                     # This documentation
├── start-backend.bat            # Windows startup script
└── start-backend.sh             # Linux/Mac startup script
```

---

## 🎮 How to Use

### For Customers
1. **Browse Products:** Use categories or search
2. **Add to Cart:** Click "Add to Cart" on products
3. **View Cart:** Check cart count in navigation
4. **Shop by Category:** Click category buttons

### For Admins
1. **Access Admin Panel:** Click "Admin" in navigation
2. **Manage Products:** Add, edit, delete products
3. **Manage Categories:** Add, edit, delete categories
4. **View Orders:** Track customer orders

---

## 📊 Sample Data Included

The application comes with pre-loaded sample data:

### Categories (6)
- Groceries (Fresh vegetables, dairy, rice, oil)
- Stationery (Pens, notebooks, pencils, geometry sets)
- Electronics (Chargers, headphones, power banks)
- Clothing (T-shirts, jeans, dresses, jackets)
- Home & Garden (Garden tools, cleaning supplies, storage)
- Books & Media (Programming books, story books, magazines)

### Products (30+)
- Realistic product names and descriptions
- Indian pricing in Rupees
- Stock quantities
- Category assignments
- Sample images

### Users
- Admin account: `admin@vemgalmart.com`
- Customer accounts for testing

---

## 🚀 Quick Start Commands

### Start Backend (Windows)
```cmd
cd C:\Users\paree\OneDrive\Desktop\VemgalMart
start-backend.bat
```

### Start Backend (Manual)
```cmd
cd C:\Users\paree\OneDrive\Desktop\VemgalMart\vemgal-mart-backend
mvn spring-boot:run
```

### Open Frontend
- Double-click `index.html` in File Explorer

---

## 📞 Support

If you encounter any issues:

1. **Check all software is installed correctly**
2. **Verify environment variables are set**
3. **Ensure MySQL is running**
4. **Check database credentials**
5. **Make sure ports 8080 and 3306 are available**

---

## 🎉 Success!

Once everything is running, you'll have:
- ✅ A fully functional shopping website
- ✅ Admin dashboard for management
- ✅ Product catalog with categories
- ✅ Shopping cart functionality
- ✅ Responsive design
- ✅ Sample data ready to use

**VemgalMart** - Your local shopping website is ready to serve your community! 🛒✨

---

*Last updated: 2024 - Complete installation guide for Windows systems*
