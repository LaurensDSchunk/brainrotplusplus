CXX := g++
CXXFLAGS := -I ./

BUILD := build

# Targets
all: $(BUILD) fibonacci test

# Build directory
$(BUILD):
	mkdir -p $(BUILD)

fibonacci: example/fibonacci.cpp
	$(CXX) $(CXXFLAGS) $< -o ./$(BUILD)/$@

test: example/test.cpp
	$(CXX) $(CXXFLAGS) $< -o ./$(BUILD)/$@

clean:
	rm -rf $(BUILD)