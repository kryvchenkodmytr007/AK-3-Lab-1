.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global reset_handler

/* Векторна таблиця: SP і reset */
.type vtable, %object
vtable:
  .word __stack_start // верхівка стеку
  .word __hard_reset__+1 // reset-обробник у Thumb
.size vtable, .-vtable

__hard_reset__:
  ldr r0, =__stack_start // завантаження адреси стеку
  mov sp, r0 // ініціалізація SP
  b __hard_reset__ // нескінченний цикл
