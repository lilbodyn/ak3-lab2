.syntax unified
.cpu cortex-m4
.thumb

.global lab1
.type lab1, %function

lab1:
  push {r4, r5, r6, lr} // зберегти регістри

  mov r0, #7 // a
  mov r1, #4 // b
  mov r2, #5 // c

  sub r3, r0, r1 // r3 = a - b

  lsl r4, r3, #1 // r4 = 2*(a-b)
  add r3, r4, r3 // r3 = 3*(a-b)

  mov r5, #1 // r5 = 1
  lsl r5, r5, r2 // r5 = 2^c

  add r0, r3, r5 // r0 = (a-b)*3 + 2^c

  pop {r4, r5, r6, pc} // повернення
.size lab1, .-lab1

