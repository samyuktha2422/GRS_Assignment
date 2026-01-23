#!/bin/bash

OUTPUT="MT24134_Part_C_CSV.csv"
echo "Program,Worker,CPU%,DiskIO,Time(s)" > $OUTPUT

run_test () {
    PROGRAM=$1
    WORKER=$2
    # to run program in background
    ( /usr/bin/time -p ./$PROGRAM $WORKER ) 2> time.txt &
    PID=$!
    sleep 1
    # CPU usage from top (single snapshot)
    CPU=$(top -l 1 -pid $PID | awk '/CPU usage/ {print $3}' | sed 's/%//')
    # Disk IO snapshot
    IO=$(iostat 1 2 | tail -1 | awk '{print $6}')
    wait $PID
    TIME=$(grep real time.txt | awk '{print $2}')

    echo "$PROGRAM,$WORKER,$CPU,$IO,$TIME" >> $OUTPUT
}

run_test progA cpu
run_test progA mem
run_test progA io
run_test progB cpu
run_test progB mem
run_test progB io