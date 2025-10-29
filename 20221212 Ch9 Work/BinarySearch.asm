TITLE  Binary Search Procedure            (BinarySearch.asm)

; Binary Search procedure

INCLUDE Irvine32.inc

.code

BinarySearch PROC USES ebx edx esi edi,
	pArray:PTR DWORD,  ; pointer to array	
	Count:DWORD,   ; array size
	searchVal:DWORD   ; search value
LOCAL first:DWORD,   ; first position
	last:DWORD,    ; last position
	mid:DWORD    ; midpoint

	mov  eax,0   ; first = 0
	mov  ebx,Count   ; last = (count - 1)
	dec  ebx
	mov  esi,ebx            ;ECX = last
	mov  edi,searchVal  ; EDI = searchVal

L1: ; while first <= last
	 mov  ebx,eax
	 cmp  ebx,esi
	jg   L5     ; exit search

	; mid = (last + first) / 2
	mov  ebx,esi
	add  ebx,eax
	shr  ebx,1
	mov ecx,ebx

	; EDX = values[mid]
	 push eax
	 push esi
	mov  eax,pArray   ; EAX points to the array
	mov  esi,ecx
	shl  esi,2    ; scale mid value by 4
	mov  edx,[eax+esi]  ; EDX = values[mid]
	pop esi
    pop eax

	; if ( EDX < searchval(EDI) )
	; first = mid + 1;
	 cmp  edx,edi
	 jge  L2
	 mov  ebx,ecx    ; first = mid + 1
	 inc  ebx
	 mov  eax,ebx
	 jmp  L4	

	; else if( EDX > searchVal(EDI) )
	; last = mid - 1;
L2: cmp  edx,edi
	jle  L3
	mov  ebx,ecx    ; last = mid - 1
	dec  ebx
	mov  esi,ebx
	jmp  L4

	; else return mid
L3: mov  ebx,ecx      ; value found
	jmp  L9      ; return (mid)

L4: jmp  L1      ; continue the loop

L5: mov  ebx,-1     ; search failed
L9: ret
BinarySearch ENDP
END