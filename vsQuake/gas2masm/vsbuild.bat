@echo off
setlocal
cd /D "%~dp0"

rmdir /s /q .\debug
mkdir debug

call cl ^
    gas2masm.c ^
    /Z7 /Od ^
    /Fe".\\debug\\" ^
    /Fo".\\debug\\" ^
    /MT
