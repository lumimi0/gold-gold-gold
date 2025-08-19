#!/bin/bash

echo "Setting up development environment..."

# Backend Setup
echo "Setting up Backend..."
if [ -d "backend" ]; then
    cd backend
    # Download Gradle dependencies
    ./gradlew dependencies --no-daemon
    cd ..
    echo "Backend dependencies installed"
fi

# Frontend Setup
echo "Setting up Frontend..."
if [ -d "frontend" ]; then
    cd frontend
    # Install npm dependencies
    npm install
    cd ..
    echo "Frontend dependencies installed"
fi

# Create Prettier config if it doesn't exist
if [ ! -f ".prettierrc" ]; then
    echo "Creating Prettier config..."
    cat > .prettierrc << EOF
{
  "semi": true,
  "trailingComma": "es5",
  "singleQuote": true,
  "printWidth": 80,
  "tabWidth": 2,
  "useTabs": false
}
EOF
    echo "Prettier config created"
fi

# Create ESLint config for frontend if it doesn't exist
if [ -d "frontend" ] && [ ! -f "frontend/.eslintrc.json" ]; then
    echo "Creating ESLint config..."
    cat > frontend/.eslintrc.json << EOF
{
  "env": {
    "browser": true,
    "es2021": true,
    "node": true
  },
  "extends": [
    "eslint:recommended"
  ],
  "parserOptions": {
    "ecmaVersion": "latest",
    "sourceType": "module"
  },
  "rules": {
    "no-unused-vars": "warn",
    "no-console": "off"
  }
}
EOF
    echo "ESLint config created"
fi

# Set up git hooks
if [ -d ".git" ]; then
    echo "Setting up Git hooks..."
    # Pre-commit hook für Formatting
    cat > .git/hooks/pre-commit << 'EOF'
#!/bin/sh
# Format code before commit
if [ -d "frontend" ]; then
    cd frontend && npm run format 2>/dev/null || true
    cd ..
fi
EOF
    chmod +x .git/hooks/pre-commit
    echo "Git hooks configured"
fi

echo ""
echo "Development environment ready!"
echo ""
echo "Quick commands:"
echo "  Backend: cd backend && mvn spring-boot:run"
echo "  Frontend: cd frontend && npm run dev"
echo "  Database: Already running on port 5432"
echo ""
echo "Ports:"
echo "  Frontend: http://localhost:3000"
echo "  Backend:  http://localhost:8080"
echo "  Database: localhost:5432"
echo ""