cc ?= gcc
cxx ?= g++

# Settings
SRC_DIR = ./src
TEST_DIR = ./tests
BUILD_DIR = .
NAME = app.elf

# Include paths
CFLAGS += -I$(SRC_DIR)/average -Wall

# Sources
CSOURCES = $(SRC_DIR)/main.c
CSOURCES += $(wildcard $(SRC_DIR)/average/*.c)

# Objects
COBJECTS = $(patsubst %.c, %.o, $(CSOURCES))

# Phony targets
.PHONY: all clean

# Default rule
all: $(NAME)

# Compile
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Link
$(NAME): $(COBJECTS)
	$(CC) $(COBJECTS) -o $(BUILD_DIR)/$(NAME) $(LDFLAGS)

# Clean
clean:
	rm -f $(COBJECTS) $(BUILD_DIR)/$(NAME)

# Run tests
.PHONY: test
test:
	make -C $(TEST_DIR)
	
# Clean tests
.PHONY: test_clean
test_clean:
	make -C $(TEST_DIR) clean