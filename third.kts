#!/usr/bin/env kotlin// Интерпритатор для выаолнения скрипта

import kotlin.math.sqrt

fun isPrime(num: Int): Boolean {
    if (num < 2) return false
    if (num == 2) return true
    for (i in 2..sqrt(num.toDouble()).toInt()) {
        if (num % i == 0) return false
    }
    return true
}

println("Введите количество чисел: ")
val n = readLine()?.toIntOrNull() ?: run {
    println("Ошибка: введите корректное число")
    System.exit(0)
    0
}

val numbers = mutableListOf<Int>()

for (i in 1..n) {
    println("Введите число №$i: ")
    val num = readLine()?.toIntOrNull() ?: run {
        println("Ошибка: введите корректное целое число")
        System.exit(0)
        0
    }
    numbers.add(num)
}

println()
for (num in numbers) {
    print(if (isPrime(num)) "YES " else "NO ")
}
println()
