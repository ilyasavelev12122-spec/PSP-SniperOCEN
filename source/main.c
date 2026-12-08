#include <gccore.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void *xfb = NULL;
static GXRModeObj *rmode = NULL;

int main(int argc, char **argv) {
    VIDEO_Init();
    PAD_Init();

    rmode = VIDEO_GetPreferredMode(NULL);
    xfb = MEM_K0_TO_K1(SYS_AllocateFramebuffer(rmode));
    
    // Инициализация консоли (текстовый вывод)
    console_init(xfb, 20, 20, rmode->fbWidth, rmode->xfbHeight, rmode->fbWidth * VI_DISPLAY_PIX_SZ);
    
    VIDEO_Configure(rmode);
    VIDEO_SetNextFramebuffer(xfb);
    VIDEO_SetBlack(FALSE);
    VIDEO_Flush();
    VIDEO_WaitVSync();
    if(rmode->viTVMode & VI_NON_INTERLACE) VIDEO_WaitVSync();

    int score = 0;
    int running = 1;

    printf("\x1b[2;0H"); // Очистка
    printf("--- SNIPER: NEW AUSTRALIA ---\n");
    printf("GAMECUBE TEST BUILD\n\n");
    printf("Press A to click!\n");
    printf("Press START to exit.\n\n");

    while (running) {
        PAD_ScanPads();
        u32 pressed = PAD_ButtonsDown(0);

        if (pressed & PAD_BUTTON_START) {
            running = 0;
        }

        if (pressed & PAD_BUTTON_A) {
            score++;
            printf("\x1b[8;0HScore: %d   ", score);
        }

        VIDEO_Flush();
        VIDEO_WaitVSync();
    }

    return 0;
}
