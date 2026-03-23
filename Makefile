SHELL := /bin/bash

# Defining the name of final executable file as the name of the project
TARGET_EXEC := $(notdir $(CURDIR))

# Defining the directories used to compile the program
SRC_DIR := ./source
BUILD_DIR := ./build
HDR_DIR := ./header

# Finds all source C++, C, or asembly files located in the source directory
SRCS := $(shell find $(SRC_DIR) -name '*.cpp' -or -name '*.c' -or -name '*.s')

# Defines every OBJ as a .o file in an identical directory of the file(local) inside of build
OBJS := $(SRCS:%=$(BUILD_DIR)/%.o)

# Defines all the potential dependencies to be compiled
DEPS := $(OBJS:.o=.d)

# Finds every dir inside my source dir allowing for each item to be evaluated, even those in folders
INC_DIRS := $(shell find $(SRC_DIR) -type d)
INC_DIRS += $(shell find $(HDR_DIR) -type d)

# Sets the includes to tell the compiler that it needs to include the files in this directory by prefixing every dr with -i
INC_FLAGS := $(addprefix -I,$(INC_DIRS))

# Sets some end flags of MMD (create a .d file for each cpp) and MP (ignore errors from missing headers)
FLAGS := $(INC_FLAGS) -MMD -MP

# Looks for target exec inside build dir the final build step.
$(BUILD_DIR)/$(TARGET_EXEC): $(OBJS)
	$(CXX) $(OBJS) -o $@ $(LDFLAGS)

# Looks inside the build dir and sets every c.o to be dependent on its corrisponding .c file
$(BUILD_DIR)/%.c.o: %.c
	mkdir -p $(dir $@)
	$(CC) $(FLAGS) $(CFLAGS) -c $< -o $@

# Does the same thing above but for c++ files
$(BUILD_DIR)/%.cpp.o: %.cpp
	mkdir -p $(dir $@)
	$(CXX) $(FLAGS) $(CXXFLAGS) -c $< -o $@

# Sets a clean to remove the build dir, make clean to run it
.PHONY: clean
clean:
	rm -r $(BUILD_DIR)

# Sets compiler to attempt to include all dependency files
-include $(DEPS)

