extern printf
extern scanf
extern rand
extern time
extern srand
extern system
extern sleep
extern fgetc
extern stdin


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

    snakes db '.......Snakes.......', 10, 'Snake 1 is from 30 to 8', 10, 'Snake 2 is from 56 to 39 ', 10, 'Snake 3 is from 97 to 52     ', 10, 10,0

    ladders db '.......Ladders.......', 10, 'Ladder 1 is from 3 to 26', 10, 'Ladder 2 is from 22 to 58 ', 10, 'Ladder 3 is from 43 to 66 ', 10, 'Ladder 4 is from 60 to 86    ', 10, 10,0
    
    prompt_jugadores db '¿Cuántos jugadores? (1 a 5): ', 0
    formato_entrada db '%d', 0
    mensaje_jugador_turno db 'Jugador %d está en posición %d (Turnos: %d)', 10, 0
    mensaje_dado db 'Jugador %d lanza el dado y saca un %d', 10, 0
    msg_enter db 10, "Presione ENTER para lanzar el dado...", 10, 0
    formato_char db "%c", 0
    ganador_msg_turnos db 10, "¡Jugador %d ha ganado en %d turnos!", 10, 0
    clear_cmd db "/usr/bin/clear", 0
    msg_escalera db '¡Subiste por una escalera!', 10, 0
    msg_serpiente db '¡Caíste en una serpiente!', 10, 0
    msg_reiniciar db 10, "¿Desea jugar otra vez? (s/n): ", 0
    msg_info_r db 10, "(Presione ENTER para lanzar el dado o 'r' para reiniciar)", 10, 0



section .bss
    buffer_char resb 1
    jugadores resd 15 ; 5 jugadores × 3 valores (ID, posición, turnos)
    num_jugadores resd 1
    pos_temp resd 1
    respuesta_reiniciar resb 1


section .text
global main

flush_input:
    push ebp
    mov ebp, esp
.flush_loop:
    push dword [stdin]
    call fgetc
    add esp, 4
    cmp eax, -1       ; EOF?
    je .flush_done
    cmp eax, 10       ; ¿Es ENTER?
    jne .flush_loop   ; Si no, seguir limpiando
.flush_done:
    mov esp, ebp
    pop ebp
    ret

main:
    push ebp
    mov ebp, esp
    

     ; Limpiar pantalla
    mov eax, 0
    push eax
    push clear_cmd
    call system
    add esp, 8
    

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
    cmp eax, 1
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
    imul ebx, 12            ; cada jugador usa 12 bytes (ID, posición, turnos)

    mov edx, ecx
    inc edx                 ; ID = índice + 1
    mov [jugadores + ebx], edx     ; Guardar ID

    mov dword [jugadores + ebx + 4], 1   ; Posición inicial
    mov dword [jugadores + ebx + 8], 0   ; Turnos

    inc ecx
    jmp .init_loop

.fin_init:
    xor esi, esi         ; índice del jugador actual

.juego_activo:
    mov eax, [num_jugadores]
    cmp esi, eax
    jge .reiniciar_turno

    mov edi, esi
    imul edi, 12          ; Cada jugador usa 12 bytes (3 × 4)
            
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

    push msg_info_r
    call printf
    add esp, 4


    ; Mostrar mensaje para tirar dado
    push msg_enter
    call printf
    add esp, 4

    ; Esperar ENTER válido
.wait_enter:
    push buffer_char
    push formato_char
    call scanf
    add esp, 8

    cmp byte [buffer_char], 'r'   ; ¿quiere reiniciar?
    je main                       ; sí → saltar a main

    cmp byte [buffer_char], 10    ; ENTER (ASCII 10)
    jne .wait_enter               ; otra tecla → volver a pedir

    ; Incrementar turnos
    mov eax, [jugadores + edi + 8]
    inc eax
    mov [jugadores + edi + 8], eax
    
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
    mov [jugadores + edi + 4], eax
    push msg_escalera
    call printf
    add esp, 4
    jmp .verificar_ganador

.check_ladder2:
    cmp eax, 22
    jne .check_ladder3
    mov eax, 58
    mov [jugadores + edi + 4], eax
    push msg_escalera
    call printf
    add esp, 4
    jmp .verificar_ganador

.check_ladder3:
    cmp eax, 43
    jne .check_ladder4
    mov eax, 66
    mov [jugadores + edi + 4], eax
    push msg_escalera
    call printf
    add esp, 4
    jmp .verificar_ganador

.check_ladder4:
    cmp eax, 60
    jne .check_serpiente1
    mov eax, 86
    mov [jugadores + edi + 4], eax
    push msg_escalera
    call printf
    add esp, 4
    jmp .verificar_ganador

    ; === Verificar serpientes ===
.check_serpiente1:
    cmp eax, 30
    jne .check_serpiente2
    mov eax, 8
    mov [jugadores + edi + 4], eax
    push msg_serpiente
    call printf
    add esp, 4
    jmp .verificar_ganador

.check_serpiente2:
    cmp eax, 56
    jne .check_serpiente3
    mov eax, 39
    mov [jugadores + edi + 4], eax
    push msg_serpiente
    call printf
    add esp, 4
    jmp .verificar_ganador

.check_serpiente3:
    cmp eax, 97
    jne .sin_efecto
    mov eax, 52
    mov [jugadores + edi + 4], eax
    push msg_serpiente
    call printf
    add esp, 4
    jmp .verificar_ganador

.sin_efecto:
    mov [jugadores + edi + 4], eax

.verificar_ganador:
    mov eax, 3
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
    mov eax, 100
    mov [jugadores + edi + 4], eax
    mov eax, [jugadores + edi]        ; ID
    mov ebx, [jugadores + edi + 8]    ; turnos
    push ebx
    push eax
    push ganador_msg_turnos
    call printf
    add esp, 12

    call .mostrar_final
    jmp .fin

.mostrar_final:
    xor ebx, ebx                ; índice del jugador = 0

.mostrar:
    mov eax, [num_jugadores]
    cmp ebx, eax
    jge .ret_mostrar_final      ; si ya mostramos todos, salir

    mov ecx, ebx
    imul ecx, 12                ; offset = jugador × 12 bytes

    mov  eax, [jugadores + ecx + 8]
    mov  [pos_temp], eax

    mov eax, [jugadores + ecx]       ; ID
    mov edx, [jugadores + ecx + 4]   ; posición

    push dword [pos_temp]            ; turnos
    push edx                         ; posición
    push eax                         ; ID
    push mensaje_jugador_turno
    call printf
    add esp, 16

    inc ebx
    jmp .mostrar

.ret_mostrar_final:
    ret

.fin:
    mov eax, 3
    push eax
    call sleep
    add esp, 4


    ; Mostrar mensaje para reiniciar
    push msg_reiniciar
    call printf
    add esp, 4

    ; Leer caracter (s/n)
    push respuesta_reiniciar
    push formato_char
    call scanf
    add esp, 8

    ; Comparar con 's' (ASCII 115)
    movzx eax, byte [respuesta_reiniciar]
    cmp eax, 's'
    je main        ; Si es 's', reinicia desde main

    ; Si no es 's', salir limpiamente
    mov esp, ebp
    pop ebp
    ret
