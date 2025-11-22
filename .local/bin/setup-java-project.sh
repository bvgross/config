
#!/bin/bash

# Project name (optional arg, default to MyJavaProject)
PROJECT_NAME="${1:-MyJavaProject}"

# Create project folder
mkdir -p "$PROJECT_NAME"/{src,bin}

# Create a sample package and Java file
mkdir -p "$PROJECT_NAME/src/org/example"
cat > "$PROJECT_NAME/src/org/example/Main.java" <<EOF
package org.example;

public class Main {
    public static void main(String[] args) {
        System.out.println("Hello from $PROJECT_NAME!");
    }
}
EOF

git init "$PROJECT_NAME" > /dev/null

# Optional: create a .gitignore (helpful for class file cleanup)
cat > "$PROJECT_NAME/.gitignore" <<EOF
bin/
*.class
EOF

echo "✅ Java project '$PROJECT_NAME' created!"
echo "📁 Structure:"
tree "$PROJECT_NAME"

echo -e "\n💡 Tip: compile with:"
echo "javac -d bin src/org/example/Main.java"

echo -e "\n🚀 Then run:"
echo "java -cp bin org.example.Main"
