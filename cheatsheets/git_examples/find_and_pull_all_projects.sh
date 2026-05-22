#!/bin/bash

# First, specify what directory to search for git projects - Mine is usually ${HOME}/development
dev_dir="${HOME}/development"

# Declare a function for the feature
function find_and_pull_all_projects {
    
    # Track skipped projects
    skipped_projects=()

    for dir in $(find "${1}" -type d -name '.git'); do 
        echo; #newline for readability

        # Later git commands need the project directory for arg -C, not the .git directory so update the value of $dir
        dir="$(realpath ${dir}/..)"
        proj="$(basename ${dir})"
        
        # We don't want to attempt a pull if we have changes: Count the changes and set to $changeCount
        changeCount="$(git -C "${dir}" diff | grep "^[-|+].*$" -c)"; 
        echo "${changeCount} changes - ${dir}"; 
        
        
        if [[ "${changeCount}" == "0" ]]; then 
            echo "Pulling ${proj}";
            git -C ${dir} pull --all;
        else
            echo "Skipping ${proj}";
            skipped_projects+=("${dir}")
        fi;
    done

    # Print details about skipped projects
    echo "The following projects were skipped because they had changes:"
    for dir in ${skipped_projects[@]}; do
        echo "  - ${dir}"
    done
}

# Call the function
find_and_pull_all_projects $dev_dir
