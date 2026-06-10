#!/bin/bash

errors=0

# 正常系：実行が成功し、期待通りの値が出力されるかを監査
assert_success() {
    local arg1=$1
    local arg2=$2
    local expected=$3
    
    result=$(./gcd.sh "$arg1" "$arg2" 2>/dev/null)
    status=$?
    
    if [ $status -ne 0 ]; then
        echo "Error: ./gcd.sh $arg1 $arg2 returned exit code $status (Expected 0)"
        errors=$((errors + 1))
    elif [ "$result" != "$expected" ]; then
        echo "Error: ./gcd.sh $arg1 $arg2 returned $result (Expected $expected)"
        errors=$((errors + 1))
    else
        echo "Success: ./gcd.sh $arg1 $arg2 -> $result"
    fi
}

# 異常系：不正な入力に対して正常にエラー終了（非0）するかを監査
assert_failure() {
    local arg1=$1
    local arg2=$2
    local arg3=$3 # 3つ目の引数チェック用
    
    ./gcd.sh "$arg1" "$arg2" "$arg3" >/dev/null 2>&1
    status=$?
    
    if [ $status -eq 0 ]; then
        echo "Error: ./gcd.sh $arg1 $arg2 $arg3 succeeded unexpectedly (Expected non-zero exit code)"
        errors=$((errors + 1))
    else
        echo "Success: ./gcd.sh $arg1 $arg2 $arg3 failed as expected (Exit code $status)"
    fi
}

# --- テストケース定義 ---

# 1. 正常系テスト（引数2個、自然数、期待される最大公約数）
assert_success 2 4 2
assert_success 4 2 2
assert_success 12 18 6
assert_success 13 17 1

# 2. 異常系テスト（引数の過不足・不正な値）
assert_failure 3 "" ""       # 引数1個
assert_failure 2 4 6         # 引数3個
assert_failure 0 5 ""        # 0の混入
assert_failure 4 -2 ""       # 負の数
assert_failure a 4 ""        # 文字列
assert_failure 2 b ""        # 文字列

# --- 判定 ---
if [ $errors -ne 0 ]; then
    echo "Total errors detected: $errors"
    exit 1
fi

echo "All tests passed."
exit 0
