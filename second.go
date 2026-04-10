package main

import "fmt"

func isStrictlyIncreasing(arr []int) bool {
    for i := 1; i < len(arr); i++ {
        if arr[i] <= arr[i-1] {
            return false
        }
    }
    return len(arr) >= 2
}

func isStrictlyDecreasing(arr []int) bool {
    for i := 1; i < len(arr); i++ {
        if arr[i] >= arr[i-1] {
            return false
        }
    }
    return len(arr) >= 2
}

func isAlternating(arr []int) bool {
    if len(arr) <= 2 {
        return false
    }
    
    for i := 1; i < len(arr)-1; i++ {
        isPeak := arr[i] > arr[i-1] && arr[i] > arr[i+1]
        isValley := arr[i] < arr[i-1] && arr[i] < arr[i+1]
        
        if !isPeak && !isValley {
            return false
        }
    }
    return true
}

func determineMessage(signals []int) string {
    if isStrictlyIncreasing(signals) {
        return "АТАКА"
    }
    if isStrictlyDecreasing(signals) {
        return "ОТСТУПЛЕНИЕ"
    }
    if isAlternating(signals) {
        return "ВСТРЕЧА"
    }
    return "ШУМ"
}

func main() {
    var N int
    fmt.Print("Введите количество сигналов: ")
    fmt.Scan(&N)
    
    signals := make([]int, N)
    for i := 0; i < N; i++ {
        fmt.Print("Сигнал №",i, ": ")
        fmt.Scan(&signals[i])
    }
    
    fmt.Println(determineMessage(signals))
}
