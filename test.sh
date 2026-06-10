#!/bin/bash

errors=0

assert_success() {
    result=$(./gcd.sh "$1" "$2" 2>/dev/null)
    status=$?
    if [ $status -ne 0 ]; then
        echo "Error: ./gcd.sh $1 $2 returned exit code $status"
        errors=$((errors + 1))
    elif [ "$result" != "$3" ]; then
        echo "Error: ./gcd.sh $1 $2 returned $result, Expected $3"
        errors=$((errors + 1))
    else
        echo "Success: ./gcd.sh $1 $2 -> $result"
    fi
}

assert_failure() {
    ./gcd.sh "$1" "$2" >/dev/null 2>&1
    if [ $? -eq 0 ]; then
        echo "Error: ./gcd.sh $1 $2 succeeded unexpectedly"
        errors=$((errors + 1))
    else
        echo "Success: ./gcd.sh $1 $2 failed as expected"
    fi
}

assert_success 2 4 2
assert_success 12 18 6
assert_failure 3
assert_failure 2 4 6
assert_failure 0 5
assert_failure 4 -2
assert_failure a 4

if [ $errors -ne 0 ]; then
    echo "Total errors: $errors"
    exit 1
fi

echo "All tests passed."
exit 0
