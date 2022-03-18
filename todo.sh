#!/bin/bash
#initialize todo file, or read it in if it already exists (home dir)
if [[ -e ~/.todo ]]; then
  echo "todo file found!"
  #I don't know how to work with files in bash
  #input redirection dummy
  while IFS= read -r line; do
    #read lines here
    #line format will just be: todo-item-name:status (todo, doing, done)
    #read each line into an array of tuples? I don't what builtin structures
    #bash has available.
  done < ~/.todo
else
  echo "todo file not found!"
  touch ~/.todo
fi

