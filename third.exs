defmodule PrimeChecker do                                     # Объявляем модуль с именем PrimeChecker
  @moduledoc false                                            # Отключаем документацию для модуля
  
  # Проверка на простоту
  defp is_prime?(num) when num < 2, do: false
  defp is_prime?(2), do: true
  defp is_prime?(num) do
    limit = :math.sqrt(num) |> floor()                        # Инициализируем наибольший делитель (корень числа с округлением вниз)
    not Enum.any?(2..limit, &(rem(num, &1) == 0))             # Проверяем, что число не удовлетворряет условию деления
  end
  
  # Чтение целого числа с проверкой
  defp read_integer(prompt) do
    IO.write(prompt)                                          # Определяем приватную функцию
    case IO.gets("") |> String.trim() |> Integer.parse() do
      {num, _} -> {:ok, num}
      :error -> 
        IO.puts("Ошибка: введите целое число")
        read_integer(prompt)
    end
  end
  
  # Основная логика
  def run do
    # Ввод количества чисел
    {:ok, n} = read_integer("Введите количество чисел: ")
    
    # Ввод чисел
    numbers = for i <- 1..n do
      {:ok, num} = read_integer("Введите число №#{i}: ")
      num
    end
    
    # Проверка и вывод
    numbers
    |> Enum.map(&if(is_prime?(&1), do: "YES", else: "NO"))    # Применение функции проверки
    |> Enum.join(" ")
    |> IO.puts()                                              # Объединяет список строк в одну строку
  end
end

# Запуск программы
PrimeChecker.run()
