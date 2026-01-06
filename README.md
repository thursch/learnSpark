# learnSpark — Spark Setup (Two Modes)

learning course: https://learning.oreilly.com/search/?q=author%3A%22Tathagata%20Das%22&order_by=relevance&rows=100&language=en



This project uses **two different ways to run Spark** on macOS:

✅ **Mode A: Course Mode (Homebrew Spark 3.5.2)**  
✅ **Mode B: Python Mode (PySpark 4.1.0 in a virtual environment)**

⚠️ **Important:** Do **not mix** these modes in the same terminal session.  
Homebrew Spark (3.5.2) and pip PySpark (4.1.0) are different versions, and mixing them can cause errors like:

`TypeError: 'JavaPackage' object is not callable`

---

## Mode A — Course Mode (Homebrew Spark)

Use **Mode A** when your course says things like:

- `./bin/run-example ...`
- `spark-shell`
- `spark-submit`
- Java / Scala examples

This mode uses the Homebrew Spark installation at:

`/usr/local/opt/apache-spark/libexec`

### ✅ Enable Mode A

```bash
cd ~/projects/learnSpark
source course_spark.sh

### run course examples
cd $SPARK_HOME
./bin/run-example SparkPi 10
./bin/run-example JavaWordCount RELEASE


## Mode B — Python Mode (PySpark in Virtual Environment)

Use **Mode B** when you want to run Spark from Python, e.g.:

- `import pyspark`
- `SparkSession.builder.getOrCreate()`
- Python scripts
- Jupyter notebooks

Mode B uses:

- Python venv: `./.venv312`
- Python version: **3.12**
- PySpark version: **4.1.0**
- Java: **OpenJDK 21**
- prevents conflicts by running with:
  - `unset SPARK_HOME`

### ✅ Enable Mode B

```bash
cd ~/projects/learnSpark
source env.sh


## Switching Between Modes

### ✅ Switch to Mode A (Course Mode / Homebrew Spark)

```bash
deactivate 2>/dev/null
source course_spark.sh
Then run course examples:
cd $SPARK_HOME
./bin/run-example SparkPi 10

### ✅ Switch to Mode B (Python Mode / PySpark)
cd ~/projects/learnSpark
source env.sh
Then run Python/PySpark code:
python your_script.py
