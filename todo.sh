#!/bin/bash
#no args, do nothing
if [[ $# -lt 1 ]]; then 
  exit
fi

#initialize todo file, or read it in if it already exists (home dir)
readonly todofile=~/.todo
declare -A tasklist
declare -a cline #command line
if [[ -e $todofile ]]; then
  #echo "todo file found!"
  while IFS=':' read -r task status; do
    #read lines here
    #line format will just be: todo-item-name:status (todo, doing, done)
    #bash has available.
    tasklist[$task]=$status
    #echo "this is the line: $task, $status"
  done < $todofile 
  #echo ${!tasklist[@]} ${tasklist[@]}
else
  touch $todofile 
  echo "todo file not found! empty todo file created."
fi


#read parms here, refer to bash special parameters from GNU manual
echo "$*"
echo "$#"
echo "$1"

#interpret first argument, it's either a new item or a command
case $1 in
asdf)
  echo "asdf matched";;
-[A-Za-z]*)
  echo "flag matched";;
esac

#interpret parms here

