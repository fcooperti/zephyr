/* SPDX-License-Identifier: Apache-2.0 */

#include <zephyr/toolchain.h>
#include <zephyr/linker/sections.h>

#if CONFIG_SRAM_BASE_ADDRESS != 0x20100000
#error "MSPM0 SRAM parity initialization requires the parity-checked SRAM alias"
#endif

_ASM_FILE_PROLOGUE

GTEXT(soc_early_reset_hook)

/* No stack accesses until all SRAM words have valid parity. */
SECTION_FUNC(TEXT, soc_early_reset_hook)
	ldr r0, =CONFIG_SRAM_BASE_ADDRESS
	ldr r1, =(CONFIG_SRAM_BASE_ADDRESS + CONFIG_SRAM_SIZE * 1024)
	movs r2, #0
1:
	stmia r0!, {r2}
	cmp r0, r1
	blo 1b
	bx lr
