CC			= cc
CFLAGS		= -Iinclude -Wall -Wextra -Werror -g
LDFLAGS		= -lglfw -ldl -lpthread -lm
SRC = src/main.c src/glad.c

BIN = scop

all: $(BIN)

$(BIN): $(SRC)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)


clean:
	rm -f $(BIN)

re: clean all

.PHONY: all clean re