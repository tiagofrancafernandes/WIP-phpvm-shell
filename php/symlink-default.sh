#!/bin/bash

SCRIPT_DIR=$(dirname $(readlink -f "$0"))

cd "${SCRIPT_DIR}"

DEFAULT_VERSION_FILE="${SCRIPT_DIR}/../$(cat default)/php"

if [ -f "${DEFAULT_VERSION_FILE}" ]; then
    if [ -f ./bin/php ]; then
        rm ./bin/php
    fi
    ln -s "${DEFAULT_VERSION_FILE}" ./bin/php

    if [ -f ./bin/default ]; then
        rm ./bin/default
    fi
    ln -s "${DEFAULT_VERSION_FILE}" ./bin/default

    echo -e "DEFAULT_VERSION: ${DEFAULT_VERSION_FILE}"
fi
