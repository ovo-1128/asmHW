; Reversing a String (RevStr.asm)
; This program reverses a string.

.386
.model flat,stdcall
.stack 4096
ExitProcess proto,dwExitCode:dword

include Irvine32.inc

.data
   aName dword 51 DUP (?)
   numSize dd ?
   str1 BYTE "請輸入要轉換幾個數字(<50):", 0
   str2 BYTE "請輸入:", 0
.code

main PROC

   mov edx, offset str1
   call WriteString
   call ReadDec
   mov numSize, eax


   mov  edx, OFFSET aName
   mov  ecx, 50         


   mov ecx,eax
   mov esi,0

   L1:
     mov edx, offset str2
     call WriteString
     call ReadDec
     mov ebx,eax
     push ebx
     inc esi
   Loop L1

   mov ecx,numSize
   mov esi,0
   L2:
     pop eax
     mov aName[esi],eax
     call WriteDec
     call Crlf
     inc esi
   Loop L2

   mov edx,OFFSET aName
   ;call WriteDec
   call Crlf
   exit


   main ENDP
END main