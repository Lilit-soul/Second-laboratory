package main

import (
	"fmt"
	"math"
)

func funct(numbers []int) {
	for _, num := range numbers {
		isPrime := true
		
		// Проверка для чисел меньше 2
		if num < 2 {
			isPrime = false
		} else {
			// Проверяем делители от 2 до sqrt(num)
			limit := int(math.Sqrt(float64(num)))
			for j := 2; j <= limit; j++ {
				if num%j == 0 {
					isPrime = false
					break
				}
			}
		}
		
		if isPrime {
			fmt.Print("YES ")
		} else {
			fmt.Print("NO ")
		}
	}
	fmt.Println() // Добавляем перевод строки в конце
}

func main() {
	var N int
	fmt.Print("Введите количество чисел: ")
	fmt.Scan(&N)
	
	numbers := make([]int, N)
	
	for i := 0; i < N; i++ {
		fmt.Printf("Введите число №%d: ", i+1)
		fmt.Scan(&numbers[i])
	}
	
	funct(numbers)
}
