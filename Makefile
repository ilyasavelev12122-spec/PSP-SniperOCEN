#---------------------------------------------------------------------------------
.SUFFIXES:
#---------------------------------------------------------------------------------

ifeq ($(strip $(DEVKITPPC)),)
$(error "Please set DEVKITPPC in your environment. export DEVKITPPC=<path to>devkitPPC")
endif

include $(DEVKITPPC)/gamecube_rules

TARGET      := game
BUILD       := build
# Ищем файлы в папке source, как и положено
SOURCES     := source

# Берем main.c из папки source
CFILES      := $(foreach dir,$(SOURCES),$(notdir $(wildcard $(dir)/*.c)))
OFILES      := $(CFILES:.c=.o)

# Указываем компилятору, где искать заголовки
export INCLUDE := -I$(CURDIR)/$(SOURCES)

export CFLAGS  := -g -O2 -Wall $(MACHDEP) $(INCLUDE)
export LDFLAGS := -g $(MACHDEP)

LIBS := -logc -lm

.PHONY: all clean

all: $(TARGET).dol

$(TARGET).dol: $(OFILES)
	@echo linking ... $(notdir $@)
	@$(CC) $(LDFLAGS) $(OFILES) $(LIBS) -o $@

# Говорим make, что .c файлы лежат в папке source
%.o: source/%.c
	@echo $(notdir $<)
	@$(CC) $(CFLAGS) -c $< -o $@

clean:
	@rm -f *.o *.dol
