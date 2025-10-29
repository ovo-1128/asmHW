.386
.model flat,stdcall
.stack 4096
Include Irvine32.inc

.data
    prompta BYTE "輸入第一數: ",0
    promptb BYTE "輸入第二數: ",0
    promptc BYTE "輸出GCD為: ",0

    number1 DWORD ? 
    number2 DWORD ?
    answer DWORD  ?

.code
main PROC
mov ecx,5
L3:
    call	InputTheString	
	call	InputTheString2		

    mov   edx,OFFSET promptc
    call  GCDMethod		

		
    call  Display	
    Loop L3
    main ENDP

GCDMethod PROC			

    mov  eax, number1
    mov  ebx, number2
    cmp  eax, ebx			
    JAE  L1				
    mov  number2, eax				
    mov  number1, ebx

L1:
    mov  eax, number1			
    mov  ebx, number2
    mov  edx, 0				
    div  ebx				
    cmp  edx, 0				
    JE   L2				
    mov  eax, number2				
    mov  number1, eax				
    mov  number2, edx				
    jmp	 L1

L2:
    mov answer,ebx
    ret
GCDMethod  ENDP


Display PROC
    mov edx,OFFSET  promptc
    call WriteString

    mov eax,answer
    call  WriteDec			
    call  crlf
    ret
Display ENDP



InputTheString PROC
	mov	edx,OFFSET 	prompta
	call	WriteString
	call	ReadInt
    mov number1,eax 
    .if sign?
    neg number1
    .endif
	call	Crlf
	ret
InputTheString ENDP

InputTheString2 PROC
	mov	edx,OFFSET 	promptb
	call	WriteString
	call	ReadInt  
    mov number2,eax 
     .if sign?
    neg number2
    .endif
	call	Crlf
	ret
InputTheString2 ENDP

END  main