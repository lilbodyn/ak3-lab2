/* Лінкерний скрипт.
 * FLASH і RAM.
 */
MEMORY
{
  FLASH ( rx ) : ORIGIN = 0x08000000, LENGTH = 1M /* Програма */
  RAM   ( rxw ) : ORIGIN = 0x20000000, LENGTH = 128K /* Дані */
}

/* Верх стека */
__stack_start = ORIGIN(RAM) + LENGTH(RAM);

