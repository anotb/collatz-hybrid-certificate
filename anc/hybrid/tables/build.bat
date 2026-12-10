@echo off
call "C:\Program Files (x86)\Microsoft Visual Studio\2019\BuildTools\VC\Auxiliary\Build\vcvars64.bat" >nul
nvcc -O3 -std=c++17 -arch=sm_120 -allow-unsupported-compiler -o certified.exe certified.cu
