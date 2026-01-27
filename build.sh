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

docker build -t dexed-builder .

rm -rf ./Release
docker create --name dexed-tmp dexed-builder
docker cp dexed-tmp:/app/build/Source/Dexed_artefacts/Release ./Release
docker rm dexed-tmp

yes_or_no "Remove the builder image?" && docker rmi dexed-builder
