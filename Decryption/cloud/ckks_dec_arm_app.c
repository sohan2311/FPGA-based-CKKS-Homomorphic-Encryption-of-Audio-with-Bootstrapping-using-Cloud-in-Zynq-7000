#include <stdio.h>
#include "xil_io.h"
#include "xparameters.h"
#include "xil_printf.h"
#include "sleep.h"

#ifndef XPAR_CKKS_DEC_AXI_IP_0_BASEADDR
#define DEC_BASE_ADDR    0x40000000
#else
#define DEC_BASE_ADDR    XPAR_CKKS_DEC_AXI_IP_0_BASEADDR
#endif

#define REG_CONTROL      (DEC_BASE_ADDR + 0x00)
#define REG_STATUS       (DEC_BASE_ADDR + 0x04)
#define REG_C1_D1_LO     (DEC_BASE_ADDR + 0x08)
#define REG_C1_D1_HI     (DEC_BASE_ADDR + 0x0C)
#define REG_C2_D2_LO     (DEC_BASE_ADDR + 0x10)
#define REG_C2_D2_HI     (DEC_BASE_ADDR + 0x14)
#define REG_D3_LO        (DEC_BASE_ADDR + 0x18)
#define REG_D3_HI        (DEC_BASE_ADDR + 0x1C)
#define REG_RD_IDX       (DEC_BASE_ADDR + 0x20)
#define REG_M_OUT        (DEC_BASE_ADDR + 0x24)
#define REG_X_OUT        (DEC_BASE_ADDR + 0x28)

#define N_RING           1024

static u32 read_u32_le() {
    u32 b0 = (u8)inbyte();
    u32 b1 = (u8)inbyte();
    u32 b2 = (u8)inbyte();
    u32 b3 = (u8)inbyte();
    return b0 | (b1 << 8) | (b2 << 16) | (b3 << 24);
}

void decrypt_frame(u32 op_mode) {
    xil_printf("\n\r---DEC_READY---\n\r");
    Xil_Out32(REG_CONTROL, (op_mode & 0x3) | 0x4);
    Xil_Out32(REG_CONTROL, (op_mode & 0x3));

    for (int i = 0; i < N_RING; i++) {
        Xil_Out32(REG_C1_D1_LO, read_u32_le());
        Xil_Out32(REG_C1_D1_HI, read_u32_le());
        Xil_Out32(REG_C2_D2_LO, read_u32_le());
        if (op_mode == 2) {
            Xil_Out32(REG_C2_D2_HI, read_u32_le());
            Xil_Out32(REG_D3_LO, read_u32_le());
            Xil_Out32(REG_D3_HI, read_u32_le());
        } else {
            Xil_Out32(REG_C2_D2_HI, read_u32_le());
        }
    }

    while ((Xil_In32(REG_STATUS) & 0x01) == 0) {
        usleep(10);
    }

    for (int i = 0; i < N_RING; i++) {
        Xil_Out32(REG_RD_IDX, (u32)i);
        u16 x = (u16)(Xil_In32(REG_X_OUT) & 0xFFFF);
        outbyte((u8)(x & 0xFF));
        outbyte((u8)((x >> 8) & 0xFF));
    }
}

int main() {
    xil_printf("\n\r=== CKKS Audio Decryption + RELIN Coprocessor (ZedBoard) ===\n\r");
    while (1) {
        char cmd = inbyte();
        if (cmd == '0') decrypt_frame(0);
        else if (cmd == '1') decrypt_frame(1);
        else if (cmd == '2') decrypt_frame(2);
    }
    return 0;
}
