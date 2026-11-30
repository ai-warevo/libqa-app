# libqa-app — 4 toolchain configs × Release/Debug = 8 builds
# Linux/macOS: gcc, clang-libcxx, clang-libstdcxx
# Windows:     msvc  (requires VS 2026+ environment)
CMAKE  = cmake
NINJA  = ninja

TOOLCHAINS := gcc clang-libcxx clang-libstdcxx msvc

GCC_CXX      = g++
CLANG_CXX    = clang++-22
CLANG_LIBCXX_FLAGS      = -stdlib=libc++
CLANG_LIBSTDCXX_FLAGS   = -stdlib=libstdc++
MSVC_CXX_FLAGS          = /std:c++latest /experimental:module

# Build dirs
BUILDS := $(TOOLCHAINS:%=%-build)
RELEASE_BUILDS := $(TOOLCHAINS:%=%-release)
DEBUG_BUILDS   := $(TOOLCHAINS:%=%-debug)

.PHONY: all run clean $(TOOLCHAINS) $(RELEASE_BUILDS) $(DEBUG_BUILDS)

all: gcc clang-libcxx clang-libstdcxx

# ── helpers ──────────────────────────────────────────────────────
define TOOLCHAIN_RULE
$(1): $(1)-release
$(1)-release: $(1)-release-build
	@echo "→ $(1) Release"
$(1)-debug: $(1)-debug-build
	@echo "→ $(1) Debug"
$(1)-release-build:
	@echo "=== $(1) Release ==="
	$(CMAKE) -S . -B $(1)-release-build -G Ninja \
		-DCMAKE_CXX_COMPILER=$(if $(filter gcc,$(1)),$(GCC_CXX),$(if $(filter clang-libcxx clang-libstdcxx,$(1)),$(CLANG_CXX),cl)) \
		-DCMAKE_CXX_FLAGS="$(if $(filter clang-libcxx,$(1)),$(CLANG_LIBCXX_FLAGS)) $(if $(filter clang-libstdcxx,$(1)),$(CLANG_LIBSTDCXX_FLAGS)) $(if $(filter msvc,$(1)),$(MSVC_CXX_FLAGS))"
	$(NINJA) -C $(1)-release-build
$(1)-debug-build:
	@echo "=== $(1) Debug ==="
	$(CMAKE) -S . -B $(1)-debug-build -G Ninja \
		-DCMAKE_CXX_COMPILER=$(if $(filter gcc,$(1)),$(GCC_CXX),$(if $(filter clang-libcxx clang-libstdcxx,$(1)),$(CLANG_CXX),cl)) \
		-DCMAKE_CXX_FLAGS="$(if $(filter clang-libcxx,$(1)),$(CLANG_LIBCXX_FLAGS)) $(if $(filter clang-libstdcxx,$(1)),$(CLANG_LIBSTDCXX_FLAGS)) $(if $(filter msvc,$(1)),$(MSVC_CXX_FLAGS))" \
		-DCMAKE_BUILD_TYPE=Debug
	$(NINJA) -C $(1)-debug-build
endef

$(foreach tc,$(TOOLCHAINS),$(eval $(call TOOLCHAIN_RULE,$(tc))))

# ── run ──────────────────────────────────────────────────────────
# `gcc` → `gcc-release` → builds `gcc-release-build/`
BIN_DIR = gcc-release-build
ifeq ($(OS),Windows_NT)
EXE = .exe
endif
run: gcc
	./$(BIN_DIR)/main_app$(EXE)

# ── clean ────────────────────────────────────────────────────────
clean:
	rm -rf $(BUILDS)
