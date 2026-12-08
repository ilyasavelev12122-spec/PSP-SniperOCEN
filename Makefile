#---------------------------------------------------------------------------------
.SUFFIXES:
#---------------------------------------------------------------------------------

ifeq ($(strip $(DEVKITPPC)),)
$(error "Please set DEVKITPPC in your environment. export DEVKITPPC=<path to>devkitPPC")
endif

include $(DEVKITPPC)/gamecube_rules

TARGET      := game
BUILD       := build
# Ищем файлы прямо в корне
SOURCES     := .

# Берем main.c из корня
CFILES      := main.c
OFILES      := main.o

export INCLUDE := -I$(CURDIR)

export CFLAGS  := -g -O2 -Wall $(MACHDEP) $(INCLUDE)
export LDFLAGS := -g $(MACHDEP)

LIBS := -logc -lm

.PHONY: all clean

all: $(TARGET).dol

$(TARGET).dol: $(OFILES)
	@echo linking ... $(notdir $@)
	@$(CC) $(LDFLAGS) $(OFILES) $(LIBS) -o $@

main.o: main.c
	@echo $(notdir $<)
	@$(CC) $(CFLAGS) -c $< -o $@

clean:
	@rm -f *.o *.dol
