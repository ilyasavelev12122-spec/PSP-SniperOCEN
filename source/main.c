#include <gccore.h>
#include <stdio.h>

static void *xfb = NULL;
static GXRModeObj *rmode = NULL;

int main(int argc, char **argv) {
    // 1. Инициализация видео
    VIDEO_Init();
    PAD_Init();

    rmode = VIDEO_GetPreferredMode(NULL);
    xfb = MEM_K0_TO_K1(SYS_AllocateFramebuffer(rmode));
    
    VIDEO_Configure(rmode);
    VIDEO_SetNextFramebuffer(xfb);
    VIDEO_SetBlack(FALSE);
    VIDEO_Flush();
    VIDEO_WaitVSync();
    if(rmode->viTVMode & VI_NON_INTERLACE) VIDEO_WaitVSync();

    // 2. Просто бесконечный цикл (игра висит в памяти)
    while(1) {
        VIDEO_WaitVSync();
        PAD_ScanPads();
        
        // Выход по кнопке Start
        if (PAD_ButtonsDown(0) & PAD_BUTTON_START) {
            break;
        }
    }

    return 0;
}
