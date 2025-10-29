Include Irvine32.inc
DEC_OFFEST=3

EXTERN showMenu@0:PROC
ShowMenu EQU showMenu@0

.data
    prompt BYTE "請輸入1~4 : ",0
    prompta BYTE "1.模擬威力彩開獎號碼 : ",0
    promptb BYTE "2.計算第一個選號區號碼的總和 : ",0
    promptc BYTE "3.計算第一個選號區號碼的平均值 : ",0
    promptd BYTE "4.結束! ",0
    prompte BYTE "輸入錯誤，請輸入1~4 : ",0

    array DWORD ?,?,?,?,?
    str1 BYTE "第一個選號區號碼的總和為 : ",0
    str2 BYTE "第一個選號區號碼的平均值 : ",0
    str3 BYTE "第一個選號區號碼的總和為0，請先計算第一個選號區號碼的總和! ",0
    str4 BYTE "商為 : ",0
    str5 BYTE "餘數為 : ",0
    str6 BYTE "威力彩開獎號碼沒有開出!",0
    str7 BYTE "請先進行威力彩開獎號碼!",0

    cal BYTE "請輸入n計算(n+1):",0
    val DWORD ?
    sum DWORD 0
    quo DWORD 0
    rem DWORD 0

    promptf BYTE "威力彩第一區六個1~38號碼如下: ",0
    promptg BYTE "威力彩第二區一個1~8號碼如下: ",0


    lo DWORD 6 DUP(0)
    TAB = 9
    time DWORD 0
    num DWORD ?
    buffer1 BYTE 38 DUP(0)
    buffer2 BYTE 8 DUP(0)
    prompth BYTE "BYE BYE! ",0


    .code
    main PROC
    L1:
        mov edx, OFFSET prompt
        call writestring
        call crlf
        mov edx, OFFSET prompta
        call writestring
        call crlf
        mov edx, OFFSET promptb
        call writestring
        call crlf
        mov edx, OFFSET promptc
        call writestring
        call crlf
        mov edx, OFFSET promptd
        call writestring
        call crlf
        call readDEC
        .IF (eax<1) || (eax>4)
            mov edx, OFFSET  prompte
            call writestring
            jmp L1
        .ELSEIF (eax>=1)&&(eax<=3)
            .IF (eax == 1)
                call ClearLotNumber
                call Lot
            .ELSEIF(eax == 2)
                call SumLot
            .ELSEIF(eax == 3)
                call Averge
            .ENDIF
            call crlf
            jmp L1
        .ENDIF

        mov edx,OFFSET prompth
        call writestring

        exit
    main ENDP


    Lot PROC
        call clearbuffer1
        call randomize

        mov edx,OFFSET promptf
        call writestring
        mov esi,0
        call r38


        call clearbuffer2
        call randomize

        mov edx,OFFSET promptg
        call writestring
        mov esi,0
        call r8

        ret
    Lot ENDP

    r38 PROC
        mov ecx,6
        L2:
            mov eax,38
            call randomrange
            add eax,1
            cmp buffer1[eax],1
            jz L2
            mov buffer1[eax],1
            call WriteDec
            mov lo[esi],eax
            add esi,TYPE lo

            mov al , TAB
            call WriteChar
            loop L2

        call crlf
        ret
    r38 ENDP

    r8 PROC
        mov ecx,1
        L3:
            mov eax,8
            call randomrange
            add eax,1
            cmp buffer2[eax],1
            jz L3
            mov buffer2[eax],1
            call WriteDec

            mov al , TAB
            call WriteChar
            loop L3

        call crlf
        ret
    r8 ENDP

    clearbuffer1 PROC
        mov ecx,38
        mov edi,0

        clear:
            mov buffer1[edi],0
            inc edi
            loop clear
        ret
     clearbuffer1 ENDP

     clearbuffer2 PROC
        mov ecx,8
        mov edi,0

        clear:
            mov buffer2[edi],0
            inc edi
            loop clear
        ret
     clearbuffer2 ENDP

     ClearLotNumber PROC
        mov ecx,6
        mov edi,0

        clear1:
            mov lo[edi],0
            add edi,TYPE lo
            loop clear1
        ret
     ClearLotNumber ENDP

     SumLot PROC
        mov edi,0
        cmp lo[edi],0
        jz LA

        mov edx,OFFSET str1
        call writestring

        mov edi,0
        mov ecx, LENGTHOF lo
        mov eax,0

        LC:
            add eax, lo[edi]
            add edi, TYPE lo
            loop LC

            mov sum, eax
            call writeDEC
            call crlf
            jmp LB

        LA:
            mov edx, OFFSET str6
            call writestring
            mov edx, OFFSET str7
            call writestring

        LB:
        ret
    SumLot ENDP


    Averge PROC
        cmp sum,0
        jz LA

        mov edx,OFFSET str2
        call writestring
        mov eax,sum
        mov edx,0
        mov ebx, LENGTHOF lo
        div ebx
        mov quo,eax
        mov rem,edx

        mov edx,OFFSET str4
        call writestring
        mov eax,quo
        call writeDec

        call crlf
        jmp LB

        LA:
            mov edx,OFFSET str3
            call writestring
        LB:

        ret
    Averge ENDP
    END main