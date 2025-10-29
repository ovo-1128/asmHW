; Reversing a String (RevStr.asm)
; This program reverses a string.

.386
.model flat,stdcall
.stack 4096
ExitProcess proto,dwExitCode:dword

include Irvine32.inc

.data
   aName BYTE 51 DUP (?)
   nameSize dd ?
   str1 BYTE "請輸入一段文字(<50):", 0

.code

main PROC

   mov edx, offset str1
   call WriteString

   mov  edx, OFFSET aName
   mov  ecx, 50         
   call ReadString
   mov nameSize, eax

   mov ecx,nameSize
   mov esi,0
   L1: movzx eax,aName[esi]
     push eax
     inc esi
   Loop L1
   mov ecx,nameSize
   mov esi,0
   L2: pop eax
     mov aName[esi],al
     inc esi
   Loop L2
   mov edx,OFFSET aName
   call Writestring
   call Crlf
   exit
   main ENDP
END main