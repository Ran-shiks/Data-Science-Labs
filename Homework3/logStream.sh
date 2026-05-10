#!/bin/bash

#
#       This script starts a server at port 7777 - client
#	can connect to receive the data stream.
#
#	Starting the script:	./logStream.sh 
#
#	The stream consists of random text lines (1 line per second)
#	Output is saved at /tmp/logdata
#
#       Software is distributed without any warranty;
#       bugs should be reported to antonio.pecchia@unisannio.it
#
#

rm -f /tmp/logdata
touch /tmp/logdata

# remove nc PID from previous run, if any 

echo ""
echo "Starting log stream sever at port 7777."


PID=`ps aux | grep " 7777"| awk '{print $2}'`
kill -9 $PID &> /dev/null

#starts the the server

tail -f /tmp/logdata | nc -lk 7777 &
DATE=`date`
echo "Server started on $DATE."
echo ""

TAIL_NC_PID=$!

RANGE=10
# some random messages
declare -a msg=("this is a test line" 
		"a new line" 
		"hello world" 
		"this is an error" 
		"this is a failure line" 
		"everything is fine"
		"another stream line"
		"log generator doing its job"
		"maybe this is an error"
		"test program")


while [ 1 ]
do
	index=$RANDOM
	let "index %= $RANGE"

	DATE=`date`

	echo "$DATE $USER ${msg[$index]}"
	echo "$DATE $USER ${msg[$index]}" >> /tmp/logdata

	sleep 1
done


kill $TAIL_NC_PID
