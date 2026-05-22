#!/bin/bash

# Remove carriage returns from input string
echo ${INPUT_STRING} | tr -d '\r'

# Remove newlines from input string
echo ${INPUT_STRING} | tr -d '\n'
