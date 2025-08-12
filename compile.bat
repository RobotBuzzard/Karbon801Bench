@echo off
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat"
echo.
echo Compiling Karbon 801 Benchmark...
cl /O2 /arch:AVX2 /EHsc /Fe:Karbon801Benchmark.exe karbon801-benchmark\karbon801_simple.cpp user32.lib gdi32.lib psapi.lib
if %errorlevel% equ 0 (
    echo.
    echo BUILD SUCCESSFUL!
    echo Executable created: Karbon801Benchmark.exe
) else (
    echo.
    echo Build failed. Trying simpler test...
    cl test_compiler.cpp
)