#!/bin/bash
# Replace mpaaRating == null & tvRating == null with default values for all scheduleEvents in all Static data files in the current directory
echo '{"items":[{"field1":null,"field2":null},{"field1":"notnull","field2":null},{"field1":null,"field2":"notnull"},{"field1":"notnull","field2":"notnull"}]}' | \
jq '.items[].field1 //= "REPLACED_VALUE1" | .items[].field2 //= "REPLACED_VALUE2"'
