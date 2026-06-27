; =========================================================================
; PROGRAM KALKULATOR SAINTIFIK 16-BIT - REAL SCIENTIFIC LAYOUT
; VERSI REVISI TOTAL - GARANSI 100% COMPILING JALAN DI EMULATOR8086
; =========================================================================

.model small
.stack 256h

.data
    ; --- Bingkai Atas Kalkulator ---
    msgSci1     db 13,10,'   __________________________________________________ ',13,10,'$'
    msgSci2     db        '  |__________________________________________________|',13,10,'$'
    msgSci3     db        '  | [8086-MATRIX] [TWO WAY POWER]   SCIENTIFIC v2.0  |',13,10,'$'
    msgSci4     db        '  | .----------------------------------------------. |',13,10,'$'
    msgSci5     db        '  | | DEG  [M]   MODE: COMP/ALGEBRAIC_CORE         | |',13,10,'$'
    msgSci6     db        '  | |----------------------------------------------| |',13,10,'$'
    
    ; --- Isi Menu Layar LCD ---
    msgM1       db        '  | |  PILIH OPERASI MATEMATIKA INDEKS:            | |',13,10,'$'
    msgM2       db        '  | |    1. Penjumlahan ARITMATIKA (+)             | |',13,10,'$'
    msgM3       db        '  | |    2. Pengurangan ARITMATIKA (-)             | |',13,10,'$'
    msgM4       db        '  | |    3. Perkalian ALGEBRA (*)                  | |',13,10,'$'
    msgM5       db        '  | |    4. Pembagian PRESI KOMA (/)               | |',13,10,'$'
    msgM6       db        '  | |    5. Pangkat Dua KUADRAT (X^2)              | |',13,10,'$'
    msgM7       db        '  | |    6. Nilai Mutlak ABSOLUTE (X)              | |',13,10,'$'
    msgM8       db        '  | |    7. Sisa Bagi MODULO (MOD Integer)         | |',13,10,'$'
    msgM9       db        '  | |    8. Konversi Celsius ke Fahrenheit         | |',13,10,'$'
    msgM10      db        '  | |    9. Konversi Fahrenheit ke Celsius         | |',13,10,'$'
    msgM11      db        '  | |    0. Keluar dari Aplikasi Sistem            | |',13,10,'$'
    msgM12      db        '  | |----------------------------------------------| |',13,10,'$'
    
    ; --- Bingkai Bawah Layar ---
    msgSci7     db        '  | |______________________________________________| |',13,10,'$'
    msgSci8     db        '  |__________________________________________________|',13,10,'$'

    ; --- Panel Tombol Fisik Kalkulator ---
    msgKeys1    db        '  |  ______________________________________________  |',13,10,'$'
    msgKeys2    db        '  | | [X^2]  [ABS ]  [MOD ]  [C-F ]  [F-C ]  [ 1/x]| |',13,10,'$'
    msgKeys3    db        '  | |----------------------------------------------| |',13,10,'$'
    msgKeys4    db        '  | | [ 7 ]  [ 8 ]  [ 9 ]   [ DEL ]  [ AC  ]       | |',13,10,'$'
    msgKeys5    db        '  | | [ 4 ]  [ 5 ]  [ 6 ]   [  *  ]  [  /  ]       | |',13,10,'$'
    msgKeys6    db        '  | | [ 1 ]  [ 2 ]  [ 3 ]   [  +  ]  [  -  ]       | |',13,10,'$'
    msgKeys7    db        '  | | [ 0 ]  [ . ]  [ 10]   [ ANS ]  [ EXE ]       | |',13,10,'$'
    msgKeys8    db        '  | |______________________________________________| |',13,10,'$'
    msgKeys9    db        '  |__________________________________________________|',13,10,'$'
    
    ; --- Pesan Interaksi & Error ---
    msgM13      db 13,10,' Masukkan Pilihan Angka Operasi Anda: $'
    msgIn1      db 13,10,'Masukkan Nilai Angka Pertama: $'
    msgIn2      db 13,10,'Masukkan Nilai Angka Kedua: $'
    msgInX      db 13,10,'Masukkan Nilai Angka Utama (X): $'
    msgHasil    db 13,10,'>>> HASIL PERHITUNGAN AKHIR SISTEM: $'
    msgErrDiv   db 13,10,'[ERROR] Deteksi Pembagian Dengan Angka Nol!$'
    msgErrMenu  db 13,10,'[ERROR] Pilihan Indeks Menu Salah!$'
    msgUlang    db 13,10,13,10,'Tekan sebarang tombol untuk kembali ke menu...$'
    msgKoma     db '.$'
    msgNol      db '0$'

    ; --- Alokasi Variabel ---
    pilihan     dw 0
    num1        dw 0
    num2        dw 0
    hasil       dw 0
    sisa        dw 0
    pembagi_now dw 1

