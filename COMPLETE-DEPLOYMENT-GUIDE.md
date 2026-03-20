# Complete Guide to Run Your Daily Consistency Tracker Application

This guide covers multiple ways to run your Java web application, from easiest to most advanced.

---

## 🎯 METHOD 1: Using NetBeans (EASIEST - RECOMMENDED)

This is the simplest method since your project is already configured for NetBeans.

### Prerequisites:
- NetBeans IDE installed
- Apache Tomcat installed
- MySQL database running

### Steps:

#### 1. Open Project in NetBeans
- Open NetBeans
- Go to `File` → `Open Project`
- Navigate to your project folder (DailyConsistencyTracker)
- Click `Open Project`

#### 2. Configure Tomcat Server
- Go to `Tools` → `Servers`
- Click `Add Server...`
- Select `Apache Tomcat or TomEE` → Click `Next`
- **Server Location**: Browse to your Tomcat folder
  - Example: `C:\Program Files\Apache Software Foundation\Tomcat 9.0`
  - Or: `C:\apache-tomcat-9.0.XX`
- **Username**: admin (optional)
- **Password**: admin (optional)
- Click `Finish`

#### 3. Set Server for Your Project
- Right-click your project in NetBeans
- Select `Properties`
- Go to `Run` category
- **Server**: Select the Tomcat server you just added
- **Context Path**: `/DailyConsistencyTracker` (or leave default)
- Click `OK`

#### 4. Setup Database
Make sure MySQL is running and you have:
- Database created (e.g., `daily_consistency_tracker`)
- Tables created (users, tasks, etc.)
- Connection details in your code match your MySQL setup

#### 5. Run the Application
- Right-click your project
- Select `Run` (or press `F6`)
- NetBeans will:
  - Compile your code
  - Build the WAR file
  - Deploy to Tomcat
  - Start Tomcat
  - Open browser automatically

#### 6. Access Your Application
- Browser should open automatically at: `http://localhost:8080/DailyConsistencyTracker/`
- You'll see your login page with the new CSS styling!

---

## 🎯 METHOD 2: Using IntelliJ IDEA

### Prerequisites:
- IntelliJ IDEA (Community or Ultimate)
- Apache Tomcat installed
- MySQL database running

### Steps:

#### 1. Open Project in IntelliJ
- Open IntelliJ IDEA
- `File` → `Open`
- Select your project folder
- Click `OK`

#### 2. Configure Tomcat
- `File` → `Settings` (Ctrl+Alt+S)
- Navigate to: `Build, Execution, Deployment` → `Application Servers`
- Click `+` (Add)
- Select `Tomcat Server`
- **Tomcat Home**: Browse to your Tomcat installation
  - Example: `C:\Program Files\Apache Software Foundation\Tomcat 9.0`
- Click `OK`

#### 3. Create Run Configuration
- Click `Run` → `Edit Configurations...`
- Click `+` → `Tomcat Server` → `Local`
- **Name**: `Tomcat - DailyConsistencyTracker`
- **Application server**: Select the Tomcat you added
- **HTTP port**: 8080
- **Open browser**: Check this box
- **URL**: `http://localhost:8080/DailyConsistencyTracker/`

#### 4. Configure Deployment
- In the same Run Configuration window
- Go to `Deployment` tab
- Click `+` → `Artifact...`
- If no artifact exists:
  - Go to `File` → `Project Structure` → `Artifacts`
  - Click `+` → `Web Application: Exploded` → `From Modules...`
  - Select your module → `OK`
- Back in Deployment tab:
  - Select your artifact
  - **Application context**: `/DailyConsistencyTracker`
- Click `OK`

#### 5. Add Libraries to Artifact
- `File` → `Project Structure` → `Artifacts`
- Select your web artifact
- Make sure `WEB-INF/lib` contains:
  - mysql-connector-j-9.5.jar
  - itextpdf-5.5.13.jar
  - Any other required JARs
