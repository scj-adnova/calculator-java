#!/bin/sh
set -e
MAVEN_PROJECTBASEDIR="${MAVEN_BASEDIR:-$(cd "$(dirname "$0")" && pwd)}"
MAVEN_HOME="$MAVEN_PROJECTBASEDIR/.mvn/wrapper"
MAVEN_WRAPPER_JAR="$MAVEN_HOME/maven-wrapper.jar"
MAVEN_WRAPPER_PROPERTIES="$MAVEN_HOME/maven-wrapper.properties"
DISTRIBUTION_URL=$(grep distributionUrl "$MAVEN_WRAPPER_PROPERTIES" | sed 's/.*=\(.*\)/\1/')
MAVEN_USER_HOME="${MAVEN_USER_HOME:-$HOME/.m2}"
MAVEN_DIST_DIR="$MAVEN_USER_HOME/wrapper/dists"
DISTRIBUTION_BASENAME=$(basename "$DISTRIBUTION_URL")
DISTRIBUTION_ID="${DISTRIBUTION_BASENAME%.zip}"
DISTRIBUTION_DIR="$MAVEN_DIST_DIR/$DISTRIBUTION_ID"
MVN_EXECUTABLE="$DISTRIBUTION_DIR/bin/mvn"

if [ ! -x "$MVN_EXECUTABLE" ]; then
  echo "Downloading Maven $DISTRIBUTION_ID..."
  mkdir -p "$DISTRIBUTION_DIR"
  TMP_FILE="$DISTRIBUTION_DIR/$DISTRIBUTION_BASENAME.tmp"
  if command -v curl > /dev/null; then
    curl -fsSL -o "$TMP_FILE" "$DISTRIBUTION_URL"
  elif command -v wget > /dev/null; then
    wget -q -O "$TMP_FILE" "$DISTRIBUTION_URL"
  else
    echo "Error: neither curl nor wget found." >&2; exit 1
  fi
  unzip -q "$TMP_FILE" -d "$DISTRIBUTION_DIR.tmp"
  mv "$DISTRIBUTION_DIR.tmp/$DISTRIBUTION_ID" "$DISTRIBUTION_DIR"
  rm -rf "$DISTRIBUTION_DIR.tmp" "$TMP_FILE"
  echo "Maven downloaded."
fi

exec "$MVN_EXECUTABLE" "$@"
