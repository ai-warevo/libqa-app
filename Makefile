BUILD_DIR = build
CMAKE_FLAGS = -G Ninja -DCMAKE_BUILD_TYPE=Release

.PHONY: all configure build clean run

all: build

configure:
	cmake -B $(BUILD_DIR) -S . $(CMAKE_FLAGS)

build: configure
	cmake --build $(BUILD_DIR)

run: build
	@echo "--- Запуск MainApp ---"
	$(BUILD_DIR)/main_app

clean:
	rm -rf $(BUILD_DIR)