- If missing, click `+` → `Library Files` → Add from `lib` folder

#### 6. Run the Application
- Click the green `Run` button (or Shift+F10)
- IntelliJ will deploy and start Tomcat
- Browser opens automatically

---

## 🎯 METHOD 3: Manual Deployment to Tomcat

This method works from any IDE or even without an IDE.

### Prerequisites:
- Apache Tomcat installed
- Java JDK installed
- Ant installed (or use NetBeans/IntelliJ to build)

### Steps:

#### 1. Build the WAR File

**Option A: Using NetBeans**
- Open project in NetBeans
- Right-click project → `Clean and Build`
- WAR file created at: `dist/DailyConsistencyTracker.war`

**Option B: Using Command Line (if Ant is installed)**
```bash
# Navigate to project directory
cd /path/to/DailyConsistencyTracker

# Clean and build
ant clean
ant dist
```

**Option C: Manual WAR Creation**
- Create a folder structure:
  ```
  DailyConsistencyTracker/
  ├── WEB-INF/
  │   ├── web.xml
  │   ├── classes/ (compiled .class files)
  │   └── lib/ (JAR files)
  ├── CSS/
  ├── JSP/
  └── index.jsp
  ```
- Zip this folder and rename to `DailyConsistencyTracker.war`

#### 2. Deploy to Tomcat

**Option A: Copy to webapps folder**
```bash
# Windows
copy dist\DailyConsistencyTracker.war "C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\"

# Linux/Mac
cp dist/DailyConsistencyTracker.war /path/to/tomcat/webapps/
```

**Option B: Use Tomcat Manager (if enabled)**
- Go to `http://localhost:8080/manager/html`
- Login with Tomcat credentials
- Scroll to "WAR file to deploy"
- Choose your WAR file
- Click `Deploy`

#### 3. Start Tomcat

**Windows:**
```bash
# Navigate to Tomcat bin folder
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin"

# Start Tomcat
startup.bat

# Or double-click startup.bat in File Explorer
```

**Linux/Mac:**
```bash
cd /path/to/tomcat/bin
./startup.sh
```

#### 4. Verify Deployment
- Wait 10-20 seconds for deployment
- Check Tomcat logs:
  ```bash
  # Windows
  type "C:\Program Files\Apache Software Foundation\Tomcat 9.0\logs\catalina.out"
  
  # Linux/Mac
  tail -f /path/to/tomcat/logs/catalina.out
  ```
- Look for: "Deployment of web application archive ... has finished"

#### 5. Access Application
- Open browser: `http://localhost:8080/DailyConsistencyTracker/`

#### 6. Stop Tomcat (when done)
```bash
# Windows
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin"
shutdown.bat

# Linux/Mac
cd /path/to/tomcat/bin
./shutdown.sh
```

---

## 🎯 METHOD 4: Using Eclipse IDE

### Steps:

#### 1. Import Project
- Open Eclipse
- `File` → `Import` → `Existing Projects into Workspace`
- Select your project folder
- Click `Finish`

#### 2. Add Tomcat Server
- `Window` → `Preferences` → `Server` → `Runtime Environments`
- Click `Add...`
- Select `Apache Tomcat v9.0` → `Next`
- Browse to Tomcat installation directory
- Click `Finish`

#### 3. Create Server Instance
- Go to `Servers` view (bottom panel)
- Right-click → `New` → `Server`
- Select `Tomcat v9.0 Server`
- Click `Next`
- Add your project to configured projects
- Click `Finish`

#### 4. Run
- Right-click your project → `Run As` → `Run on Server`
- Select Tomcat server
- Click `Finish`

---

## 🎯 METHOD 5: Using VS Code (with Extensions)

### Prerequisites:
- VS Code installed
- Extensions: "Tomcat for Java", "Java Extension Pack"

### Steps:

