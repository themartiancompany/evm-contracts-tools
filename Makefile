# SPDX-License-Identifier: AGPL-3.0

#    -----------------------------------------------------
#    Copyright © 2024, 2025, 2026  Pellegrino Prevete
#
#    All rights reserved
#    -----------------------------------------------------
#
#    This program is free software: you can redistribute
#    it and/or modify it under the terms of the
#    GNU Affero General Public License as published by
#    the Free Software Foundation, either version 3 of
#    the License, or (at your option) any later version.
#
#    This program is distributed in the hope that it
#    will be useful, but WITHOUT ANY WARRANTY;
#    without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#    See the GNU Affero General Public License for
#    more details.
#
#    You should have received a copy of the
#    GNU Affero General Public License
#    along with this program.
#    If not, see <https://www.gnu.org/licenses/>.

SHELL ?= bash
_VERSION ?= 0.0.0
_PROJECT=dogeos
_GHPAGES_CUSTOM_DOMAIN ?= true
_DOMAIN_ROOT ?= humaninstrumentalityproject.org
_DOMAIN ?= $(_PROJECT).$(_DOMAIN_ROOT)
_GITHUB_NS ?= themartiancompany
_GHPAGES_HTTP_URL ?= https://$(_GITHUB_NS).github.io/$(_PROJECT)
_HTTP_URL ?= https://$(_DOMAIN)
HTML_GENERATOR ?= pandoc
_NPM ?= true
PREFIX ?= /usr/local
_PROJECT=evm-contracts-tools
_PROJECT_NPM=$(_PROJECT)
DATA_DIR=$(DESTDIR)$(PREFIX)/share
DOC_DIR=$(DATA_DIR)/doc/$(_PROJECT)
BIN_DIR=$(DESTDIR)$(PREFIX)/bin
LIB_DIR=$(DESTDIR)$(PREFIX)/lib/$(_PROJECT)
MAN_DIR?=$(DATA_DIR)/man
BUILD_DIR=build

_INSTALL_FILE=\
  install \
    -vDm644
_INSTALL_DIR=\
  install \
    -vdm755
_INSTALL_EXE=\
  install \
    -vDm755
_MAKE_EXE=\
  chmod \
    755
_MAKE_LINK=\
  ln \
    -sv

MD_FILES=\
  $(wildcard \
      *.md)
RST_FILES=\
  $(wildcard \
      *.rst)

_BASH_FILES=\
  evm-contract-bytecode-get \
  evm-contract-call \
  evm-contract-deployer-get \
  evm-contract-deployment-abi \
  evm-contract-deployment-address \
  evm-contract-deployment-bytecode \
  evm-contract-deployment-compiler-output \
  evm-contract-deployment-networks \
  evm-contract-deployment-versions \
  evm-contract-deployments-dir
_NODE_FILES=\
  address-check \
  bytecode-creation-get \
  bytecode-runtime-get \
  contract-get \
  deployer-get \
  deployer-verify \
  evm-contract-call-dynamic \
  evm-contract-call-static

_BUILD_TARGETS:=\
  html \
  man \
  scripts
_BUILD_TARGETS_ALL:=\
  all \
  $(_BUILD_TARGETS)
_CHECK_TARGETS:=\
  shellcheck
_CHECK_TARGETS_ALL:=\
  check \
  $(_CHECK_TARGETS)
_CLEAN_TARGETS_ALL:=\
  clean
_INSTALL_SCRIPTS_TARGETS:=\
  install-bash-scripts \
  install-node-scripts
INSTALL_DOC_TARGETS=\
  install-doc \
  install-man
_INSTALL_TARGETS:=\
  install-scripts \
  $(_INSTALL_DOC_TARGETS)
_INSTALL_TARGETS_ALL=\
  install \
  $(_INSTALL_TARGETS) \
  $(_INSTALL_SCRIPTS_TARGETS) \
  install-npm
_PREPARE_TARGETS:=\
  prepare-man \
  prepare-scripts
_PREPARE_TARGETS_ALL:=\
  prepare \
  $(_PREPARE_TARGETS)
_PUBLISH_TARGETS:=\
  gh-pages \
  publish-gh-pages
_UNINSTALL_TARGETS:=\
  uninstall-man
_UNINSTALL_TARGET_ALL:=\
  $(_UNINSTALL_TARGETS) \
  uninstall
_PHONY_TARGETS:=\
  $(_BUILD_TARGETS_ALL) \
  $(_CHECK_TARGETS_ALL) \
  $(_CLEAN_TARGETS_ALL) \
  $(_INSTALL_TARGETS_ALL) \
  $(_PREPARE_TARGET_ALL) \
  $(_PUBLISH_TARGET_ALL) \
  $(_UNINSTALL_TARGETS_ALL)

all: scripts man

clean:

	rm \
	  -rf \
	  "$(BUILD_DIR)"

check: shellcheck

