#include <iostream>
#include <vector>
using namespace std;

bool isAttack(vector<int> sign) {
    for (int i = 1; i < sign.size(); i++) {
        if (sign[i] <= sign[i - 1]) {
            return false;
        }
    }
    return sign.size() >= 2;
}

bool isRetreat(vector<int> sign) {
    for (int i = 1; i < sign.size(); i++) {
        if (sign[i] >= sign[i - 1]) {
            return false;
        }
    }
    return sign.size() >= 2;
}

bool isMeeting(vector<int> sign) {
    if (sign.size() < 3) return false;
    
    for (int i = 1; i < sign.size() - 1; i++) {
        // Текущий элемент должен быть либо пиком, либо впадиной
        bool isPeak = (sign[i] > sign[i - 1] && sign[i] > sign[i + 1]);
        bool isValley = (sign[i] < sign[i - 1] && sign[i] < sign[i + 1]);
        
        if (!isPeak && !isValley) {
            return false;
        }
    }
    return true;
}

int main() {
    int N;
    cout << "Введите количество сигналов: ";
    cin >> N;
    
    vector<int> signals(N);
    for (int i = 0; i < N; i++) {
        cout << "Сигнал №" << i+1 << ": ";
        cin >> signals[i];
    }
    
    if (isAttack(signals)) {
        cout << "АТАКА" << endl;
    } else if (isRetreat(signals)) {
        cout << "ОТСТУПЛЕНИЕ" << endl;
    } else if (isMeeting(signals)) {
        cout << "ВСТРЕЧА" << endl;
    } else {
        cout << "ШУМ" << endl;
    }
    
    return 0;
}
