@echo off

call:assemble d_draw
call:assemble d_draw16
call:assemble d_parta
call:assemble d_polysa
call:assemble d_scana
call:assemble d_spr8
call:assemble d_varsa
call:assemble math
call:assemble r_aclipa
call:assemble r_aliasa
call:assemble r_drawa
call:assemble r_edgea
call:assemble r_varsa
call:assemble snd_mixa
call:assemble surf16
call:assemble surf8
call:assemble sys_wina
call:assemble worlda

REM Looks like we don't need to use these for Windows
REM call:assemble dosasm.s
REM call:assemble sys_dosa.s
REM call:assemble d_copy.s

GOTO:EOF

:assemble
SETLOCAL

set NAME=%1

set SRC=%NAME%.s
set SPP=.\Release\%NAME%.spp
set ASM=.\Release\%NAME%.asm
set OBJ=.\Release\%NAME%.obj

CL.exe /nologo /EP > %SPP% %SRC%

REM Convert GNU Assembly (GAS) to 32-bit MASM
.\gas2masm\debug\gas2masm.exe < %SPP% > %ASM%

ML.exe /nologo /quiet /c /Cp /coff /Fo%OBJ% /Zm /Zi %ASM%

del %SPP%

GOTO:EOF
