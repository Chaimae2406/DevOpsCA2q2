echo ca2 bash CI cloud from Pearse
cat > .github/workflows/bash-ci.yml << 'EOF'
name: Bash CI

on:
  push:
    branches:
      - main
    paths:
      - 'hello.sh'

jobs:
  ci-bash:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Run Bash Syntax & ShellCheck Linter
        run: |
          find . -name "*.sh" -type f | while read -r script; do
            echo "Checking $script..."
            bash -n "$script"
          done
EOF

# test
# branch test
