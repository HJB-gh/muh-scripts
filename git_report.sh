#!/bin/bash
echo "starting report script"
raw_git_output=`git log --shortstat --pretty='%cN' | awk 'NF > 0'`
#put the stats and name for each commit on the same line, then sort the lines
sorted_output=`echo "$raw_git_output" | awk 'BEGIN {line="";} 
                                     !/^ / {if(line=="" || !match(line, $0)) {line = $0}} 
                                      /^ / {print line "|" $1 "|" $4 "|" $6; line=""}' | 
               sort`
#echo "$sorted_output"
echo "`echo "$sorted_output" | awk 'BEGIN {name=""; files=0; ins=0; dels=0}
                                   { split($0, buf, "|"); 
                                    if(name=="" || match(name, buf[1])){
                                    if(name==""){name=buf[1]}#should deal with first line
                                             files+=buf[2]; ins+=buf[3]; dels+=buf[4];
                                           }
                                           else
                                           {
                                      print(name "," files "," ins "," dels "," ins-dels);
                                            name=buf[1]; files=0; ins=0; dels=0;
                                           }}
                              END{print(name "," files "," ins "," dels "," ins-dels);}'`"
# while(!match("#", $i)) {inName= inName $i; i++} print(inName)
#   
