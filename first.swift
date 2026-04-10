import Foundation

print("Введите N: ", terminator: "")
guard let nInput = readLine(), let N = Int(nInput) else {    // Читает строку и переводит ее в число (nInput -> N)
    print("Ошибка: неверный ввод N")
    exit(1)
}

print("Введите X: ", terminator: "")
guard let xInput = readLine(), let X = Int(xInput) else {
    print("Ошибка: неверный ввод X")
    exit(1)
}

print("Введите строку S: ", terminator: "")
guard let S = readLine() else {
    print("Ошибка: неверный ввод строки")
    exit(1)
}

if S.count != N {
    print("Ошибка: длина строки не соответствует N")
    exit(1)
}

var covered = [Bool](repeating: false, count: N) // Инициализация массива

for i in 0..<N {
    if S[S.index(S.startIndex, offsetBy: i)] == "1" {
        let left = max(0, i - X)
        let right = min(N - 1, i + X)
        
        for j in left...right {
            covered[j] = true
        }
    }
}

var allCovered = true
for k in 0..<N {
    if !covered[k] {
        allCovered = false
        break
    }
}
print("Результат: ", terminator: "")

print(allCovered ? "YES" : "NO")