shellcheck:

	shellcheck \
	  -s \
	    "bash" \
	  $(_BASH_FILES)

prepare: prepare-man prepare-scripts

prepare-man:

	git \
	  submodule \
	    update \
	    --init \
	      "man" || \
	true

prepare-scripts:

	git \
	  submodule \
	    update \
	    --init \
	      "$(_PROJECT)/nodejs" || \
	true

html:

	make \
	  prepare-man
	mkdir \
	  -p \
	  "build"
	sed \
	  "s/insert.version.here/$(_VERSION)/g" \
	  "variables.rst" > \
	  "build/variables.rst"; \
	_HTTP_URL="$(_HTTP_URL)"; \
	if [[ "$(_GHPAGES_CUSTOM_DOMAIN)" == "true" ]]; then \
	  _MAN_URL="$(_GHPAGES_HTTP_URL)"; \
	fi; \
	sed \
	  "s|insert.domain.here|$${_HTTP_URL}|g" \
	  -i \
	  "build/variables.rst"; \
	cp \
	  -r \
	  "COPYING" \
	  $(MD_FILES) \
	  $(RST_FILES) \
	  *".html" \
	  *".tags" \
	  "build"; \
	cp \
	  "$${PWD}/man/dark-mode.css" \
	  "build/dark-mode.html"; \
	for _file in *"tags.html"; do \
	  sed \
	    "s|insert.domain.here|$${_HTTP_URL}|g" \
	    -i \
	    "build/$${_file}"; \
	done; \
	make \
	  build-html-md-$(HTML_GENERATOR); \
	make \
	  build-html-rst-$(HTML_GENERATOR); \
	cp \
	  "build/README.html" \
	  "build/index.html"; \
	rm \
	  -vf \
	  "$${PWD}/build/"*.md \
	  "$${PWD}/build/"*.rst;

build-html-md-pandoc:

	cd \
	  "build"; \
	for _file in $(MD_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  sed \
	    "s/.md)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  sed \
	    "s/.rst)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  cat \
	    "$${PWD}/$${_file%.md}.tags" \
	    "$${PWD}/$${_file}" > \
	    "$${PWD}/$${_file%.md}.web.md"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file%.md}.web.md" \
	    -H \
	      "$${PWD}/$${_file%.md}.tags.html" \
	    -H \
	      "dark-mode.html" \
	    -V \
	      title:"" \
	    -o \
	      "$${PWD}/$${_file%.md}.html"; \
	done

build-html-rst-pandoc:

	cd \
	  "build"; \
	for _file in $(DOCS_RST_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  rst2html \
	    "$${PWD}/$${_file}" \
	    "$${PWD}/$${_file%.rst}.html"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file}" \
	    -H \
	      "$${PWD}/$${_file%.rst}.tags.html" \
	    -H \
	      "dark-mode.html" \
	    -o \
	      "$${PWD}/$${_file%.rst}.html"; \
	done

gh-pages:

	make \
	  html
	git \
	  clone \
	    "https://github.com/$(_GITHUB_NS)/$(_PROJECT)" \
	    --branch \
	      "gh-pages" \
	    "build" || \
	true; \
	git \
	  init \
	    "build" \
	    --initial-branch \
	      "gh-pages" || \
	true; \
	git \
	  -C \
	    "build" \
	  remote \
	    add \
	      "origin-$(_GITHUB_NS)" \
	      "github:$(_GITHUB_NS)/$(_PROJECT)" || \
	true; \
	git \
	  -C \
	    "build" \
	  pull \
	    "origin-$(_GITHUB_NS)" \
	      "gh-pages" || \
	true; \
	cd \
	  build; \
	git \
	  add \
	    "COPYING" \
	    *".html"; \
	git \
 	  commit \
	    -a \
	    -S \
	    -m \
	    "Build HTML pages."


scripts:

	make \
	  prepare

man:

	make \
	  prepare
	mkdir \
	  -p \
	  "build/man"
	cd \
	  "man"; \
	make \
	  man
	cp \
	  "man/build/"* \
	  "build/man"

build-npm:

	git \
	  submodule \
	    update \
	    --init \
	      "$(_PROJECT)/nodejs" || \
	true
	cd \
	  "$(_PROJECT)/nodejs"; \
	make \
	  build-npm
	mv \
	  "build" \
	  "../.."

install: $(_INSTALL_TARGETS)

install-scripts: $(_INSTALL_SCRIPTS_TARGETS)

install-bash-scripts:

	for _file in $(_BASH_FILES); do \
	  $(_INSTALL_EXE) \
	    "$(_PROJECT)/bash/$${_file}" \
	    "$(BIN_DIR)/$${_file}"; \
	done

