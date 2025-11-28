@echo off
set BINARY_NAME=MyProgram.exe
set BUILD_DIR=build
set RELEASE_DIR=release

echo --- Cleaning up old files ---
if exist %BUILD_DIR% rmdir /s /q %BUILD_DIR%
if exist %RELEASE_DIR%\%BINARY_NAME% del %RELEASE_DIR%\%BINARY_NAME%
if exist release.zip del release.zip

echo --- 1. Building the project with CMake ---
mkdir %BUILD_DIR%
cd %BUILD_DIR%
REM Assumes you are using a generator that produces a binary directly, like MinGW Makefiles.
REM If using Visual Studio, you may need a second cmake --build call with --config Release
cmake .. -G "MinGW Makefiles"
cmake --build .
cd ..

echo --- 2. Copying output binary to release/ ---
REM Adjust the path if your binary is not directly in the build directory (e.g., build/Debug/MyProgram.exe)
copy %BUILD_DIR%\%BINARY_NAME% %RELEASE_DIR%\

echo --- 3. Creating release.zip ---
REM The 'tar' command in modern Windows 10/11 can handle zipping
tar -a -c -f release.zip %RELEASE_DIR% LICENSE README.md RELEASE_NOTES.md

echo --- Build and packaging complete! ---