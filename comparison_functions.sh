#!/bin/bash

function calc-average-from-space-delimited-values { expr $(IFS=+; echo "$((${*}))") \/ $# ; }
function calc-average-from-file { calc-average-from-space-delimited-values $(cat $1 | xargs) ; }
function millis_timestamp { echo $(($(date +%s%N)/1000000)) ; }

function record-execution-times {
    # Check for record_file Variable
    if [ -z "$1" ]; then
        echo "\$record_file must be specified in the first argument!"
        exit 1
    fi
    local record_file=${1}

    # Check for executions Variable
    if [ -z "$2" ]; then
        echo "Number of executions must be specified in the second argument!"
        exit 1
    fi
    local executions=${2}

    # Check for command_str Variable
    if [ -z "$3" ]; then
        echo "\$command_str must be specified in the third argument!"
        exit 1
    fi
    local command_str=${3}

    ### BEGIN ###
    echo -e "\n${record_file}:"

    # Clear record_file if it already exists
    echo -n "" > ./${record_file}

    # Loop once for every execution to measure
    for (( i=1; i <=executions; i++ )); do 
        start=$(millis_timestamp)
        
        eval "${command_str}" > ./last_request
        
        execution_time=$(expr $(millis_timestamp) - ${start})
        echo ${execution_time} >> ./${record_file}
        echo -e "\t${i}: ${execution_time}"
        sleep .5
    done
}

