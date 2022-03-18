#!/bin/bash
#initialize todo file, or read it in if it already exists (home dir)
if [[ -e ~/.todo ]]; then
  echo "todo file found!"
  #I don't know how to work with files in bash
  #input redirection dummy
else
  echo "todo file not found!"
  touch ~/.todo
fi

