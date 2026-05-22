#!/bin/bash
# Merges the items array from two separate files using the -s slurp flag to combine the file contents into a single document


# Example using stdin
json1='{"items":[{"id":1}]}'
json2='{"items":[{"id":1}]}'
echo "${json1} ${json2}" | jq -s '[.[].items]|flatten'

# Example using files.
json1='{"items":[{"id":1}]}' && \
json2='{"items":[{"id":1}]}' && \
echo ${json1} > /tmp/example_file1.json && \
echo ${json2} > /tmp/example_file2.json && \
jq -s '[.[].items]|flatten' /tmp/example_file1.json /tmp/example_file2.json && \
rm /tmp/example_file1.json /tmp/example_file2.json ## cleanup the temp files
