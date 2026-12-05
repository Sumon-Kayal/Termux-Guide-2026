# Python Virtual Environments

[Handbook documentation](../../README.md) · [Section index](../index.md)

I recommend isolating Python project dependencies. Native packages may need Termux-specific installation steps.

```bash
# Create virtual environment
pip install virtualenv
virtualenv myenv
source myenv/bin/activate

# Install common packages
pip install numpy pandas matplotlib requests flask

# Create requirements file
pip freeze > requirements.txt

# Deactivate environment
deactivate
```
