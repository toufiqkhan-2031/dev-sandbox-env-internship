#!/bin/bash

REGION="eu-west-1"

aws ec2 describe-instances \
	--region "$REGION" \
	--filters "Name=instance-state-name, Values=running" \
	--query 'Reservations[].Instances[].{InstanceId:InstanceId,Type:InstanceType,Tags:Tags}'\
	--output table

cost=$(aws ec2 describe-instances \
	--region "$REGION" \
	--filters 'Name=instance-state-name, Values=running' \
	--query 'Reservations[].Instances[].InstanceType' \
	--output text)

total_hrs=0
count=0

for t in $cost; do
	count=$((count + 1))
	case "$t" in
		t3.micro) rate=0.0104 ;;
		t3.small) rate=0.0208 ;;
		t3.medium) rate=0.0416 ;;
		t3.large) rate=0.0832 ;;
		*) rate=0 ;;
	esac
	total_hrs=$(awk "BEGIN {print $total_hrs + $rate}")
done

echo " Running Instances : $count "
echo " The hourly estimate cost will be : \$$total_hrs /hr"


