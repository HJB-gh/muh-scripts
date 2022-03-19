#!/bin/bash
#initialize todo file, or read it in if it already exists (home dir)
readonly todofile=~/.todo
declare -A tasklist
if [[ -e $todofile ]]; then
  #echo "todo file found!"
  while IFS=':' read -r task status; do
    #read lines here
    #line format will just be: todo-item-name:status (todo, doing, done)
    #read each line into an array of tuples? I don't what builtin structures
    #bash has available.
    tasklist[$task]=$status
    #echo "this is the line: $task, $status"
  done < $todofile 
  #echo ${!tasklist[@]} ${tasklist[@]}
else
  touch $todofile 
  echo "todo file not found! empty todo file created."
fi

#interpret parms here

