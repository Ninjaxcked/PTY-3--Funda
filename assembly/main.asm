extern printf
extern scanf
extern rand
extern time
extern srand
extern system
extern sleep


section .data
    board db '_________________________________________', 10
          db '|---|---|---|---|---|---|---|---|---|---|', 10
          db '|100| 99| 98| 97| 96| 95| 94| 93| 92| 91|',10
          db '| 81| 82| 83| 84| 85| 86| 87| 88| 89| 90|', 10
          db '| 80| 79| 78| 77| 76| 75| 74| 73| 72| 71|', 10
          db '| 61| 62| 63| 64| 65| 66| 67| 68| 69| 70|', 10
          db '| 60| 59| 58| 57| 56| 55| 54| 53| 52| 51|', 10
          db '| 41| 42| 43| 44| 45| 46| 47| 48| 49| 50|', 10
          db '| 40| 39| 38| 37| 36| 35| 34| 33| 32| 31|', 10
          db '| 21| 22| 23| 24| 25| 26| 27| 28| 29| 30|', 10
          db '| 20| 19| 18| 17| 16| 15| 14| 13| 12| 11|', 10
          db '| 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10|', 10
          db '-----------------------------------------', 10, 0

    snakes db '.......Snakes.......', 10, 'Snake 1 is from 30 to 8', 10, 'Snake 2 is from 56 to 39 ', 10,'Snake 3 is from 43 to 66 ', 10, 'Snake 4 is from 97 to 52     ', 10, 10,0

    ladders db '.......Ladders.......', 10, 'Ladder 1 is from 3 to 26', 10, 'Ladder 2 is from 22 to 58 ', 10, 'Ladder 3 is from 43 to 66 ', 10, 'Ladder 4 is from 60 to 86    ', 10, 10,0
    
    prompt_jugadores db '¿Cuántos jugadores? (2 a 5): ', 0
    formato_entrada db '%d', 0
    mensaje_jugador db 'Jugador %d está en posición %d', 10, 0
    mensaje_dado db 'Jugador %d lanza el dado y saca un %d', 10, 0
    msg_enter db "Presione ENTER 2 veces para lanzar el dado...", 10, 0
    formato_char db "%c", 0
    ganador_msg db 10, "🎉 ¡Jugador %d ha ganado!", 10, 0
    clear_cmd db "/usr/bin/clear", 0


section .bss
    buffer_char resb 1
    jugadores resd 10         ; 5 jugadores × 2 valores (ID y posición)
    num_jugadores resd 1

section .text
global main

main:
    push ebp
    mov ebp, esp

    ; Mostrar tablero
    push board
    call printf
    add esp, 4

    ; Preguntar cuántos jugadores
    push prompt_jugadores
    call printf
    add esp, 4

    push num_jugadores
    push formato_entrada
    call scanf
    add esp, 8

.validar_entrada:
    mov eax, [num_jugadores]
    cmp eax, 2
    jl .pedir_nuevamente
    cmp eax, 5
    jg .pedir_nuevamente
    jmp .continuar_juego

.pedir_nuevamente:
    push prompt_jugadores
    call printf
    add esp, 4

    push num_jugadores
    push formato_entrada
    call scanf
    add esp, 8
    jmp .validar_entrada

.continuar_juego:
    

    ; Semilla: srand(time(NULL))
    call time
    push eax
    call srand
    add esp, 4

    ; Inicializar jugadores
    xor ecx, ecx
.init_loop:
    mov eax, [num_jugadores]
    cmp ecx, eax
    jge .fin_init

    mov ebx, ecx
    shl ebx, 3            ; cada jugador usa 8 bytes 4 del id y 4 de la posición
    mov edx, ecx
    inc edx
    mov [jugadores + ebx], edx

    mov dword [jugadores + ebx + 4], 1

    inc ecx
    jmp .init_loop
.fin_init:

xor esi, esi         ; índice del jugador actual

.juego_activo:
    mov eax, [num_jugadores]
    cmp esi, eax
    jge .reiniciar_turno

    mov edi, esi
    shl edi, 3            ; offset del jugador actual

    
    ; Limpiar pantalla
    mov eax, 0
    push eax
    push clear_cmd
    call system
    add esp, 8


    ; Mostrar tablero en cada turno
    push board
    call printf
    add esp, 4

    push snakes
    call printf
    add esp, 4

    push ladders
    call printf
    add esp, 4

    call .mostrar_final

    ; Mostrar mensaje para tirar dado
    push msg_enter
    call printf
    add esp, 4

    eliminar enter anterior
    push buffer_char
    push formato_char
    call scanf
    add esp, 8

    ; Leer ENTER real
    push buffer_char
    push formato_char
    call scanf
    add esp, 8
    
    ; Lanzar dado
    call rand
    mov edx, 0
    mov ebx, 6
    div ebx
    mov eax, edx
    add eax, 1         ; dado entre 1 y 6
    
    ; Mostrar dado
    mov ebx, eax
    mov eax, [jugadores + edi]     ; ID jugador
    push ebx
    push eax
    push mensaje_dado
    call printf
    add esp, 12

    ; Sumar dado a posición
    mov eax, [jugadores + edi + 4]
    add eax, ebx

    ; === Verificar escaleras ===
    cmp eax, 3
    jne .check_ladder2
    mov eax, 26
    jmp .fin_escalera_serpiente

    .check_ladder2:
    cmp eax, 22
    jne .check_ladder3
    mov eax, 58
    jmp .fin_escalera_serpiente

    .check_ladder3:
    cmp eax, 43
    jne .check_ladder4
    mov eax, 66
    jmp .fin_escalera_serpiente

    .check_ladder4:
    cmp eax, 60
    jne .check_serpiente1
    mov eax, 86
    jmp .fin_escalera_serpiente

    ; === Verificar serpientes ===
    .check_serpiente1:
        cmp eax, 30
        jne .check_serpiente2
        mov eax, 8
        jmp .fin_escalera_serpiente

    .check_serpiente2:
        cmp eax, 56
        jne .check_serpiente3
        mov eax, 39
        jmp .fin_escalera_serpiente

    .check_serpiente3:
        cmp eax, 97
        jne .fin_escalera_serpiente
        mov eax, 52

    .fin_escalera_serpiente:
        mov [jugadores + edi + 4], eax

        mov eax, 2
        push eax
        call sleep
        add esp, 4

        mov eax, [jugadores + edi + 4]
        cmp eax, 100
        jl .no_gana
        jmp .ganador


    .no_gana:
        inc esi
        jmp .juego_activo

    .reiniciar_turno:
        xor esi, esi
        jmp .juego_activo

    .ganador:
        ; eax contiene la posición (100)
        mov [jugadores + edi + 4], eax

        mov eax, [jugadores + edi]   ; ID del ganador
        push eax
        push ganador_msg
        call printf
        add esp, 8

        call .mostrar_final
        jmp .fin

    .mostrar_final:
        xor ebx, ebx           ; índice del jugador = 0
    .mostrar:
        mov eax, [num_jugadores]
        cmp ebx, eax
        jge .ret_mostrar_final

        mov ecx, ebx
        shl ecx, 3              ; offset = jugador × 8

        mov eax, [jugadores + ecx]      ; ID
        mov edx, [jugadores + ecx + 4]  ; posición

        push edx
        push eax
        push mensaje_jugador
        call printf
        add esp, 12

        inc ebx
        jmp .mostrar

    .ret_mostrar_final:
        ret

    .fin:
        mov esp, ebp
        pop ebp
        ret

