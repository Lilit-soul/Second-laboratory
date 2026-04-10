#include <iostream>
#include <string>
#include <vector>

using namespace std;

int main() {
    int N, X;
    string S;
    
    cout << "Введите N: ";
    cin >> N;
    cout << "Введите X: ";
    cin >> X;
    cout << "Введите строку S: ";
    cin >> S;
    
    if (S.length() != N) {
        cout << "Ошибка: длина строки не соответствует N" << endl;
        return 1;
    }
    
    vector<bool> covered(N, false); // Вектор проверки
    
    for (int i = 0; i < N; ++i) {
        if (S[i] == '1') {
            int left = max(0, i - X);
            int right = min(N - 1, i + X);
            
            for (int j = left; j <= right; ++j) {
                covered[j] = true;
            }
        }
    }
    
    // Вывод результата
    bool all_covered = true;
    for (int k = 0; k < N; ++k) {
        if (!covered[k]) {
            all_covered = false;
            break;
        }
    }
    
    cout << (all_covered ? "Yes" : "No") << endl;
    
    return 0;
}
