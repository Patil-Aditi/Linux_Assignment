#!/bin/bash

size=$1
type=$2

# Function for t1 – Right-aligned triangle
t1() {
    for ((i=1;i<=size;i++)); do              #outer loop
        for ((j=i;j<size;j++)); do           #spaces
            echo -n " "
        done
        for ((k=1;k<=i;k++)); do            #stars
            echo -n "*"
        done
        echo                              #New Line
    done
}

# Function for t2 – Left-aligned triangle
t2() {
    for ((i=1;i<=size;i++)); do
        for ((k=1;k<=i;k++)); do
            echo -n "*"
        done
        echo
    done
}

# Function for t3 – Pyramid
t3() {
    for ((i=1;i<=size;i++)); do
        for ((j=i;j<size;j++)); do
            echo -n " "
        done
        for ((k=1;k<=2*i-1;k++)); do
            echo -n "*"
        done
        echo
    done
}

# Function for t4 – Reverse left-aligned triangle
t4() {
    for ((i=size;i>=1;i--)); do
        for ((k=1;k<=i;k++)); do
            echo -n "*"
        done
        echo
    done
}

# Function for t5 – Reverse right-aligned triangle
t5() {
    for ((i=size;i>=1;i--)); do
        for ((j=size;j>i;j--)); do
            echo -n " "
        done
        for ((k=1;k<=i;k++)); do
            echo -n "*"
        done
        echo
    done
}

# Function for t6 – Inverted pyramid
t6() {
    for ((i=size;i>=1;i--)); do
        for ((j=size;j>i;j--)); do
            echo -n " "
        done
        for ((k=1;k<=2*i-1;k++)); do
            echo -n "*"
        done
        echo
    done
}

# Function for t7 – Diamond
t7() {
    # Upper pyramid
    for ((i=1;i<=size;i++)); do
        for ((j=i;j<size;j++)); do
            echo -n " "
        done
        for ((k=1;k<=2*i-1;k++)); do
            echo -n "*"
        done
        echo
    done
    # Lower inverted pyramid
    for ((i=size-1;i>=1;i--)); do
        for ((j=size;j>i;j--)); do
            echo -n " "
        done
        for ((k=1;k<=2*i-1;k++)); do
            echo -n "*"
        done
        echo
    done
}

# Main block to call functions based on type
case $type in
    t1) t1 ;;
    t2) t2 ;;
    t3) t3 ;;
    t4) t4 ;;
    t5) t5 ;;
    t6) t6 ;;
    t7) t7 ;;
    *) echo "Invalid type" ;;
esac
