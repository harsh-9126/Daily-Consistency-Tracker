# Running Your Application from Kiro IDE

## Option 1: Using Tomcat Directly (Recommended)

### Step 1: Build your project
```bash
# Navigate to your project directory (if not already there)
cd /path/to/your/project

# Build using Ant
ant clean
ant compile
ant dist
```

### Step 2: Deploy to Tomcat
```bash
# Copy WAR file to Tomcat webapps
# Windows
copy dist\YourProjectName.war "C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\"

# Or use PowerShell
Copy-Item dist\YourProjectName.war "C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\"
```

### Step 3: Start Tomcat
```bash
# Windows
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin"
.\startup.bat

# Or if using bash on Windows
cd "/c/Program Files/Apache Software Foundation/Tomcat 9.0/bin"
./startup.sh
```

### Step 4: Access Application
Open browser: http://localhost:8080/YourProjectName/

### Stop Tomcat
```bash
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin"
.\shutdown.bat
```

## Option 2: Using Maven Tomcat Plugin (If you convert to Maven)

Add to pom.xml:
```xml
<build>
    <plugins>
        <plugin>
            <groupId>org.apache.tomcat.maven</groupId>
            <artifactId>tomcat7-maven-plugin</artifactId>
            <version>2.2</version>
            <configuration>
                <port>8080</port>
                <path>/</path>
            </configuration>
        </plugin>
    </plugins>
</build>
```

Then run:
```bash
mvn tomcat7:run
```

## Option 3: Quick Test with Embedded Server

For quick testing, you could use a simple embedded Tomcat setup, but your current Ant-based project is fine with Option 1.

## Viewing Logs

```bash
# View Tomcat logs in real-time
# Windows PowerShell
Get-Content "C:\Program Files\Apache Software Foundation\Tomcat 9.0\logs\catalina.out" -Wait

# Or use bash
tail -f "/c/Program Files/Apache Software Foundation/Tomcat 9.0/logs/catalina.out"
```

## Tips for Kiro IDE

1. Use the integrated terminal (Ctrl+` or View → Terminal)
2. You can open multiple terminal tabs for different tasks
3. Keep one terminal for Tomcat logs, another for building
4. Use Kiro's file explorer to quickly navigate your project
