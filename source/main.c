#include <gccore.h>
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    // 1. Инициализация видео
    VIDEO_Init();
    
    // 2. Получаем стандартный видеорежим (как у обычных игр)
    GXRModeObj *rmode = VIDEO_GetPreferredMode(NULL);
    
    // 3. Выделяем память под экран
    void *xfb = MEM_K0_TO_K1(SYS_AllocateFramebuffer(rmode));
    
    // 4. Настраиваем видео
    VIDEO_Configure(rmode);
    VIDEO_SetNextFramebuffer(xfb);
    VIDEO_SetBlack(FALSE);
    VIDEO_Flush();
    VIDEO_WaitVSync();
    if(rmode->viTVMode & VI_NON_INTERLACE) VIDEO_WaitVSync();

    // 5. Заливаем экран в темно-синий цвет (чтобы увидеть, что мы тут)
    VIDEO_ClearFrameBuffer(rmode, xfb, COLOR_BLUE);
    VIDEO_Flush();
    VIDEO_WaitVSync();

    // 6. Бесконечный цикл
    while(1) {
        VIDEO_WaitVSync();
    }

    return 0;
}
