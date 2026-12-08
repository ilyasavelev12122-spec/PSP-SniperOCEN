#include <gccore.h>

static void *xfb = NULL;
static GXRModeObj *rmode = NULL;

int main(int argc, char **argv) {
    VIDEO_Init();
    rmode = VIDEO_GetPreferredMode(NULL);
    xfb = MEM_K0_TO_K1(SYS_AllocateFramebuffer(rmode));
    
    VIDEO_Configure(rmode);
    VIDEO_SetNextFramebuffer(xfb);
    VIDEO_SetBlack(FALSE);
    VIDEO_Flush();
    VIDEO_WaitVSync();

    VIDEO_ClearFrameBuffer(rmode, xfb, COLOR_BLUE);
    VIDEO_Flush();
    VIDEO_WaitVSync();

    while(1) {
        VIDEO_WaitVSync();
    }
    return 0;
}
