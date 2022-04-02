#!/bin/bash
#no args, do nothing
if [[ $# -lt 1 ]]; then 
  #Need to print usage instructions here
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
#echo "$*"
#echo "$#"
#echo "$1"

#interpret first argument, it's either a new item or a command
case $1 in
[A-Za-z]*)
  #if there's no flag and only 1 argument I can assume that this is an item
  #that needs to be added to the todo list
  echo "A-Za-z matched";;
-[A-Za-z]*)
  declare func=${1:1} #How the fuck would anyone unfamiliar with bash read this
  #4 different options - list, move to todo, move to done, move to doing
  case "$func" in
  l|list)
    #need a better way to list this
    for task in ${!tasklist[@]}; do
      echo $task "-" ${tasklist[$task]}
    done
    echo "tasks listed!";;
  "done")
    #need to check number of args here
    echo "done?"
    tasklist[$2]="done";;
  doing)
    tasklist[$2]="doing";;
  todo)
    tasklist[$2]="todo";;
  esac
;;
esac

#write array out to file
