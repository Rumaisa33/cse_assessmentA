#!/bin/bash

echo "This is a test file." > badfile.txt

while [ -f "badfile.txt" ]
do
    echo "badfile.txt still exists. Waiting for it to be deleted.."
    sleep 2
done

echo "badfile.txt was deleted."

