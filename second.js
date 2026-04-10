const readline = require('readline'); // Подключаем модуль readline для работы с вводом/выводом в консоли

// Интерфейс для чтения из стандартного ввода
const rl = readline.createInterface({
    input: process.stdin, // читаем из консоли
    output: process.stdout // выводим в консоль
});

function isAttack(sign) {
    for (let i = 1; i < sign.length; i++) {
        if (sign[i] <= sign[i - 1]) return false;
    }
    return sign.length >= 2;
}

function isRetreat(sign) {
    for (let i = 1; i < sign.length; i++) {
        if (sign[i] >= sign[i - 1]) return false;
    }
    return sign.length >= 2;
}

function isMeeting(sign) {
    if (sign.length < 3) return false;
    for (let i = 1; i < sign.length - 1; i++) {
        let isPeak = (sign[i] > sign[i - 1] && sign[i] > sign[i + 1]);
        let isValley = (sign[i] < sign[i - 1] && sign[i] < sign[i + 1]);
        if (!isPeak && !isValley) return false;
    }
    return true;
}

let signals = [];
let N = 0;

function askQuestion(question) {
    return new Promise((resolve) => {
        rl.question(question, resolve);
    });
}

async function main() {
    let answer = await askQuestion("Введите количество сигналов: ");
    N = parseInt(answer);
    
    for (let i = 0; i < N; i++) {
        let value = await askQuestion(`Сигнал №${i + 1}: `);
        signals.push(parseInt(value));
    }
    
    if (isAttack(signals)) {
        console.log("АТАКА");
    } else if (isRetreat(signals)) {
        console.log("ОТСТУПЛЕНИЕ");
    } else if (isMeeting(signals)) {
        console.log("ВСТРЕЧА");
    } else {
        console.log("ШУМ");
    }
    
    rl.close(); // Закрываем интерфейс ввода-вывода
}

main(); // Запускаем главную функцию программы
