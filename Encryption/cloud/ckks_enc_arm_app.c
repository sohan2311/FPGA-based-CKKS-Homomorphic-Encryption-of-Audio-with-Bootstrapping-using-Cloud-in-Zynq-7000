#include <stdio.h>
#include "xil_io.h"
#include "xparameters.h"
#include "xil_printf.h"
#include "sleep.h"

#ifndef XPAR_CKKS_ENC_AXI_IP_0_BASEADDR
#define CKKS_BASE_ADDR   0x40000000
#else
#define CKKS_BASE_ADDR   XPAR_CKKS_ENC_AXI_IP_0_BASEADDR
#endif

#define REG_CONTROL      (CKKS_BASE_ADDR + 0x00)
#define REG_AUDIO_X      (CKKS_BASE_ADDR + 0x04)
#define REG_STATUS       (CKKS_BASE_ADDR + 0x08)
#define REG_C1_LO        (CKKS_BASE_ADDR + 0x0C)
#define REG_C1_HI        (CKKS_BASE_ADDR + 0x10)
#define REG_C2_LO        (CKKS_BASE_ADDR + 0x14)
#define REG_C2_HI        (CKKS_BASE_ADDR + 0x18)
#define REG_SEED         (CKKS_BASE_ADDR + 0x1C)
#define REG_RD_IDX       (CKKS_BASE_ADDR + 0x20)
#define REG_BS_IN_C1     (CKKS_BASE_ADDR + 0x24)
#define REG_BS_IN_C2     (CKKS_BASE_ADDR + 0x28)
#define REG_BS_IN_V      (CKKS_BASE_ADDR + 0x2C)
#define REG_BS_C1_LO     (CKKS_BASE_ADDR + 0x30)
#define REG_BS_C1_HI     (CKKS_BASE_ADDR + 0x34)
#define REG_BS_C2_LO     (CKKS_BASE_ADDR + 0x38)
#define REG_BS_C2_HI     (CKKS_BASE_ADDR + 0x3C)
#define REG_BS_M_OUT     (CKKS_BASE_ADDR + 0x40)

#define N_RING           1024
#define NUM_FRAMES       40

static void send_u32_le(u32 v) {
    outbyte((u8)(v & 0xFF));
    outbyte((u8)((v >> 8) & 0xFF));
    outbyte((u8)((v >> 16) & 0xFF));
    outbyte((u8)((v >> 24) & 0xFF));
}

void process_audio_stream() {
    xil_printf("\n\r---AUDIO_ENC_READY---\n\r");
    Xil_Out32(REG_SEED, 0x20261202);

    for (int fr = 0; fr < NUM_FRAMES; fr++) {
        Xil_Out32(REG_CONTROL, 0x00000008);
        for (int i = 0; i < N_RING; i++) {
            u8 lo = (u8)inbyte();
            u8 hi = (u8)inbyte();
            u32 sample = (u32)lo | ((u32)hi << 8);
            Xil_Out32(REG_AUDIO_X, sample);
        }
        while ((Xil_In32(REG_STATUS) & 0x02) == 0) {
            usleep(10);
        }
        for (int i = 0; i < N_RING; i++) {
            Xil_Out32(REG_RD_IDX, (u32)i);
            send_u32_le(Xil_In32(REG_C1_LO));
            send_u32_le(Xil_In32(REG_C1_HI));
            send_u32_le(Xil_In32(REG_C2_LO));
            send_u32_le(Xil_In32(REG_C2_HI));
        }
    }
}

void run_bram_encryption_demo() {
    xil_printf("\n\rStarting BRAM 5s Audio Encryption...\n\r");
    Xil_Out32(REG_SEED, 0x20261202);
    Xil_Out32(REG_CONTROL, 0x0000000B);
    while ((Xil_In32(REG_STATUS) & 0x01) == 0) {
        usleep(100);
    }
    u32 st = Xil_In32(REG_STATUS);
    Xil_Out32(REG_RD_IDX, 0);
    xil_printf("BRAM 5s Done! Status=0x%08X C1[0]=0x%08X%08X C2[0]=0x%08X%08X\n\r",
               st, Xil_In32(REG_C1_HI), Xil_In32(REG_C1_LO),
               Xil_In32(REG_C2_HI), Xil_In32(REG_C2_LO));
    Xil_Out32(REG_CONTROL, 0x00000002);
}

int main() {
    xil_printf("\n\r=== CKKS Audio Encryption + Bootstrapping Coprocessor (ZedBoard) ===\n\r");
    while (1) {
        char cmd = inbyte();
        if (cmd == 'A' || cmd == 'a') {
            process_audio_stream();
        } else if (cmd == 'B' || cmd == 'b') {
            run_bram_encryption_demo();
        }
    }
    return 0;
}
