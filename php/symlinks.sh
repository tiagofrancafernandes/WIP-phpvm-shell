#!/bin/bash

SCRIPT_DIR=$(dirname $(readlink -f "$0"))
cd "${SCRIPT_DIR}"

for file in $(find "${SCRIPT_DIR}/php*" -type f -name 'php'|awk '{print $1}'); do
    VERSION=$(echo "$file" | egrep -o 'php[0-9]\.[0-9]')

    if [ -f "${SCRIPT_DIR}/bin/${VERSION}" ]; then
        rm "${SCRIPT_DIR}/bin/${VERSION}"
    fi

    ln -s "${SCRIPT_DIR}/../${file}" "${SCRIPT_DIR}/bin/${VERSION}"
done

if [ -f "./symlink-default.sh" ]; then
    bash "./symlink-default.sh"
fi
