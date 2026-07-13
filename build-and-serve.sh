#!/usr/bin/env bash
echo Building Website
if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" || "$OS" == "Windows_NT" ]]; then
    ./ci/build.cmd BuildMultiPackageListing --root ci --list-publish-directory ./local-build --package-listing-source-folder .
else
    ./ci/build.sh BuildMultiPackageListing --root ci --list-publish-directory ./local-build --package-listing-source-folder .

fi
./serve.sh
