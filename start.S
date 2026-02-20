.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global __hard_reset__

.type vtable, %object
.type __hard_reset__, %function

vtable:
  .word __stack_start // верх стека
  .word __hard_reset__+1 // reset (Thumb)
.size vtable, .-vtable

__hard_reset__:
  ldr r0, =__stack_start // адреса стека
  mov sp, r0 // SP = stack

  bl lab1 // виконати обчислення

_loop:
  b _loop // очікування
.size __hard_reset__, .-__hard_reset__

