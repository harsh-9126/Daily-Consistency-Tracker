# Running Your Application on Tomcat

## Quick Start Commands

### 1. Build the project
```bash
# Navigate to your project directory
cd /path/to/your/project

# Build using Ant (since you have build.xml)
ant clean
ant compile
ant war
```

### 2. Deploy to Tomcat
```bash
# Copy WAR file to Tomcat webapps
cp dist/YourProjectName.war /path/to/tomcat/webapps/
```

### 3. Start Tomcat
```bash
# Windows
cd C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin
startup.bat

# Linux/Mac
cd /path/to/tomcat/bin
./startup.sh
```

### 4. Access Application
Open browser: http://localhost:8080/YourProjectName/

## Troubleshooting

### Check if Tomcat is running:
- Windows: Check Task Manager for "tomcat" process
- Linux/Mac: `ps aux | grep tomcat`
- Or visit: http://localhost:8080/

### View Tomcat logs:
```bash
# Windows
type "C:\Program Files\Apache Software Foundation\Tomcat 9.0\logs\catalina.out"

# Linux/Mac
tail -f /path/to/tomcat/logs/catalina.out
```

### Stop Tomcat:
```bash
# Windows
shutdown.bat

# Linux/Mac
./shutdown.sh
```

## Default Tomcat Ports
- HTTP: 8080
- HTTPS: 8443
- Shutdown: 8005

If port 8080 is busy, you can change it in:
`tomcat/conf/server.xml`