install-node-scripts:

	_node_submodule="$$( \
          ls \
	    "$(_PROJECT)/nodejs")"; \
	if [[ "$${_node_submodule}" == "" ]]; then \
	  git \
	    submodule \
	      update \
	      --init \
	        "$(_PROJECT)/nodejs"; \
	fi
	if [[ "$(_NPM)" == "false" ]]; then \
	  $(_INSTALL_DIR) \
	    "$(LIB_DIR)/nodejs"; \
	  cp \
	    -r \
	    $$(printf \
	         "${PWD}/$(_PROJECT)/nodejs/%s " \
	         $$(cat \
	              "$(_PROJECT)/nodejs/package.json" | \
	              jq \
	                --raw-output \
	                '.files[]')) \
	    "$(LIB_DIR)/nodejs"; \
	  for _file in "$(_PROJECT)/nodejs/lib/"*; do \
	    _name="$$( \
	      basename \
	        "$${_file}")"; \
	    rm \
	      "$(LIB_DIR)/$${_name}"; \
	    $(_MAKE_LINK) \
	      "$(PREFIX)/lib/$(_PROJECT)/nodejs/lib/$${_name}" \
	      "$(LIB_DIR)/$${_name}" || \
	      true; \
	  done; \
	  $(_MAKE_EXE) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/lib/evm-contract-call-static"; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/lib/evm-contract-call-static" \
	    "$(BIN_DIR)/evm-contract-call-static" || \
	    true; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/libevm-contract-call-static" \
	    "$(BIN_DIR)/evm-contract-call-static.js" || \
	    true; \
	  $(_MAKE_EXE) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/lib/evm-contract-call-dynamic"; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/lib/evm-contract-call-dynamic" \
	    "$(BIN_DIR)/evm-contract-call-dynamic" || \
	    true; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/lib/evm-contract-call-dynamic" \
	    "$(BIN_DIR)/evm-contract-call-dynamic.js" || \
	    true; \
	  $(_MAKE_EXE) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/lib/address-check"; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/lib/address-check" \
	    "$(BIN_DIR)/ethereum-address-validate" || \
	    true; \
	  $(_MAKE_EXE) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-call"; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-call" \
	    "$(BIN_DIR)/evm-contract-call.js" || \
	    true; \
	  $(_MAKE_EXE) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployment-address"; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployment-address" \
	    "$(BIN_DIR)/evm-contract-deployment-address.js" || \
	    true; \
	  $(_MAKE_EXE) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployment-abi"; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployment-abi" \
	    "$(BIN_DIR)/evm-contract-deployment-abi.js" || \
	    true; \
	  $(_MAKE_EXE) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployment-bytecode"; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployment-bytecode" \
	    "$(BIN_DIR)/evm-contract-deployment-bytecode.js" || \
	    true; \
	  $(_MAKE_EXE) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployment-compiler-output"; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployment-compiler-output" \
	    "$(BIN_DIR)/evm-contract-deployment-compiler-output.js" || \
	    true; \
	  $(_MAKE_EXE) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployment-compiler-output"; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployment-networks" \
	    "$(BIN_DIR)/evm-contract-deployment-networks.js" || \
	    true; \
	  $(_MAKE_EXE) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployment-versions"; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployment-versions" \
	    "$(BIN_DIR)/evm-contract-deployment-versions.js" || \
	    true; \
	  $(_MAKE_EXE) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployments-dir"; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/$(_PROJECT)/nodejs/evm-contract-deployments-dir" \
	    "$(BIN_DIR)/evm-contract-deployments-dir.js" || \
	    true; \
	  if [[ ! -d "$(DESTDIR)$(PREFIX)/lib/node_modules/$(_PROJECT_NPM)" ]]; then \
	    ln \
	      -s \
	      "$(PREFIX)/lib/$(_PROJECT)/nodejs" \
	      "$(DESTDIR)$(PREFIX)/lib/node_modules/$(_PROJECT_NPM)"; \
	  fi; \
	elif [[ "$(_NPM)" == "true" ]]; then \
	  make \
	    install-npm; \
	  ln \
	   -s \
	   "$(PREFIX)/lib/node_modules/$(_PROJECT_NPM)" \
	   "$(LIB_DIR)/nodejs"; \
	fi

install-doc:

	$(_INSTALL_FILE) \
	  $(DOC_FILES) \
	  -t \
	  "$(DOC_DIR)/"

install-man:

	cd \
	  "man"; \
	  make \
	    install-man

install-npm:

	git \
	  submodule \
	    update \
	    --init \
	      "$(_PROJECT)/nodejs" || \
	true
	cd \
	  "$(_PROJECT)/nodejs"; \
	make \
	  install-npm

publish: publish-gh-pages

publish-gh-pages:

	make \
	  "gh-pages"; \
	cd \
	  "build"; \
	git \
	  push \
	    "origin-$(_GITHUB_NS)" \
	    "gh-pages" \
	    --force

uninstall-man:

	make \
	  prepare
	cd \
	  "man"; \
	make \
	  uninstall-man

.PHONY: $(_PHONY_TARGETS)
