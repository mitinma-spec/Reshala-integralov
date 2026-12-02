program Integral;
uses Crt;
var
  a, b, integralichSim, integralichPervo, otnpogr, absolpogr, korenx: real;
  vibor, n: integer;
  predfl, ychasfl, integrfl: boolean;
  key: char;

function f(x: real): real;
begin
  f := x*x*x + 2*(x*x) - 4*x + 12;
end;

function Koren(L, R: real): real;
var
  x, step: real;
begin
  step := 0.0001;
  x := L;
  while (x < R) and (f(x) * f(x + step) > 0) do
    x := x + step;
  Koren := x;
end;

function Perv(x: real): real;
begin
  Perv := (x*x*x*x)/4 + 2*(x*x*x)/3 - 2*(x*x) + 12*x;
end;

procedure Simpson(a, b: real; n: integer; var otv: real);
var
  i: integer;
  h, sum, x: real;
begin
  h := (b - a) / n;
  sum := f(a) + f(b);
  for i := 1 to n - 1 do
    begin
    x := a + i * h;
    if (i mod 2 = 0) then
      sum := sum + 2*f(x)
    else
      sum := sum + 4*f(x);
    end;
    otv := h / 3 * sum;
end;

procedure Pervoobraz(a, b: real; var otv: real);
begin
  otv := Perv(b) - Perv(a);
end;

procedure Pogrechnosti(integralichSim, integralichPervo: real; 
var pogr1, pogr2: real);
begin
  pogr1 := abs(integralichPervo - integralichSim);
  pogr2 := abs(integralichPervo - integralichSim) / integralichPervo;
end;

begin
  korenx := Koren(-100, 100);
  predfl := False;
  ychasfl := False;
  integrfl := False;
  vibor := 1;
  repeat
    repeat
      ClrScr;
      if vibor = 1 then writeln('> 1 - Ввод пределов') 
      else writeln('  1 - Ввод пределов');
      if vibor = 2 then writeln('> 2 - Ввод количества участков разделяющих площадь(число должно быть четным и больше нуля)') else writeln('  2 - Ввод количества участков разделяющих площадь(число должно быть четным и больше нуля)');
      if vibor = 3 then writeln('> 3 - Вычисление интеграла') else writeln('  3 - Вычисление интеграла');
      if vibor = 4 then writeln('> 4 - Относительная и абсолютная погрешности') else writeln('  4 - Относительная и абсолютная погрешности');
      if vibor = 5 then writeln('> 5 - Информация о функции и корне') else writeln('  5 - Информация о функции и корне');
      if vibor = 6 then writeln('> 6 - Выход') else writeln('  6 - Выход');
      key := ReadKey;
      if key = #0 then
      begin
        key := ReadKey;
        if key = #38 then dec(vibor);
        if key = #40 then inc(vibor);
        if vibor < 1 then vibor := 6;
        if vibor > 6 then vibor := 1;
      end;
    until key = #13;
    case vibor of
      1:begin
        write('Введите пределы интеграла a-нижний и b-верхний: ');
        readln(a,b);
        if a >= b then
          begin
          writeln('Неправильно введены пределы, попробуйте еще раз');
          predfl := False;
          end
        else
          begin
          predfl := True;
          integrfl := False;
          end;
        ReadKey;
        end;
      2:begin 
        write('Введите на сколько участков разбить площадь под кривой: ');
        readln(n);
        if (n > 0) and (n mod 2 = 0) then
          ychasfl := True;
        if (n > 0) and (n mod 2 <> 0) then
          begin
          ychasfl := False;
          writeln('Необходимо ввести четное n');
          end;
        if (n <= 0) and (n mod 2 = 0) then
          begin
          ychasfl := False;
          writeln('Необходимо ввести положительное n');
          end;
        if (n <= 0) and (n mod 2 <> 0) then
          begin
          ychasfl := False;
          writeln('Необходимо ввести положительное и четное число n');
          end;
        ReadKey;
        end;
      3:begin
        if (predfl = True) and (ychasfl = True) then
          begin
            if (a >= korenx) then
              begin
              Simpson(a, b, n, integralichSim);
              Pervoobraz(a, b, integralichPervo);
              integrfl := True;
              writeln('Точное значение интеграла = ', integralichPervo);
              writeln('Значение интеграла по методу Симпсона = ', integralichSim:0:12);
              end;
          if (a < korenx) and (korenx < b) then
            begin
            writeln('Нижний предел ниже оси Ox, поэтому он заменён на корень');
            a := korenx;
            Simpson(a, b, n, integralichSim);
            Pervoobraz(a, b, integralichPervo);
            integrfl := True;
            writeln('Точное значение интеграла = ', integralichPervo);
            writeln('Значение интеграла по методу Симпсона = ', integralichSim);
            end;       
          if (b <= korenx) then
            begin
            integralichSim := 0;
            integralichPervo := 0;
            writeln('Так как вы ввели предел b меньше корня уравнения, то интеграл равен ', integralichPervo);
            writeln('Введите новые пределы интегрирования');
            integrfl := False;
            end;
          end;
        if (predfl = False) and (ychasfl = True) then
          writeln('Заполните пределы интеграла');
        if (predfl = True) and (ychasfl = False) then
          writeln('Заполните на сколько участков делить площадь');
        if (predfl = False) and (ychasfl = False) then
          writeln('Заполните пределы интеграла и на сколько участков разбить площадь');
        ReadKey;
        end;
      4:begin
        if (integrfl = True) then
        begin
        Pogrechnosti(integralichSim, integralichPervo, absolpogr, otnpogr);
        writeln('Абсолютная погрешность = ', absolpogr);
        writeln('Относительная погрешность = ', otnpogr);
        end
        else
          writeln('Посчитайте интеграл в пункте 3');
        ReadKey;
        end;
      5:begin
          writeln('Функция f(x) = x^3 + 2x^2 - 4x + 12');
          writeln('Корень функции x = ', korenx:0:3);
          ReadKey;
        end;
      6:writeln('Закрываем программу');
      else
        writeln('Такого столбика нет');
    end;
  until vibor = 6;
end.