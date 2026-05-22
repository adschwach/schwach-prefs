#!/bin/bash

# Beta functions that may need further development, use with caution and expect turbulence

function beta_json-lines-to-str-array {
    local json='[';
    local lines=$(cat </dev/stdin)
    
    for line in ${lines}; do 
        json+="\"${line}\","
    done

    echo "${json%?}]"
}

function beta_json-for-array-loop {
    if [[ "$(echo $1 | jq 'type == "array"')" != "true" ]]; then
        echo "Input is not an array!" >&2
        return 1
    fi

    echo "Hint: Use \$jelem & \$i in passed command to work with specific elements and indexes" >&2

    local arr_length=$(echo $1 | jq length)

    for (( i=0; i<arr_length; i++ )); do
        local jelem=$(echo $1 | jq --compact-output .[${i}])
        eval "${2}"
    done
}

# Appends json array elements to a file
function deleteme-append-json-arr-elements {
    local inFile=${1}
    local appendFile=${2}

    local RANGE_MAX=$(jq '. | length' ${inFile})

    for (( i=0; i <RANGE_MAX; i++ )); do
        echo ",$(jq --compact-output ".[${i}]" ${inFile})" >> ${appendFile}
    done
}
