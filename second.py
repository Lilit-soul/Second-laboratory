def isAttack(sign, n):
    for i in range(1, n):
        if sign[i] <= sign[i-1]:
            return False
    return True

def isRetreat(sign,n):
    for i in range(1,n):
        if sign[i] >=sign[i-1]:
            return False
    return True

def isMeeting(sign,n):
    if n<3:
        return False
    for i in range(1,n-1):
        isPeak = sign[i] > sign[i-1] and sign[i] > sign[i+1]
        isValley = sign[i] < sign[i-1] and sign[i] < sign[i+1]

        if (not isPeak) and (not isValley):
            return False
    return True

print("Введите количество сигналов: ")
N = int(input())
signals = []
for i in range(N):
    print("Сигнал №", i+1, ": ")
    signals.append(int(input()))

if N>=2 and isAttack(signals, N):
    print("АТАКА")
elif N>=2 and isRetreat(signals, N):
    print("ОТСТУПЛЕНИЕ")
elif isMeeting(signals, N):
    print("ВСТРЕЧА")
else:
    print("ШУМ")
