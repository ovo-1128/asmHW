Include Irvine32.inc

.data
    prompta BYTE "輸入第一數: ",0
    promptb BYTE "輸入第二數: ",0
    promptc BYTE "答案為: ",0
	promptd byte "CF = ",0
    number1 byte ? 
    number2 byte ?
    sum byte  ?

	CF BYTE ?
	AF BYTE ?

.code
main PROC
   
    mov	sum,0
	
	call	InputTheString	
	call	InputTheString2		

	mov	al, number1
	sub	al, number2
	mov sum, al
	LAHF
	and ah, 00010000b
	MOV AF,Ah

	and al, 0Fh

	
	.if (al>9) ||(AF==16)
		sub sum,6h
		MOV AF, 1
	.else 
		MOV AF, 0
	.Endif
	
	
	mov	al, number1
	sub	al, number2
	LAHF
	and ah, 00000001b
	MOV CF,Ah
	and al, 0F0h

	shr al, 4

	.if (al>9FH) ||(CF==1)
		sub sum,60h
		MOV CF, 1
	.else 
		MOV CF, 0
	.Endif

	.if (sum>=160)
	sub sum,160
	mov cf,1
	.endif

	call display
	exit
main ENDP

Display PROC
    mov edx,OFFSET  promptc
    call WriteString
	mov eax, 0
    mov al,sum
    call  WriteHEX			
    call  crlf
	mov edx,OFFSET  promptd
    call WriteString
	mov al,cf 
	call writedec
    ret
Display ENDP

InputTheString PROC
	mov	edx,OFFSET 	prompta
	call	WriteString
	call	ReadHEX
    mov number1,al 
	call	Crlf
	ret
InputTheString ENDP

InputTheString2 PROC
	mov	edx,OFFSET 	promptb
	call	WriteString
	call	ReadHEX  
    mov number2,al
	call	Crlf
	ret
InputTheString2 ENDP

END main