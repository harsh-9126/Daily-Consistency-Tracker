# Running Your Application on Tomcat with IntelliJ IDEA

## Step 1: Configure Tomcat in IntelliJ

1. **Add Tomcat Server**:
   - Go to `File` → `Settings` (or `Ctrl+Alt+S`)
   - Navigate to `Build, Execution, Deployment` → `Application Servers`
   - Click `+` (Add) → Select `Tomcat Server`
   - Browse to your Tomcat installation directory (e.g., `C:\Program Files\Apache Software Foundation\Tomcat 9.0`)
   - Click `OK`

## Step 2: Create Run Configuration

1. **Open Run/Debug Configurations**:
   - Click `Run` → `Edit Configurations...` (or click the dropdown next to Run button)
   - Click `+` (Add New Configuration) → Select `Tomcat Server` → `Local`

2. **Configure Server Tab**:
   - Name: `Tomcat 9` (or whatever you prefer)
   - Application server: Select the Tomcat you added
   - Open browser: Check this and set URL to `http://localhost:8080/`
   - HTTP port: `8080` (default)

3. **Configure Deployment Tab**:
   - Click `+` → `Artifact...`
   - Select `YourProjectName:war exploded` (or create if not exists)
   - Application context: `/YourProjectName` (or just `/`)
   - Click `OK`

## Step 3: Build Artifacts (if needed)

1. **Create Web Artifact** (if not exists):
   - Go to `File` → `Project Structure` → `Artifacts`
   - Click `+` → `Web Application: Exploded` → `From Modules...`
   - Select your module → Click `OK`
   - Make sure `WEB-INF/lib` contains all required JARs (MySQL connector, iText, etc.)

2. **Build the Artifact**:
   - Go to `Build` → `Build Artifacts...`
   - Select your artifact → `Build`

## Step 4: Run the Application

1. **Start Tomcat**:
   - Click the `Run` button (green play icon) or press `Shift+F10`
   - Or click `Debug` button for debug mode

2. **Access Your Application**:
   - Browser should open automatically
   - Or manually go to: `http://localhost:8080/YourProjectName/`

## Quick Tips

### Hot Reload (Update without restart):
- `Run` → `Debugging Actions` → `Reload Changed Classes`
- Or: `Ctrl+F10` → `Update classes and resources`

### View Tomcat Logs:
- Check the `Run` tab at the bottom of IntelliJ
- Logs appear in real-time

### Stop Server:
- Click the red square `Stop` button
- Or press `Ctrl+F2`

## Troubleshooting

### Port Already in Use:
- Change port in Run Configuration → Server tab → HTTP port
- Or kill process using port 8080:
  ```bash
  # Windows
  netstat -ano | findstr :8080
  taskkill /PID <PID> /F
  
  # Linux/Mac
  lsof -i :8080
  kill -9 <PID>
  ```

### Libraries Not Found:
- Go to `File` → `Project Structure` → `Artifacts`
- Make sure all JARs from `lib` folder are in `WEB-INF/lib`
- Click `+` → `Library Files` to add missing libraries

### Database Connection Issues:
- Make sure MySQL is running
- Check connection string in your code
- Verify MySQL connector JAR is in `WEB-INF/lib`

## Alternative: Using Maven/Gradle (Recommended for IntelliJ)

If you want better IntelliJ integration, consider converting to Maven:

1. Right-click project → `Add Framework Support` → `Maven`
2. Add dependencies in `pom.xml`:
```xml
<dependencies>
    <dependency>
        <groupId>mysql</groupId>
        <artifactId>mysql-connector-java</artifactId>
        <version>9.5.0</version>
    </dependency>
    <dependency>
        <groupId>com.itextpdf</groupId>
        <artifactId>itextpdf</artifactId>
        <version>5.5.13</version>
    </dependency>
    <dependency>
        <groupId>javax.servlet</groupId>
        <artifactId>javax.servlet-api</artifactId>
        <version>4.0.1</version>
        <scope>provided</scope>
    </dependency>
</dependencies>
```

Then use Maven Tomcat plugin or standard IntelliJ Tomcat configuration.
