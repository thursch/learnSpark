#!/usr/bin/env bash
# Course Spark mode: Homebrew Spark + Java 21
# Usage: source course_spark.sh

# Use Homebrew Spark installation directory
export SPARK_HOME="/usr/local/opt/apache-spark/libexec"
export PATH="$SPARK_HOME/bin:$PATH"

# Force Java 21 (Homebrew)
export JAVA_HOME="/usr/local/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home"
export PATH="/usr/local/opt/openjdk@21/bin:$PATH"

echo "✅ Course mode enabled"
echo "   SPARK_HOME=$SPARK_HOME"
echo "   JAVA_HOME=$JAVA_HOME"
echo "   Spark version: $(spark-submit --version 2>&1 | head -n 1)"
echo ""
echo "Example:"
echo "  cd \$SPARK_HOME"
echo "  ./bin/run-example SparkPi 10"

