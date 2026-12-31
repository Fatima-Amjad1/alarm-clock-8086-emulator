.model small
.stack 100h

.data
label1 db 0Dh, 0Ah, 'Digital Clock - HH:MM:SS', '$'
setPrompt db 0Dh, 0Ah, 'Press any key to set alarm...', '$'
alarmHourMsg db 0Dh, 0Ah, 'Enter alarm hour (00-23): $'
alarmMinMsg  db 0Dh, 0Ah, 'Enter alarm minute (00-59): $'
alarmSetMsg  db 0Dh, 0Ah, 'Alarm set successfully!', 0Dh, 0Ah, '$'

alarmRingMsg db 0Dh, 0Ah
             db '============================', 0Dh, 0Ah
             db '*** WAKE UP HANNAH ?? !!! ***', 0Dh, 0Ah
             db '============================', 0Dh, 0Ah
             db '$'

timeStr db '00:00:00$'
alarmHour db ?
alarmMin  db ?
alarmSet  db 0
alarmTriggered db 0

.code
start:
    mov ax, @data
    mov ds, ax

    ; Show label
    mov ah, 9
    mov dx, offset label1
    int 21h

main_loop:
    call show_time

    ; Check key without blocking
    mov ah, 1
    int 16h
    jz check_alarm ; No key, skip input

    ; Key pressed, consume it
    mov ah, 0
    int 16h

    ; Ask for alarm hour
    mov ah, 9
    mov dx, offset setPrompt
    int 21h

    mov ah, 9
    mov dx, offset alarmHourMsg
    int 21h
    call read_two_digit
    mov alarmHour, al

    mov ah, 9
    mov dx, offset alarmMinMsg
    int 21h
    call read_two_digit
    mov alarmMin, al

    mov alarmSet, 1

    mov ah, 9
    mov dx, offset alarmSetMsg
    int 21h

check_alarm:
    ; Check alarm
    cmp alarmSet, 1
    jne skip_alarm_check
    cmp alarmTriggered, 1
    je skip_alarm_check

    mov ah, 2Ch
    int 21h         ; get time again

    mov al, ch
    cmp al, alarmHour
    jne skip_alarm_check

    mov al, cl
    cmp al, alarmMin
    jne skip_alarm_check

    ; Match found
    mov alarmTriggered, 1
    call clear_screen
    mov ah, 9
    mov dx, offset alarmRingMsg
    int 21h
    jmp $

skip_alarm_check:
    call delay_1sec
    jmp main_loop

; --------------------------
; Show Time Subroutine
show_time:
    mov ah, 2Ch
    int 21h

    ; Format HH:MM:SS in timeStr
    mov al, ch
    call to_ascii
    mov [timeStr], ah
    mov [timeStr+1], al

    mov al, cl
    call to_ascii
    mov [timeStr+3], ah
    mov [timeStr+4], al

    mov al, dh
    call to_ascii
    mov [timeStr+6], ah
    mov [timeStr+7], al

    ; Cursor to row 2, col 0
    mov ah, 2
    mov bh, 0
    mov dh, 2
    mov dl, 0
    int 10h

    ; Print time
    mov ah, 9
    mov dx, offset timeStr
    int 21h
    ret

; --------------------------
; Convert AL (00-99) to AH:AL ASCII
to_ascii:
    xor ah, ah
    mov bl, 10
    div bl
    xchg ah, al
    add ah, '0'
    add al, '0'
    ret

; --------------------------
; Delay ~1 sec
delay_1sec:
    mov ah, 86h
    mov cx, 0
    mov dx, 4240h
    int 15h
    ret

; --------------------------
; Clear screen
clear_screen:
    mov ax, 0600h
    mov bh, 07h
    mov cx, 0
    mov dx, 184Fh
    int 10h

    mov ah, 02h
    mov bh, 0
    mov dx, 0000h
    int 10h
    ret

; --------------------------
; Read two digit number into AL
read_two_digit:
    mov ah, 1
    int 21h
    sub al, '0'
    mov ah, al
    mov bl, 10
    mul bl         ; AL = first_digit * 10
    mov bh, al     ; save in BH

    mov ah, 1
    int 21h
    sub al, '0'
    add al, bh     ; total = first*10 + second
    ret

end start