#### 1. Install Extensions
- Open VS Code
- Go to Extensions (Ctrl+Shift+X)
- Install:
  - "Extension Pack for Java" by Microsoft
  - "Tomcat for Java" by Wei Shen

#### 2. Add Tomcat Server
- Open Command Palette (Ctrl+Shift+P)
- Type: "Tomcat: Add Tomcat Server"
- Browse to Tomcat installation folder

#### 3. Build Project
```bash
# In VS Code terminal
ant clean
ant dist
```

#### 4. Deploy and Run
- Right-click WAR file in Explorer
- Select "Run on Tomcat Server"

---

## 🔧 TROUBLESHOOTING

### Problem 1: Port 8080 Already in Use

**Solution:**
```bash
# Windows - Find and kill process
netstat -ano | findstr :8080
taskkill /PID <PID_NUMBER> /F

# Linux/Mac
lsof -i :8080
kill -9 <PID_NUMBER>
```

Or change Tomcat port:
- Edit: `tomcat/conf/server.xml`
- Find: `<Connector port="8080"`
- Change to: `<Connector port="8081"`

### Problem 2: Database Connection Error

**Check:**
1. MySQL is running
2. Database exists
3. Connection details in your code:
   ```java
   String url = "jdbc:mysql://localhost:3306/your_database_name";
   String username = "root";
   String password = "your_password";
   ```
4. MySQL connector JAR is in `WEB-INF/lib`

### Problem 3: 404 Error - Application Not Found

**Solutions:**
- Wait 30 seconds after deployment
- Check Tomcat logs for errors
- Verify WAR file is in `webapps` folder
- Check application context path matches URL
- Restart Tomcat

### Problem 4: CSS Not Loading

**Check:**
1. CSS files are in `web/CSS/` folder
2. JSP files have correct CSS links:
   ```jsp
   <link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/login.css">
   ```
3. Clear browser cache (Ctrl+Shift+Delete)
4. Check browser console for 404 errors

### Problem 5: Tomcat Won't Start

**Solutions:**
1. Check if Java is installed: `java -version`
2. Set JAVA_HOME environment variable
3. Check Tomcat logs for errors
4. Verify Tomcat installation is not corrupted
5. Try reinstalling Tomcat

---

## 📋 QUICK CHECKLIST

Before running, make sure you have:

- [ ] Java JDK installed (version 8 or higher)
- [ ] Apache Tomcat installed (version 8.5 or higher)
- [ ] MySQL installed and running
- [ ] Database created with required tables
- [ ] MySQL connector JAR in project lib folder
- [ ] Project compiled without errors
- [ ] WAR file generated (if manual deployment)
- [ ] Tomcat port 8080 is available
- [ ] Firewall allows connections to port 8080

---

## 🎨 VIEWING YOUR STYLED APPLICATION

Once running, you should see:

1. **Login Page** (`/JSP/login.jsp`):
   - Purple gradient background
   - Centered white card with form
   - Clean input fields
   - Styled button

2. **Dashboard** (`/JSP/dashboard.jsp`):
   - White header card with navigation
   - Task sections in separate cards
   - Color-coded action buttons (green=start, blue=complete, red=delete)

3. **Add Task** (`/JSP/addTask.jsp`):
   - Centered form card
   - Clean input fields and dropdowns

4. **Analytics** (`/JSP/analytics.jsp`):
   - Clean table with statistics
   - Styled download button

---

## 💡 RECOMMENDED APPROACH

**For Beginners**: Use METHOD 1 (NetBeans) - It's the easiest and your project is already configured for it.

**For IntelliJ Users**: Use METHOD 2 (IntelliJ IDEA)

**For Quick Testing**: Use METHOD 3 (Manual Deployment)

**For Production**: Build WAR file and deploy to production Tomcat server

---

## 📞 NEED MORE HELP?

If you're still having issues, let me know:
1. Which method you're trying
2. What error message you're seeing
3. Which IDE you prefer to use

I'll help you debug the specific issue!
