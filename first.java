import java.util.Scanner;

public class first {
    
    // Функция проверки покрытия
    public static boolean isPrint(boolean[] covered) {
        for (int i = 0; i < covered.length; i++) {
            if (!covered[i]) {
                return false;
            }
        }
        return true;
    }
    
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        // Ввод данных
        System.out.print("Введите N: ");
        int N = scanner.nextInt();
        
        System.out.print("Введите X: ");
        int X = scanner.nextInt();
        
        System.out.print("Введите строку S: ");
        String S = scanner.next();
        
        // Проверка корректности ввода
        if (S.length() != N) {
            System.out.println("Ошибка: длина строки не соответствует N");
            return;
        }
        
        // Массив для отслеживания покрытых позиций
        boolean[] covered = new boolean[N];
        
        // Обозначение дальности сигнала
        for (int i = 0; i < N; i++) {
            if (S.charAt(i) == '1') {
                int left = Math.max(0, i - X);
                int right = Math.min(N - 1, i + X);
                
                for (int j = left; j <= right; j++) {
                    covered[j] = true;
                }
            }
        }
        
        // Проверка и вывод результата
        if (isPrint(covered)) {
            System.out.println("YES");
        } else {
            System.out.println("NO");
        }
        
        scanner.close();
    }
}
