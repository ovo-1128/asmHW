.386
.model flat,stdcall
.stack 4096
ExitProcess proto,dwExitCode:dword

INCLUDE Irvine32.inc    	

KEY  = 255
BUFMAX = 128 

.data
sPrompt  BYTE  "Enter the plain text: ",0
skey  BYTE  "Enter the key: ",0
sEncrypt BYTE  "Cipher text(±K¤å): ",0
sDecrypt BYTE  "Decrypted(¸Ñ±K):",0
buffer   BYTE   BUFMAX+1 DUP(0)
keyarrary   BYTE   BUFMAX+1 DUP(0)
bufSize  DWORD  ?
keySize  DWORD  ?



.code
main PROC
	call	InputTheString	
	call	InputTheString2
	call	TranslateBuffer	
	mov	edx,OFFSET sEncrypt	
	call	DisplayMessage
	call	TranslateBuffer  	
	mov	edx,OFFSET sDecrypt
	call	DisplayMessage
	

	exit
main ENDP

InputTheString PROC
	pushad
	mov	edx,OFFSET 	sPrompt
	call	WriteString
	mov	ecx,BUFMAX		
	mov	edx,OFFSET   buffer
	call	ReadString         	
	mov	bufSize,eax        
	call	Crlf
	popad
	ret
InputTheString ENDP

InputTheString2 PROC
	pushad
	mov	edx,OFFSET skey	
	call	WriteString
	mov	ecx,BUFMAX		
	mov	edx,OFFSET   keyarrary
	call	ReadString         	
	mov	keySize,eax        
	call	Crlf
	popad
	ret
InputTheString2 ENDP


DisplayMessage PROC

	pushad
	call	WriteString
	mov	edx,OFFSET buffer	
	call	WriteString
	call	Crlf
	call	Crlf
	popad
	ret
DisplayMessage ENDP

TranslateBuffer PROC
	pushad
	mov	ecx,bufSize		
	mov	esi,0	
	mov	edi,0
L1:
	mov al,keyarrary[edi]
	xor	buffer[esi],al
	inc	esi	
	inc edi
	cmp edi,keySize
	jne count
	mov edi,0
count:
	loop	L1
	popad
	ret
TranslateBuffer ENDP
END main