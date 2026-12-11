CXX = g++
LIBS = -lncursesw
HEADERS = headers
SOURCE = sources
OUT = out

FLAGS = -g -Wall -I$(HEADERS) -DNCURSES_WIDECHAR

SOURCE_FILES = $(wildcard $(SOURCE)/*.cpp)
O_FILES = $(patsubst $(SOURCE)/%.cpp, $(OUT)/%.o, $(SOURCE_FILES))

.PHONY: all clean

all: screen

screen: $(O_FILES) screen.cpp | $(OUT)
	$(CXX) $(FLAGS) screen.cpp $(O_FILES) -o $@ $(LIBS)

$(OUT)/%.o: $(SOURCE)/%.cpp | $(OUT)
	$(CXX) $(FLAGS) -c $< -o $@

$(OUT):
	mkdir -p $(OUT)

clean:
	rm -rf $(OUT) screen