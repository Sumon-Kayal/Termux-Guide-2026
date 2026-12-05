# Web Servers

[Handbook documentation](../../README.md) · [Section index](../index.md)

I collected local development server examples here. Review the network binding before exposing a service.

**Node.js Server:**

```bash
# Install Node.js
pkg install nodejs

# Create a fresh, private demo directory; never overwrite a project file.
demo_dir=$(mktemp -d "$HOME/web-demo.XXXXXXXX") &&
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

**Python Web Server:**

Serve only a dedicated directory containing files safe for other apps to read; do not include sensitive files or symlinks to them. Binding to loopback (`127.0.0.1`) does not prevent other Android apps from accessing this unauthenticated server.

```bash
pkg install python

# Put only files safe to share in this dedicated directory
mkdir -p ~/public-http
python -m http.server 8000 --bind 127.0.0.1 --directory ~/public-http

# Access at: http://localhost:8000
```
