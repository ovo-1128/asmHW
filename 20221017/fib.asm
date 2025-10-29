INCLUDE Irvine32.inc

.data
fibArray DWORD 30 DUP(0)
strl byte "輸入顯示幾個 fibonacci nemer: (<30)",0
count dword 0

.code
main PROC
	mov edx, offset strl
	call WriteString
	Call ReadDec
	mov  count, eax

	mov	 ebx,0
	mov  edx,1
	mov  fibArray, edx


	mov   eax, edx
	call  WriteDec
	call  Crlf

	mov  ecx,count
	mov  esi,4


L1:
	mov  eax, ebx
	add  eax, edx
	mov  fibArray[esi],eax
	call WriteDec
	call Crlf

	mov  ebx,edx
	mov  edx,eax
	add  esi,4
	Loop  L1
	exit 
	main endp
	end main