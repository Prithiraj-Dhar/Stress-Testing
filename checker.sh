
#!/bin/bash

g++ -std=c++17 gen.cpp -o gen
g++ -std=c++17 correct.cpp -o correct
g++ -std=c++17 abc.cpp -o abc

for ((i = 1; ; ++i)); do
    echo "Test Case: $i"

    ./gen > input.txt

    diff -w <(./abc < input.txt) <(./correct < input.txt) || {
        echo "Wrong Answer Found!"
        echo "Input:"
        cat input.txt

        echo "Original Output:"
        ./abc < input.txt

        echo "Correct Output:"
        ./correct < input.txt

        break
    }
done
