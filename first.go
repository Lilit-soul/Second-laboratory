package main

import (
	"fmt"
)

func main() {
	var N, X int
	var S string
	
	fmt.Print("Введите N: ")
	fmt.Scan(&N)
	
	fmt.Print("Введите X: ")
	fmt.Scan(&X)
	
	fmt.Print("Введите строку S: ")
	fmt.Scan(&S)
	

	if len(S) != N {
		fmt.Println("Ошибка: длина строки не соответствует N")
		return
	}
	
	covered := make([]bool, N) // Срез (slice) логических значений длиной N
	
	for i := 0; i < N; i++ {
		if S[i] == '1' {
			left := i - X
			if left < 0 {
				left = 0
			}
			
			right := i + X
			if right > N-1 {
				right = N - 1
			}
			
			for j := left; j <= right; j++ {
				covered[j] = true
			}
		}
	}
	
	// Вывод результата
	allCovered := true
	for k := 0; k < N; k++ {
		if !covered[k] {
			allCovered = false
			break
		}
	}
	
	if allCovered {
		fmt.Println("Yes")
	} else {
		fmt.Println("No")
	}
}