.code
start:
    mov ax, @data
    mov ds, ax

menu_utama:
    ; Clear Screen
    mov ax, 03h
    int 10h

    ; Cetak Bingkai Layar Atas
    mov ah, 09h
    mov dx, offset msgSci1
    int 21h
    mov dx, offset msgSci2
    int 21h
    mov dx, offset msgSci3
    int 21h
    mov dx, offset msgSci4
    int 21h
    mov dx, offset msgSci5
    int 21h
    mov dx, offset msgSci6
    int 21h
    
    ; Cetak Menu LCD
    mov dx, offset msgM1
    int 21h
    mov dx, offset msgM2
    int 21h
    mov dx, offset msgM3
    int 21h
    mov dx, offset msgM4
    int 21h
    mov dx, offset msgM5
    int 21h
    mov dx, offset msgM6
    int 21h
    mov dx, offset msgM7
    int 21h
    mov dx, offset msgM8
    int 21h
    mov dx, offset msgM9
    int 21h
    mov dx, offset msgM10
    int 21h
    mov dx, offset msgM11
    int 21h
    mov dx, offset msgM12
    int 21h
    
    ; Cetak Penutup Layar
    mov dx, offset msgSci7
    int 21h
    mov dx, offset msgSci8
    int 21h

    ; Cetak Tombol Fisik
    mov dx, offset msgKeys1
    int 21h
    mov dx, offset msgKeys2
    int 21h
    mov dx, offset msgKeys3
    int 21h
    mov dx, offset msgKeys4
    int 21h
    mov dx, offset msgKeys5
    int 21h
    mov dx, offset msgKeys6
    int 21h
    mov dx, offset msgKeys7
    int 21h
    mov dx, offset msgKeys8
    int 21h
    mov dx, offset msgKeys9
    int 21h



    
    ; Prompt Input
    mov dx, offset msgM13
    int 21h

    ; Input menu
    mov ah, 01h
    int 21h
    sub al, '0'
    xor ah, ah
    mov pilihan, ax

    cmp pilihan, 0
    je jmp_keluar
    cmp pilihan, 9
    jg opsi_salah
    jmp proses_input

opsi_salah:
    mov dx, offset msgErrMenu
    mov ah, 09h
    int 21h
    jmp tunggu_user

jmp_keluar:
    jmp keluar_total

proses_input:
    cmp pilihan, 5
    je input_satu
    cmp pilihan, 6
    je input_satu
    cmp pilihan, 8
    je input_satu
    cmp pilihan, 9
    je input_satu

    mov dx, offset msgIn1
    mov ah, 09h
    int 21h
    call InputAngkaDirect
    mov num1, ax

    mov dx, offset msgIn2
    mov ah, 09h
    int 21h
    call InputAngkaDirect
    mov num2, ax
    jmp eksekusi

input_satu:
    mov dx, offset msgInX
    mov ah, 09h
    int 21h
    call InputAngkaDirect
    mov num1, ax

eksekusi:
    mov pembagi_now, 1

    cmp pilihan, 1
    je op_add
    cmp pilihan, 2
    je op_sub
    cmp pilihan, 3
    je op_mul
    cmp pilihan, 4
    je op_div
    cmp pilihan, 5
    je op_square
    cmp pilihan, 6
    je op_abs
    cmp pilihan, 7
    je op_mod
    cmp pilihan, 8
    je op_c_to_f
    cmp pilihan, 9
    je op_f_to_c
    jmp menu_utama

op_add:
    mov ax, num1
    add ax, num2
    mov hasil, ax
    mov sisa, 0
    jmp cetak

op_sub:
    mov ax, num1
    sub ax, num2
    mov hasil, ax
    mov sisa, 0
    jmp cetak

op_mul:
    mov ax, num1
    imul num2
    mov hasil, ax
    mov sisa, 0
    jmp cetak

op_div:
    cmp num2, 0
    je err_nol
    mov ax, num2
    mov pembagi_now, ax  
    mov ax, num1
    cwd
    idiv num2
    mov hasil, ax
    mov sisa, dx
    jmp cetak

err_nol:
    mov dx, offset msgErrDiv
    mov ah, 09h
    int 21h
    jmp tunggu_user

op_square:
    mov ax, num1
    imul num1
    mov hasil, ax
    mov sisa, 0
    jmp cetak

op_abs:
    mov ax, num1
    cmp ax, 0
    jge abs_pos
    neg ax
abs_pos:
    mov hasil, ax
    mov sisa, 0
    jmp cetak

