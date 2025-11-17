# Makefile для збірки статичної бібліотеки та виконуваного файлу

# Змінні
CXX = g++
AR = ar
ARFLAGS = rcs
CXXFLAGS = -Wall -std=c++11 -c

TARGET_EXEC = app
TARGET_LIB = libmylib.a

LIB_OBJ = source1.o
EXEC_OBJ = source2.o

.PHONY: all clean

all: $(TARGET_LIB) $(TARGET_EXEC)

# 1. Створення об'єктного файлу для бібліотеки
$(LIB_OBJ): source1.cpp header.h
	$(CXX) $(CXXFLAGS) $< -o $@

# 2. Створення статичної бібліотеки (ar rcs)
$(TARGET_LIB): $(LIB_OBJ)
	$(AR) $(ARFLAGS) $@ $^

# 3. Створення об'єктного файлу для виконуваного файлу
$(EXEC_OBJ): source2.cpp header.h
	$(CXX) $(CXXFLAGS) $< -o $@

# 4. Збірка виконуваного файлу та лінкування
$(TARGET_EXEC): $(EXEC_OBJ) $(TARGET_LIB)
	$(CXX) $^ -o $@

# 5. Секція clean
clean:
	rm -f $(LIB_OBJ) $(EXEC_OBJ) $(TARGET_LIB) $(TARGET_EXEC)
