#!/bin/bash
BINARY_NAME="MyProgram"
BUILD_DIR="build"
RELEASE_DIR="release"
ZIP_FILE="release.tar.gz"

echo "--- Cleaning up old files ---"
rm -rf $BUILD_DIR
rm -f $RELEASE_DIR/$BINARY_NAME
rm -f $ZIP_FILE

echo "--- 1. Building the project with CMake ---"
mkdir $BUILD_DIR
cd $BUILD_DIR
# Configure the build (using default makefiles)
cmake ..
# Compile the project
cmake --build .
cd ..

echo "--- 2. Copying output binary to release/ ---"
# Adjust the path if your binary is not directly in the build directory (e.g., build/src/MyProgram)
cp $BUILD_DIR/$BINARY_NAME $RELEASE_DIR/

echo "--- 3. Creating release.tar.gz ---"
# Create the compressed tar archive from the necessary files
tar -czf $ZIP_FILE $RELEASE_DIR LICENSE README.md RELEASE_NOTES.md

echo "--- Build and packaging complete! ---"