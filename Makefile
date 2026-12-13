# Source builds only. No installation or media deployment is performed.
.DEFAULT_GOAL := all
BUILD_DIR ?= $(CURDIR)/.build/modern
RUBY ?= ruby
SLANGC ?= slangc
SLANGBUILD ?= slangbuild
AILZ80ASM ?= AILZ80ASM
export SLANGC SLANGBUILD AILZ80ASM
export BUILD_DIR
SLASH_KERNEL_OUTPUT = $(BUILD_DIR)/kernel
SLASH_MUSIC_ROOT ?=
export SLASH_KERNEL_OUTPUT SLASH_MUSIC_ROOT
COMMANDS := $(shell $(RUBY) tools/list_commands.rb)
.PHONY: commands list-commands
list-commands:
	@echo $(COMMANDS)

commands: $(addprefix command-,$(COMMANDS))

.PHONY: all shells shell4000 shell6000 kernel check
all: shells kernel engines commands messages check
shells: shell4000 shell6000
shell4000:
	$(RUBY) tools/build_shell.rb --output-dir "$(BUILD_DIR)/shell4000"
shell6000:
	$(RUBY) tools/build_basic_shell.rb --output-dir "$(BUILD_DIR)/shell6000"
kernel:
	$(RUBY) src/slash/kernel/build.rb

command-%:
	$(RUBY) tools/build_command.rb $*

.PHONY: engines
engines: engine-sound engine-midi engine-midi-transport engine-file
engine-%:
	$(RUBY) tools/build_engine.rb $*

.PHONY: samples
samples:
	$(RUBY) tools/build_sound_data.rb
command-drvsnd: engine-sound engine-midi
command-drvmidi: engine-midi-transport
engine-file: kernel
command-drvfile: engine-file
command-snddual command-sndrepl command-sndfx: samples
command-sndplay command-sndmon: samples

# External project; invoked only by an explicit command-mmlc target, never all/check.
command-mmlc:
	$(RUBY) tools/build_mmlc.rb

.PHONY: messages
messages:
	$(RUBY) tools/build_message_catalog.rb

check: shells kernel engines commands messages
	$(RUBY) tools/check_build.rb

.PHONY: manual stage
manual:
	$(RUBY) tools/manual.rb

stage: all
	$(RUBY) tools/build_stage.rb
-include build-config/manual.local.mk

# BASICから呼び出すFD1用データディスク。BASIC原版は入力しない。
.PHONY: disk6000 package6000
disk6000: all
	$(RUBY) tools/build_disk6000.rb

package6000:
	$(RUBY) tools/check_build.rb
	$(RUBY) tools/build_disk6000.rb

# 配布用のオフライン生成画面。利用者側にRubyは不要。
SETUP_WEB ?= ../mz2500-emu-core/web
SETUP_OUT ?= dist/offline-setup
.PHONY: package-setup
package-setup: stage manual
	$(RUBY) tools/package_offline_setup.rb "$(SETUP_WEB)" "$(SETUP_OUT)"