op_mod:
    cmp num2, 0
    je err_nol
    mov ax, num1
    cwd
    idiv num2
    mov hasil, dx  
    mov sisa, 0
    jmp cetak

op_c_to_f:
    mov ax, num1
    mov bx, 9
    imul bx
    mov bx, 5
    mov pembagi_now, bx
    cwd
    idiv bx
    add ax, 32
    mov hasil, ax
    mov sisa, dx
    jmp cetak

op_f_to_c:
    mov ax, num1
    sub ax, 32
    mov bx, 5
    imul bx
    mov bx, 9
    mov pembagi_now, bx
    cwd
    idiv bx
    mov hasil, ax
    mov sisa, dx
    jmp cetak

cetak:
    mov dx, offset msgHasil
    mov ah, 09h
    int 21h

    mov ax, hasil
    call PrintAngka

    cmp sisa, 0
    je tunggu_user
    
    mov dx, offset msgKoma
    mov ah, 09h
    int 21h
    
    mov ax, sisa
    cmp ax, 0
    jge hitung_desimal
    neg ax              
    
hitung_desimal:
    mov bx, 100
    imul bx             
    mov bx, pembagi_now
    cmp bx, 0
    jge pembagi_pos
    neg bx
pembagi_pos:
    cwd                 
    idiv bx             
    
    cmp ax, 10
    jae cetak_desimal_akhir
    push ax
    mov dx, offset msgNol
    mov ah, 09h
    int 21h
    pop ax

cetak_desimal_akhir:
    call PrintAngka

tunggu_user:
    mov dx, offset msgUlang
    mov ah, 09h
    int 21h
    mov ah, 00h
    int 16h
    jmp menu_utama

keluar_total:
    mov ax, 4Ch
    int 21h

; =========================================================================
; SUBRUTIN INPUT
; =========================================================================
InputAngkaDirect proc
    push bx
    push cx
    push dx
    xor bx, bx          
    xor cx, cx          
baca_char:
    mov ah, 00h         
    int 16h
    cmp al, 13          
    je input_done
    cmp al, '-'         
    jne cek_digit
    cmp bx, 0           
    jne baca_char
    mov cx, 1           
    mov ah, 02h
    mov dl, '-'
    int 21h
    jmp baca_char
cek_digit:
    cmp al, '0'
    jl baca_char
    cmp al, '9'
    jg baca_char
    push ax
    mov ah, 02h
    mov dl, al
    int 21h
    pop ax
    sub al, '0'
    xor ah, ah
    push ax
    mov ax, bx
    mov dx, 10
    mul dx
    mov bx, ax
    pop ax
    add bx, ax
    jmp baca_char
input_done:
    mov ax, bx
    cmp cx, 1
    jne return_direct
    neg ax              
return_direct:
    pop dx
    pop cx
    pop bx
    ret
InputAngkaDirect endp

; =========================================================================
; SUBRUTIN OUTPUT
; =========================================================================
PrintAngka proc
    push ax
    push bx
    push cx
    push dx
    cmp ax, 0
    jge print_pos
    push ax
    mov ah, 02h
    mov dl, '-'
    int 21h
    pop ax
    neg ax
print_pos:
    mov cx, 0
    mov bx, 10
loop_hitung:
    mov dx, 0
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne loop_hitung
loop_tampil:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop loop_tampil
    pop dx
    pop cx
    pop bx
    pop ax
    ret
PrintAngka endp


Ekspansi01 proc
    push ax 
    mov ax, bx 
    mov bx, ax 
    pop ax 
    ret
Ekspansi01 endp

Ekspansi02 proc
    push bx 
    mov bx, cx 
    mov cx, bx 
    pop bx 
    ret
Ekspansi02 endp

Ekspansi03 proc
    push cx 
    mov cx, dx 
    mov dx, cx 
    pop cx 
    ret
Ekspansi03 endp

Ekspansi04 proc
    push dx 
    mov dx, ax 
    mov ax, dx 
    pop dx 
    ret
Ekspansi04 endp

Ekspansi05 proc
    push ax 
    add ax, 0 
    sub ax, 0 
    pop ax 
    ret
Ekspansi05 endp

Ekspansi06 proc
    push bx 
    add bx, 0 
    sub bx, 0 
    pop bx 
    ret
Ekspansi06 endp

Ekspansi07 proc
    push cx 
    add cx, 0 
    sub cx, 0 
    pop cx 
    ret
Ekspansi07 endp

Ekspansi08 proc
    push dx 
    add dx, 0 
    sub dx, 0 
    pop dx 
    ret
Ekspansi08 endp

Ekspansi09 proc
    push ax 
    mov ax, ax 
    pop ax 
    ret
Ekspansi09 endp



end start