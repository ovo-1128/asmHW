TITLE Drunkard's Walk (Walk.asm)

; Drunkard's walk program. The professor starts at
; coordinates 25,25 and wanders around the immediate area.

INCLUDE Irvine32.inc
INCLUDE Macros.inc

	WalkMax = 9
	StartX = 50
	StartY = 13

	DrunkardWalk STRUCT
	path COORD WalkMax DUP(<0,0>)
	pathsUsed WORD 0
	DrunkardWalk ENDS

	DisplayPosition PROTO currX:WORD, currY:WORD

.data
	aWalk DrunkardWalk <>

.code
	main PROC
		mov esi,OFFSET aWalk
		call TakeDrunkenWalk
		exit
	main ENDP

;-------------------------------------------------------
TakeDrunkenWalk PROC
LOCAL currX:WORD, currY:WORD
;
; Take a walk in random directions (north, south, east,
; west).
; Receives: ESI points to a DrunkardWalk structure
; Returns:  the structure is initialized with random values
;-------------------------------------------------------
	pushad

; Use the OFFSET operator to obtain the address of
; path, the array of COORD objects, and copy it to EDI.
	mov edi,esi
	add edi,OFFSET DrunkardWalk.path
	mov ecx,WalkMax ; loop counter
	mov currX,StartX ; current X-location
	mov currY,StartY ; current Y-location
	mov edx,0
Again:
; Insert current location in array.
	mov ax,currX
	mov (COORD PTR [edi]).X,ax
	mov ax,currY
	mov (COORD PTR [edi]).Y,ax
	
;INVOKE DisplayPosition, currX, currY
	mGotoxy BYTE PTR currX, BYTE PTR CurrY
	add edx,1
	mov eax, edx
	call WriteDec
	
	mov  eax,4 ; choose a direction (0-3)
	call  RandomRange
	
.IF eax == 0 ; North
	 dec currY
.ELSEIF eax == 1 ; South
	 inc currY
.ELSEIF eax == 2 ; West
	 dec currX
.ELSE ; East (EAX = 3)
	 inc currX
.ENDIF

	add edi,TYPE COORD ; point to next COORD
	loop Again
	
Finish:
	mov (DrunkardWalk PTR [esi]).pathsUsed, WalkMax
	popad
	ret
TakeDrunkenWalk ENDP

;-------------------------------------------------------
DisplayPosition PROC currX:WORD, currY:WORD
; Display the current X and Y positions.
;-------------------------------------------------------
.data
	commaStr BYTE ",",0
.code
	pushad
	movzx eax,currX ; current X position
	call WriteDec
	mov edx,OFFSET commaStr ; "," string
	call WriteString
	movzx eax,currY ; current Y position
	call WriteDec
	call Crlf
	popad
	ret
DisplayPosition ENDP
END main