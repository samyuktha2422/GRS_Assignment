#!/bin/bash

OUTPUT="MT24134_Part_D_CSV.csv"
echo "Program,Worker,Count,CPU%,Time(s)" > $OUTPUT

run_test () {
    PROGRAM=$1
    WORKER=$2
    COUNT=$3

    ( /usr/bin/time -p ./$PROGRAM $WORKER $COUNT ) 2> time.txt &
    PID=$!

    sleep 1
    CPU=$(top -l 1 -pid $PID | awk '/CPU usage/ {print $3}' | sed 's/%//')

    wait $PID
    TIME=$(grep real time.txt | awk '{print $2}')

    echo "$PROGRAM,$WORKER,$COUNT,$CPU,$TIME" >> $OUTPUT
}

# Program A: processes 2–5
for p in 2 3 4 5
do
    run_test progA cpu $p
done

# Program B: threads 2–8
for t in 2 3 4 5 6 7 8
do
    run_test progB cpu $t
done