# ==============================================================================
# TTTK1153 - Simple Calculator (MIPS Assembly / QtSpim)
# Register Map:
#   $t0 = First integer    $t1 = Second integer
#   $t2 = Menu choice      $t3 = Result / Quotient
#   $t4 = Remainder (div)
# ==============================================================================

.data
    # --- [PROGRAMMER A] Tambah semua string/mesej di sini ---
    menu:        .asciiz "\n=== SIMPLE CALCULATOR ===\n1. Add (+)\n2. Subtract (-)\n3. Multiply (*)\n4. Divide (/)\n5. Exit\nChoose (1-5): "
    prompt1:     .asciiz "Enter first integer: "
    prompt2:     .asciiz "Enter second integer: "
    res_msg:     .asciiz "Result: "
    rem_msg:     .asciiz " | Remainder: "
    err_choice:  .asciiz "Error: Invalid choice! Please enter 1-5.\n"
    err_div0:    .asciiz "Error: Cannot divide by zero!\n"
    exit_msg:    .asciiz "Exiting calculator. Goodbye!\n"

.text
.globl main


# ==============================================================================
# [PROGRAMMER A] Main Loop, Input, Validation & Branching
# ==============================================================================
main:
main_loop:
    # 1. Cetak menu & baca pilihan ke $t2

    # 2. Semak jika $t2 == 5 -> lompat ke exit_program

    # 3. Semak jika $t2 < 1 atau $t2 > 5 -> lompat ke invalid_choice

    # 4. Baca integer pertama ($t0) dan kedua ($t1)

    # 5. Guna beq untuk lompat ke do_add, do_sub, do_mul, atau do_div


invalid_choice:
    # Cetak err_choice, kemudian j main_loop


exit_program:
    # Cetak exit_msg, kemudian li $v0, 10 dan syscall


# ==============================================================================
# [PROGRAMMER B] Arithmetic Operations & Division-by-Zero Handling
# ==============================================================================
do_add:
    # add $t3, $t0, $t1 -> cetak res_msg & $t3 -> j main_loop


do_sub:
    # sub $t3, $t0, $t1 -> cetak res_msg & $t3 -> j main_loop


do_mul:
    # mul $t3, $t0, $t1 -> cetak res_msg & $t3 -> j main_loop


do_div:
    # Semak: beq $t1, $zero, err_div_zero
    # div $t0, $t1 -> mflo $t3, mfhi $t4 -> cetak hasil & baki -> j main_loop


err_div_zero:
    # Cetak err_div0 -> j main_loop


    