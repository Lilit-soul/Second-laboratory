#include <iostream>
#include <vector>
#include <cmath>
using namespace std;

void funct(vector<int> a){
    for (int i : a){
        bool p = true;
        if (i == 2){
            p = true;
        }else{
            for (int j = 2; j < pow(i,0.5)+1; ++j){
                if (i%j==0){
                    p = false;
                    break;
                }
            }
        }
        if (p){
            cout << "YES ";
        }else{
            cout << "NO ";
        }
    }
}

int main(){
    int N;
    cout <<"Введите количество чисел: ";
    cin >> N;
    vector<int> numbers(N);

    for (int i=0; i<N;++i){
        cout <<"Введите число №" << i + 1 <<": ";
        cin >> numbers[i];
    }
    funct(numbers);
    return 0;
}
