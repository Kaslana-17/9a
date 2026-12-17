; ============================================================
; Semana 9 - Martes: Programa principal
; Llama a factorial(5) y potencia(2,10)
; Ensamblar: uasm64 -win64 main.asm
; ============================================================

EXTERN ExitProcess:PROC
EXTERN factorial:PROC
EXTERN potencia:PROC

.data
    ; (Opcional) mensajes si luego quieres imprimir
    mensaje_fact    db 'Factorial de 5 = ', 0
    mensaje_fact_len dq $ - mensaje_fact - 1
    mensaje_pot     db '2^10 = ', 0
    mensaje_pot_len  dq $ - mensaje_pot - 1
    newline         db 13, 10, 0
    newline_len      dq $ - newline - 1
    escritos        dq 0

.code
main PROC
    sub rsp, 28h            ; shadow space + alineación (obligatorio en Win64)

    ; --------------------------------------------------------
    ; 1. Llamar a factorial(5)
    ;    RCX = argumento n
    ;    RAX = resultado (5! = 120)
    ; --------------------------------------------------------
    mov rcx, 5
    call factorial
    ; RAX = 120 aquí

    ; --------------------------------------------------------
    ; 2. Llamar a potencia(2, 10)
    ;    RCX = base, RDX = exponente
    ;    RAX = resultado (2^10 = 1024)
    ; --------------------------------------------------------
    mov rcx, 2              ; base
    mov rdx, 10             ; exponente
    call potencia
    ; RAX = 1024 aquí

    ; --------------------------------------------------------
    ; 3. Terminar el proceso
    ; --------------------------------------------------------
    xor ecx, ecx            ; ExitProcess(0)
    call ExitProcess

main ENDP
END