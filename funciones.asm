; ============================================================
; Semana 9 - Martes: Implementación de funciones
; Ensamblar: uasm64 -win64 funciones.asm
; ============================================================

PUBLIC factorial
PUBLIC potencia

.code

; ------------------------------------------------------------
; factorial: Calcula n!
; Entrada : RCX = n
; Salida  : RAX = n!
; Preserva: RBX (callee-saved)
; ------------------------------------------------------------
factorial PROC
    push rbx                ; preservar RBX
    mov  rbx, rcx           ; RBX = n
    mov  rax, 1             ; RAX = 1 (acumulador)

fact_loop:
    cmp  rbx, 1
    jle  fact_fin
    mul  rbx                ; RAX = RAX * RBX  (RDX:RAX, pero usamos solo RAX)
    dec  rbx
    jmp  fact_loop

fact_fin:
    pop  rbx                ; restaurar RBX
    ret
factorial ENDP


; ------------------------------------------------------------
; potencia: Calcula base^exponente
; Entrada : RCX = base, RDX = exponente
; Salida  : RAX = base^exponente
; Preserva: RBX (callee-saved)
; Nota    : usamos RBX para la base para no destruir RCX
;           con 'mul' (mul multiplica RAX por el operando y
;           deja el resultado en RDX:RAX; en Win64 conviene
;           no confiar en RCX/RDX tras cada iteración).
; ------------------------------------------------------------
potencia PROC
    push rbx                ; preservar RBX
    mov  rbx, rcx           ; RBX = base
    mov  rax, 1             ; RAX = 1 (acumulador)
    ; RDX ya contiene el exponente

pot_loop:
    cmp  rdx, 0
    jle  pot_fin
    imul rax, rbx           ; RAX = RAX * base (imul no toca RDX)
    dec  rdx
    jmp  pot_loop

pot_fin:
    pop  rbx
    ret
potencia ENDP

END