# Python Virtual Environments

[Handbook documentation](../../README.md) · [Section index](../index.md)

I recommend isolating Python project dependencies. Native packages may need Termux-specific installation steps.

```bash
# Install Python and pip
pkg install python python-pip

# Create virtual environment
pip install virtualenv
virtualenv myenv
source myenv/bin/activate

# Install common packages
pip install requests flask

# Create requirements file
(set -C; pip freeze > requirements.txt)  # refuses to overwrite an existing file

# Deactivate environment
deactivate
```

## Native scientific packages

Standard Linux PyPI wheels may not work on Android. Install Termux-built NumPy with `pkg install python-numpy`; check availability of `python-pandas` and `python-matplotlib` separately. Create a separate environment with `python -m venv --system-site-packages science-env` to access installed system packages; this intentionally reduces isolation. Activate it and test `python -c 'import numpy; print(numpy.__version__)'`. Avoid upgrading system-provided native libraries through pip. See [Termux NumPy package](https://github.com/termux/termux-packages/tree/master/packages/python-numpy).
