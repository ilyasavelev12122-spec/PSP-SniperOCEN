#---------------------------------------------------------------------------------
.SUFFIXES:
#---------------------------------------------------------------------------------

ifeq ($(strip $(DEVKITPPC)),)
$(error "Please set DEVKITPPC in your environment. export DEVKITPPC=<path to>devkitPPC")
endif

include $(DEVKITPPC)/gamecube_rules

TARGET      := game
BUILD       := build
SOURCES     := source

CFILES      := $(foreach dir,$(SOURCES),$(notdir $(wildcard $(dir)/*.c)))
OFILES      := $(CFILES:.c=.o)

# Вот тут мы жестко прописываем пути к библиотекам GameCube
export DEVKITPRO := /opt/devkitpro
export INCLUDE   := -I$(CURDIR)/$(SOURCES) \
                    -I$(DEVKITPRO)/libogc/include

# Флаги компиляции
export CFLAGS  := -g -O2 -Wall $(MACHDEP) $(INCLUDE)
export LDFLAGS := -g $(MACHDEP)

LIBS := -L$(DEVKITPRO)/libogc/lib/cube -logc -lm

.PHONY: all clean

all: $(TARGET).dol

$(TARGET).dol: $(OFILES)
	@echo linking ... $(notdir $@)
	@$(CC) $(LDFLAGS) $(OFILES) $(LIBS) -o $@

%.o: source/%.c
	@echo $(notdir $<)
	@$(CC) $(CFLAGS) -c $< -o $@

clean:
	@rm -f *.o *.dol
