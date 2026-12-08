#---------------------------------------------------------------------------------
.SUFFIXES:
#---------------------------------------------------------------------------------

ifeq ($(strip $(DEVKITPPC)),)
$(error "Please set DEVKITPPC in your environment. export DEVKITPPC=<path to>devkitPPC")
endif

include $(DEVKITPPC)/gamecube_rules

TARGET      := boot
BUILD       := build
SOURCES     := source

CFILES      := $(foreach dir,$(SOURCES),$(notdir $(wildcard $(dir)/*.c)))
OFILES      := $(CFILES:.c=.o)

export DEVKITPRO := /opt/devkitpro
export INCLUDE   := -I$(CURDIR)/$(SOURCES) \
                    -I$(DEVKITPRO)/libogc/include

export CFLAGS  := -g -O2 -Wall $(MACHDEP) $(INCLUDE)
export LDFLAGS := -g $(MACHDEP)

LIBS := -L$(DEVKITPRO)/libogc/lib/cube -logc -lm

.PHONY: all clean

# Теперь по умолчанию собираем не только .dol, но и .iso
all: $(TARGET).dol $(TARGET).iso

$(TARGET).dol: $(OFILES)
	@echo linking ... $(notdir $@)
	@$(CC) $(LDFLAGS) $(OFILES) $(LIBS) -o $@

# Конвертируем .dol в .iso
$(TARGET).iso: $(TARGET).dol
	@echo creating iso ... $(notdir $@)
	@doltool -i $< -o $@

%.o: source/%.c
	@echo $(notdir $<)
	@$(CC) $(CFLAGS) -c $< -o $@

clean:
	@rm -f *.o *.dol *.iso
