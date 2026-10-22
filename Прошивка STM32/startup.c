/* Минимальный стартовый код STM32F103C8: таблица векторов до TIM2 (IRQ 28),
 * копирование .data и обнуление .bss. */
#include <stdint.h>

extern uint32_t _estack, _sidata, _sdata, _edata, _sbss, _ebss;
int main(void);
void TIM2_IRQHandler(void);

void Reset_Handler(void)
{
    uint32_t *src = &_sidata, *dst = &_sdata;
    while (dst < &_edata) *dst++ = *src++;
    for (dst = &_sbss; dst < &_ebss; ) *dst++ = 0U;
    main();
    while (1) { }
}

void Default_Handler(void) { while (1) { } }

#define D Default_Handler

__attribute__((section(".isr_vector"), used))
const void *const vectors[16 + 29] = {
    /* системные исключения */
    &_estack, Reset_Handler, D, D, D, D, D, 0, 0, 0, 0, D, D, 0, D, D,
    /* IRQ 0..27 */
    D, D, D, D, D, D, D, D, D, D, D, D, D, D,
    D, D, D, D, D, D, D, D, D, D, D, D, D, D,
    /* IRQ 28: TIM2 */
    TIM2_IRQHandler,
};
