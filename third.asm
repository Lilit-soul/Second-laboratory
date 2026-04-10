section .data
    prompt_n db "Введите количество чисел N: ", 0
    prompt_number db "Введите число: ", 0
    output_yes db "YES", 0
    output_no db "NO", 0
    result_prefix db "Результат: ", 0
    newline db 10, 0
    space db " ", 0

section .bss
    N resq 1           ; количество чисел
    num resq 1         ; текущее число
    i resq 1           ; счетчик
    buffer resb 32     ; буфер для ввода
    results resb 100   ; массив для результатов (максимум 100 чисел)

section .text
    global _start

_start:
    ; Вывод приглашения для N
    mov rsi, prompt_n
    call print_string
    
    ; Чтение N
    call read_number
    mov [N], rax
    
    mov qword [i], 0
    
read_loop:
    mov rbx, [i]
    cmp rbx, [N]
    jge print_results
    
    ; Вывод приглашения для числа
    mov rsi, prompt_number
    call print_string
    
    ; Чтение числа
    call read_number
    mov [num], rax
    
    ; Проверка на простоту
    mov rdi, [num]
    call is_prime
    
    ; Сохраняем результат в массив (1 - простое, 0 - не простое)
    mov rbx, [i]
    mov byte [results + rbx], al
    
    inc qword [i]
    jmp read_loop

print_results:
    ; Вывод префикса
    mov rsi, result_prefix
    call print_string
    
    mov qword [i], 0

print_loop:
    mov rbx, [i]
    cmp rbx, [N]
    jge done
    
    ; Получаем результат из массива
    movzx rax, byte [results + rbx]
    
    cmp rax, 1
    je print_yes

    ; Вывод NO
    mov rsi, output_no
    call print_string
    jmp print_next

print_yes:
    mov rsi, output_yes
    call print_string

print_next:
    ; Выводим пробел между результатами (кроме последнего)
    mov rbx, [i]
    inc rbx
    cmp rbx, [N]
    jge skip_space
    mov rsi, space
    call print_string

skip_space:
    inc qword [i]
    jmp print_loop

done:
    ; Вывод новой строки
    mov rsi, newline
    call print_string
    
    ; Выход
    mov rax, 60         ; sys_exit
    xor rdi, rdi
    syscall

; Функция проверки простоты числа
; Вход: RDI = число
; Выход: RAX = 1 (простое), 0 (не простое)
is_prime:
    push rbx            ; Сохраняем используемые регистры
    push rcx
    push rdx
    
    cmp rdi, 2
    jl not_prime        ; числа меньше 2 не простые
    je prime            ; 2 - простое
    
    ; Проверка на четность
    test rdi, 1
    jz not_prime        ; четные числа > 2 не простые
    
    ; Проверка делителей от 3 до sqrt(n)
    mov rcx, 3          ; делитель
    
    ; Вычисляем sqrt(n) с помощью целочисленного алгоритма
    mov rbx, rdi
    call integer_sqrt   ; RBX = sqrt(original n)
    mov rbx, rax        ; RBX = предел проверки

check_loop:
    ; Если делитель > sqrt(n), то число простое
    cmp rcx, rbx
    jg prime
    
    ; Проверка деления
    mov rax, rdi
    xor rdx, rdx
    div rcx
    test rdx, rdx
    jz not_prime
    
    add rcx, 2          ; только нечетные делители
    jmp check_loop

prime:
    mov rax, 1
    jmp is_prime_end

not_prime:
    mov rax, 0

is_prime_end:
    pop rdx
    pop rcx
    pop rbx
    ret

; Функция целочисленного квадратного корня
; Вход: RBX = число
; Выход: RAX = floor(sqrt(RBX))
integer_sqrt:
    push rbx
    push rcx
    push rdx
    
    mov rax, 0          ; результат
    mov rcx, 1          ; текущий нечетный
    
sqrt_loop:
    cmp rbx, rcx
    jl sqrt_done
    sub rbx, rcx
    inc rax
    add rcx, 2
    jmp sqrt_loop
    
sqrt_done:
    pop rdx
    pop rcx
    pop rbx
    ret

; Функция чтения числа с консоли
; Вход: нет
; Выход: RAX = число
read_number:
    push rbx
    push rcx
    push rdx
    push rsi
    push rdi
    
    ; Чтение строки
    mov rax, 0          ; sys_read
    mov rdi, 0          ; stdin
    mov rsi, buffer
    mov rdx, 32
    syscall
    
    ; Парсинг числа
    xor rax, rax        ; обнуляем результат
    xor rbx, rbx
    mov rsi, buffer
    
parse_loop:
    movzx rcx, byte [rsi]
    cmp rcx, 10         ; newline
    je parse_done
    cmp rcx, 0
    je parse_done
    cmp rcx, '0'
    jl parse_done
    cmp rcx, '9'
    jg parse_done
    
    sub rcx, '0'
    imul rax, rax, 10
    add rax, rcx
    
    inc rsi
    jmp parse_loop
    
parse_done:
    pop rdi
    pop rsi
    pop rdx
    pop rcx
    pop rbx
    ret

; Функция вывода строки
; Вход: RSI = указатель на строку (должна заканчиваться на 0)
print_string:
    push rax
    push rdi
    push rdx
    push rsi
    
    ; Подсчет длины строки
    xor rdx, rdx
    mov rdi, rsi
    
count_loop:
    cmp byte [rdi], 0
    je print_it
    inc rdx
    inc rdi
    jmp count_loop
    
print_it:
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    syscall
    
    pop rsi
    pop rdx
    pop rdi
    pop rax
    ret
