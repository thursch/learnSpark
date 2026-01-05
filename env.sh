# Use PySpark from venv only (avoid Homebrew Spark conflict)
unset SPARK_HOME

# Force Spark to use Homebrew Java 21 (important on macOS)
export JAVA_HOME="/usr/local/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home"
export PATH="/usr/local/opt/openjdk@21/bin:$PATH"

# Activate venv only if not already active
if [ "$VIRTUAL_ENV" != "$PWD/.venv312" ]; then
  # If another venv is active, deactivate it first
  if [ -n "$VIRTUAL_ENV" ]; then
    deactivate
  fi
  source "$PWD/.venv312/bin/activate"
fi

