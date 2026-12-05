# Node.js Setup

[Handbook documentation](../../README.md) · [Section index](../index.md)

I cover Node.js setup and npm commands here.

**Node.js Server:**

```bash
# Install Node.js
pkg install nodejs

# Create a fresh, private demo directory; never overwrite a project file.
demo_dir=$(mktemp -d "$HOME/node-demo.XXXXXXXX") &&
  (set -C; cat > "$demo_dir/server.js") << 'EOF'
const http = require('http');
const server = http.createServer((req, res) => {
  res.writeHead(200, {'Content-Type': 'text/html'});
  res.end('<h1>Hello from Termux!</h1>');
});
server.listen(8080, '127.0.0.1', () => {
  console.log('Server running at http://127.0.0.1:8080/');
});
EOF

# Run server
node "$demo_dir/server.js"

# Access from Android browser: http://127.0.0.1:8080
```

## npm (Node.js Package Manager)

```bash
# Install package globally
npm install -g package-name

# Install package locally
npm install package-name

# Install dev dependency
npm install --save-dev package-name

# Uninstall package
npm uninstall package-name

# Update packages
npm update

# List installed packages
npm list

# Check for outdated packages
npm outdated
```

---
