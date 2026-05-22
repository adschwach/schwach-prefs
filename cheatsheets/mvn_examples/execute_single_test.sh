#!/bin/bash

# From the root of the project
mvn -pl internal -am -DfailIfNoTests=false -Dtest=DvrServiceV3Test#fullDvrServiceMethodTest_scheduleRecording01 test

# -pl internal
#  Specifies which module the test is in. Only required if project has multiple modules

# -am
#  Tells maven to build any other modules the specified module depends on. 
#  Without this option, compilation may fail with missing depenencies or imports
#  Not required for single module projects

# -DfailIfNoTests=false
#  Tells maven not to fail the entire operation if there are no tests.
#  This is required when working with the multi-module options because no tests will run except the specified one in the other modules
#  The build will fail if that happens and this flag tells maven to ignore it and not fail.
#  Only required when working with the above multi-module options

# -Dtest=DvrServiceV3Test#fullDvrServiceMethodTest_scheduleRecording01
#  Specifies which Class and method to run. See the following link for details on argument options and matchers
#  http://maven.apache.org/surefire/maven-surefire-plugin/examples/single-test.html

# test
#  Final argument to the 'mvn' command itself, telling maven to execute tests