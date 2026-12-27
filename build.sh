#!/bin/bash

function yes_or_no () {
  while true
  do
    read -p "$* [y/N]: " yn
    case $yn in
      [Yy]*) return 0 ;;
      [Nn]*) return 1 ;;
      *)
      return 1 ;;
    esac
  done
}

docker build -t dexed-builder . || exit 1

TMP_NAME="plugin-builder-$RANDOM"
docker create --name "$TMP_NAME" dexed-builder

rm -rf ./Release
if docker cp "$TMP_NAME":/app/build/source/Dexed_artefacts/Release ./Release; then
    echo "Build artifacts copied successfully."
else
    echo "Error: Failed to copy artifacts!"
    docker rm -f "$TMP_NAME"
    exit 1
fi

docker rm -f "$TMP_NAME"
yes_or_no "Remove the builder image?" && docker rmi dexed-builder
