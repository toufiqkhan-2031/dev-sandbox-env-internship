Repository Name: dev-sandbox-env-internship
Owner: toufiqkhan-2031
File path: blob/master/dev.sh

##SCRIPT OVERVIEW

1.Lists Running Instances:
  Queries the provided region via AWS CLI and (aws ec2 describe-instances) to output a formatted table of running instances, including their id's,types and tags.

2.Calculates Hourly Cost: Loops through each instances type (eg.t3micro, t3small , etc...,) and sums up their hourly rates using awk.

3.outputs Summary: Prints the total count of running instances and the estimated combined hourly cost.
