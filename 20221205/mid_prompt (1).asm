INCLUDE Irvine32.inc

.code
    showMenu PROC

    m EQU [ebp+24]
    m1 EQU [ebp+20]
    m2 EQU [ebp+16]
    m3 EQU [ebp+12]
    m4 EQU [ebp+6]

        enter 0,0
        pushad

	    mov edx, m
        call writestring
        call crlf
        mov edx, m1
        call writestring
        call crlf
        mov edx, m2
        call writestring
        call crlf
        mov edx, m3
        call writestring
        call crlf
        mov edx, m4
        call writestring
        call crlf

        popad
        leave
        ret 20
    showMenu ENDP
    END