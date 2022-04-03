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
  if [[ ${tasklist[$1]} ]]; then
    echo $1 "already listed."
  else
    echo $1 "listed."
    tasklist[$1]="todo"
  fi
  ;;
  #echo ${!tasklist[@]};;
  #echo "A-Za-z matched";;
-[A-Za-z]*)
  declare func=${1:1} #How the fuck would anyone unfamiliar with bash read this
  case "$func" in
  l|list)
    #need a better way to list this
    for task in ${!tasklist[@]}; do
      echo $task "-" ${tasklist[$task]}
    done
    echo "tasks listed!";;
  "done")
    #need to check number of args here
    if [[ $# -ne 2 ]]; then 
      #need print usage function
      echo "wrong usage"
    else
      #check if task exists, if it does - mark it as done
      if [[ ${tasklist[$2]} ]]; then
        tasklist[$2]="done" #this won't do anything until the write-out is done
        echo $2 "done!"
      else
        echo $2 "isn't a listed task."
      fi
    fi 
    ;;
  doing)
     if [[ $# -ne 2 ]]; then 
      #need print usage function
      echo "wrong usage"
    else
      #check if task exists, if it does - mark it as doing
      if [[ ${tasklist[$2]} ]]; then
        tasklist[$2]="doing" #this won't do anything until the write-out is done
        echo $2 "underway!"
      else
        echo $2 "isn't a listed task."
      fi
    fi
    ;;
  todo)
    if [[ $# -ne 2 ]]; then 
      #need print usage function
      echo "wrong usage"
    else
      #check if task exists, if it does - mark it as todo
      if [[ ${tasklist[$2]} ]]; then
        tasklist[$2]="todo"
      else
        echo $2 "isn't a listed task."
      fi
    fi 
    ;;
  delete)
    if [[ $# -ne 2 ]]; then 
      #need print usage function
      echo "wrong usage"
    else
      if [[ ${tasklist[$2]} ]]; then
        unset tasklist[$2]
      else
        echo $2 "isn't a listed task."
      fi
    fi
    ;;
  esac
;;
esac

#remove old todofile, this is inefficent
rm $todofile
touch $todofile
#write array out to file
for task in ${!tasklist[@]}; do
  #printf "${task}:${tasklist[$task]}\n"
  printf "$task:${tasklist[$task]}\n" >> $todofile
done
