#import "meta.typ": Ddd, conf, const
#import "@preview/physica:0.9.8": dd, dv, pdv

#show: conf.with(
  title: "Семинары по Строительной механике",
  description: "Семинары Волкова А.В. по Строительной механике",
  date: datetime(year: 2026, month: 11, day: 12),
  head: [Семинары по Строительной механике],
)

= Стержневые системы

#v(1em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  [
    #figure(
      (
        image("source-figures/sem1-1.png"),
        image("source-figures/sem1-2.png"),
      ).join(),
    )
  ],
  [
    Степени свободы системы
    $
      W = 2У + 3Д - С = 2 dot 6 + 0 - 12 = 0
    $

    Нахождение усилий в стержнях
    $
      N_23 = 0, space N_21 = 0
    $

    Для остальных усилий найдем реакции в опорах
    $
      sum x = P - R_(1x) = 0 => R_(1x) = P \
      sum y = -R_(1y) - R_(5y) = 0 => R_(1y) = -R_(5y) \
      sum M_1 = R_(5y) 2a + P a = 0 => R_(5y) = -P/2 => R_(1y) = P/2
    $

    Найдем остальные усилия
    $
      N_43 = P, space N_45 = 0, \
      N_63 = 0, space N_61 = N_65, \
      N_53 cos 45degree + P/2 = 0 => N_53 = -P/2 dot sqrt(2) = -P/sqrt(2),
    $
  ],
)

$
  -N_53 cos 45degree - N_65 = 0 => N_65 = -N_53 cos 45degree = P/2 => N_61 = P/2 \
  N_31 cos 45degree + N_53 cos 45degree = 0 => N_31 = -N_53 = P/sqrt(2)
$

Альтернативно можно вырезать часть с узлами 1 и 2 и получить те же результаты.

Найдем потенциальную энергию деформации
$
  U & = 1/(2E A) ((N_43^2 + N_16^2 + N_65^2) a + (N_13^2 + N_35^2) a sqrt(2)) = a/(2E A) (P^2 + P^2/4 + P^2/4 + (P^2/2 + P^2/2) sqrt(2)) = \
  & = (P^2 a)/(2E A) (3/2 + sqrt(2)) => pdv(U, P) = v = (P a)/(E A) (3/2 + sqrt(2))
$

Воспользуемся интегралом Мора для нахождения того же перемещения
$
  v = sum (N_i overline(N)_i)/(E A) l_i = ... = (P a)/(E A) (3/2 + sqrt(2))
$

Найдем температурную деформацию
$
  sigma = N/A = E epsilon => N^T = E A epsilon^T = E A alpha Ddd(T) \
  v^T = v + (N_i^T overline(N)_i)/(E A) l = (P a)/(E A) (3/2 + sqrt(2)) + (E A alpha Ddd(T) dot P)/(E A) dot a = (P a)/(E A) (3/2 + sqrt(2)) + alpha Ddd(T) a
$

= Деформации

#v(1em)

#grid(
  columns: (1fr, 2.5fr),
  column-gutter: 1em,
  align: horizon,
  [
    #figure(
      image("source-figures/sem1-3.png"),
    )
  ],
  [
    $
      P pi R^2 = sigma dot 2pi R t => sigma = (P pi R^2)/(2pi R t) = (P R)/(2t)
    $
  ],
)

#grid(
  columns: (1fr, 2fr),
  column-gutter: 1em,
  align: horizon,
  [
    #figure(
      image("source-figures/sem1-4.png"),
    )
  ],
  [
    $
      sigma_L = (p R)/(2t) \
      p L dot 2R = sigma dot 2L t => sigma = (P L dot 2R)/(2L t) = (P R)/t
    $
  ],
)

#grid(
  columns: (1fr, 1.5fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/sem1-5.png"),
    )
  ],
  [
    Материал лонжеронов -- сталь, $E = 210$ ГПа, $nu = 0.3$.

    Деформации в тензодатчиках ($alpha = 0$, $beta = 45degree$, $gamma = 90degree$)
    $
      epsilon_A = epsilon_x cos^2 alpha + epsilon_y sin^2 alpha + gamma_(x y) cos alpha sin alpha => epsilon_x = epsilon_A \
      epsilon_B = epsilon_x cos^2 beta + epsilon_y sin^2 beta + gamma_(x y) cos beta sin beta \
      epsilon_C = epsilon_x cos^2 gamma + epsilon_y sin^2 gamma + gamma_(x y) cos gamma sin gamma => epsilon_y = epsilon_C
    $

    Далее используется закон Гука в трехмерной форме для нахождения напряжений.
  ],
)

= Изгиб балки

#v(1em)

#figure(
  image("source-figures/sem2-1.png", width: 85%),
)

Для балки справа построена эпюра $sigma$
$
  sigma = M/I y
$

Возьмем тавр (посередине рисунка), найдем его центр тяжести
$
  y_"цт" = (sum y_("цт" i) A_i)/(sum A_i) = (2 dot 10 dot 9 + 8 dot 2 dot 4)/(2 dot 10 + 8 dot 2) = 6.78
$

Посчитаем момент инерции тавра
$
  I_(x x) = I_(x x)_1 + I_(x x)_2 = (b_1 h_1^3)/12 + A_1 (9 - 6.78)^2 + (b_2 h_2^3)/12 + A_2 (6.78 - 4)^2 = 314
$

#grid(
  columns: (1.5fr, 1fr),
  column-gutter: 1em,
  [
    Вырежем элемент из балки
    $
      sigma = (M + dd(M))/I y
    $

    $
      sum x: integral_A (M + dd(M))/I y dd(A) - integral_A M/I y dd(A) - & tau d dd(x) = 0, \
                                                                     S = & tau b dd(x)
    $

    $
      tau b dd(x) = integral_A dd(M)/I y dd(A) = dd(M)/I integral_A y dd(A),
    $
    где $integral_A y dd(A) = S_z^"отс"$

    Получаем формулу Журавского
    $
      tau = (dd(M) S_z^"отс")/(dd(x) I b) = (Q S_z^"отс")/(b I)
    $
  ],
  [
    #figure(
      image("source-figures/sem2-2.png"),
    )
  ],
)

#grid(
  columns: (2.5fr, 1fr),
  column-gutter: 1em,
  [
    Воспользуемся формулой Журавского для прямоугольного сечения
    $
      I_(x x) = (b h^3)/12
    $

    $
      tau & = (Q S_x^"отс")/(b I_(x x)) = (12Q S_x^"отс")/(b dot b h^3) = (12Q cancel(b) (h/2 - y) dot (y + (h/2 - y)/2))/(cancel(b) dot b h^3) = \
      & = (12Q (h/2 - y) dot 1/2 (h/2 + y))/(b h^3) = (6Q (h^2/4 - y^2))/(b h^3)
    $

    $
      tau(0) = 3/2 Q/(b h)
    $
  ],
  [
    #figure(
      image("source-figures/sem2-3.png"),
    )
  ],
)

#grid(
  columns: (5fr, 1fr),
  column-gutter: 1em,
  [
    Возьмем тот же тавр, $I_(x x) = 314$, возьмем $Q = 10000$. Выделим точки, где меняется ширина (смотрите численные обозначения выше)
    $
      tau_1 = tau_5 = 0 \
      tau_2 = (10000 dot 20 dot 2.22)/(10 dot 314) = 141 \
      tau_3 = (10000 dot 20 dot 2.22)/(2 dot 314) = 707 \
      tau_4 = (10000 dot 2 dot 6.78 dot 6.78/2)/(2 dot 314) = 732
    $

    Пунктиром на эпюре обозначается более правильная линия, полученные значения -- неточность формулы Журавского.
  ],
  [
    #figure(
      image("source-figures/sem2-4.png"),
    )
  ],
)

Введем поток касательных сил
$
  q = tau b
$

В сечении 2-2 имеем $q_2 = 1410 Н/м$

#grid(
  columns: (1fr, 2fr),
  column-gutter: 1em,
  align: center + horizon,
  [
    #figure(
      image("source-figures/sem2-5.png"),
    )
  ],
  [
    Напряжение среза
    $
      sigma_"ср" = P/((pi d^2)/4)
    $
  ],
)

= Кручение

#v(1em)

#grid(
  columns: (1fr, 2fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/sem3-1.png"),
    )
  ],
  [
    $
      I_p = I_(x x) + I_(y y) \
      tau = M_"кр"/I_p rho
    $

    Рассмотрим некое тонкостенное замкнутое сечение. Для таких сечений считаем $tau = const$, но в случае различных толщин в сечении можно использовать поток касательных сил $q = tau t$, тогда его можно считать постоянным ($q = tau_1 t_1 = tau_2 t_2$).

    На элементарной площадке
    $
      dd(F) = q dd(S) \
      dd(M) = P q dd(S) \
      M_"кр" = integral.cont dd(M) = 2A q
    $

    Формула Бредта (Бредта-Бато)
    $
      q = M_"кр"/(2A)
    $
    Её можно использовать для расчета любых замкнутых тонкостенных сечений.
  ],
)

#grid(
  columns: (1.5fr, 1fr),
  column-gutter: 1em,
  [
    В случае многозамкнутого контура разделяем контур на простые, и затем считаем
    $
      M_"кр" = sum 2A_R q_R
    $
    Остальные $N-1$ недостающих уравнений возьмем из формулы
    $
      dv(theta, z) = 1/(2A_R G) integral.cont q dd(S)/t
    $

    Предположим, что $dv(theta, z) = const$, то мы получили ещё $N$ уравнений, но за счет $dv(theta, z)$ мы имеет также и $N+1$ неизвестных.

    В интеграле $integral.cont q dd(S)/t$ считаем постоянным $q$, введем $delta = integral.cont dd(s)/t = L/t$. Для контура $R$
    $
      dv(theta, z) & = 1/(2A_R G) [q_R delta_12 + delta_23 (q_R - q_(R-1)) + delta_34 q_R + delta_14 (q_R - q_(R+1))] = \
      & = 1/(2A_R G) [q_R overbrace((delta_12 + delta_23 + delta_34 + delta_14), delta_R) - q_(R-1) delta_23 - q_(R+1) delta_14]
    $
  ],
  [
    #figure(
      image("source-figures/sem3-2.png"),
    )
  ],
)

Если же $G$ разный, то можно ввести $G_"REF"$, тогда
$
  dv(theta, z) = 1/(2A_R G_"REF") integral.cont q dd(S)/(t G/G_"REF"),
$
введем $t^* = t dot G/G_"REF"$.

Разберем на примере, $A_I$ = $258000 "мм"^2$, $A_"II"$ = $355000 "мм"^2$, $A_"III"$ = $161000 "мм"^2$

#grid(
  columns: 2,
  column-gutter: 1em,
  align: horizon,
  [
    #table(
      columns: 5,
      [Стенка], [Длина, мм], [Толщина $t$, мм], [$G$, $Н/"мм"^2$], [$t^*$],
      [$12^o$], [1650], [1,22], [24200], [1,07],
      [$12^"in"$], [508], [2,03], [27600], [2,03],
      [13, 24], [775], [1,22], [24200], [1,07],
      [34], [380], [1,63], [27600], [1,63],
      [35, 46], [508], [0,92], [20700], [0,69],
      [56], [254], [0,92], [20700], [0,69],
    )
  ],
  [
    Возьмем $G_"REF" = 27600$, в таблице рассчитаем $t^*$.
  ],
)

Составим уравнения
$
  cases(
    11300000 = 2A_I q_I + 2A_"II" q_"II" + 2A_"III" q_"III",
    dv(theta, z) = 1/(2A_I G_"REF") [q_I (delta_(12^"in") + delta_(12^o)) - q_"II" delta_(12^"in")],
    dv(theta, z) = 1/(2A_"II" G_"REF") [q_"II" (delta_(12^"in") + delta_24 + delta_34 + delta_13) - q_I delta_(12^"in") - delta_"III" delta_34],
    dv(theta, z) = 1/(2A_"III" G_"REF") [q_"III" (delta_34 + delta_46 + delta_56 + delta_35) - q_"I" delta_34],
  )
$

Решив эту систему, получим
$
  q_I = 7.1 Н/"мм", q_"II" = 8.9 Н/"мм", q_"III" = 4.2 Н/"мм"
$

#grid(
  columns: (1fr, 2fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/sem3-3.png"),
    )
  ],
  [
    По формуле Журавского
    $
      tau = (Q S_x^"отс")/(I_(x x) b)
    $
    Запишем для $q$
    $
      q = Q/I_(x x) integral y t dd(S),
    $
    $integral_A y dd(A) = integral y t dd(S)$
  ],
)

При этом в прямоугольнике имеем $y = 0 => S = H/2$, $y = H/2 => S = 0$, то есть $y = H/2 - S$
$
  q = (Q t)/I_(x x) integral_0^S (H/2 - S) dd(S) = (Q t)/I_(x x) [H/2 S - S^2/2], space q - q_0 = Q/I_(x x) integral_0^S y t dd(S)
$

Для "скобы" (на швеллер слабо похож)
$
  q_1 = 0, space q_12 - q_1 = (Q t)/I_(x x) integral_0^(S_1) H/2 dd(S) = (Q t)/I_(x x) H/2 S_1, \
  q_2 = (Q t H)/(2I_(x x)) b, space q_23 - q_2 = (Q t)/I_(x x) integral_0^(S_2) (H/2 - S) dd(S) = (Q t)/I_(x x) [integral_0^(S_2) (H/2 - S) dd(S) + (H b)/2] = (Q t)/I_(x x) [H/2 S - S^2/2 + (H b)/2]
$
($y(S_2) = H/2 - S_2$)

$e$ подобрана так, чтобы момент от силы $P$ уравновешивала поток $q$, и сама сила уравновешивала силу от потока, найдем его
$
  P e = 1/4 (Q t H^2 b^2)/(I_(x x)),
$
при этом $P = Q$, тогда
$
  e = (t H b)/(2I_(x x)) b dot 1/2 dot H
$

Точка, где приложения $P$, есть центр жесткости, он же центр изгиба, он же shear center.

В данном случае
$
  I_(x x) = I_(x x)^23 + 2I_(x x)^21 = (t H^3)/12 + 2[(b t^3)/12 + b t H^2/4] = (1 dot 100^3)/12 + 2[(50 dot 1^3)/12 + 50 dot 1 dot 100^2/4] = 1000025/3 \
  e = 1/4 dot (1 dot 100^2 dot 50^2)/(1000025/3) approx 18.75
$

Например, для уголка центр жесткости располагается непосредственно на вершине угла.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  [
    В задачах могут встречаться наклонные участки. Выведем для них момент инерции
    $
      I_(x x) & = integral_A y^2 dd(A) = integral_(-L/2)^(L/2) S^2 sin^2 alpha t dd(S) = \
              & = t sin^2 alpha dot 2integral_0^(L/2) S^2 dd(S) = (t L^3)/12 sin^2 alpha
    $

    В сложных сечениях с множеством наклонных участков можно считать поток относительно определенной точки, разделяя наклонные участки на вертикальные и горизонтальные составляющие.
  ],
  [
    #figure(
      image("source-figures/sem3-4.png"),
    )
  ],
)

= Структурная идеализация

#v(1em)

$
  B_i = (t b)/6 (2 + y_(i+1)/y_i)
$

#grid(
  columns: (1fr, 2fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/sem4-1.png"),
    )
  ],
  [
    Площадь каждого уголка 300 $"мм"^2$
    $
      B_4 & = B_1 = 300 + (1 dot 400)/6 (2 + (-200)/200) + (2 dot 600)/6 (2 + 150/200) = 917 "мм"^2 \
      B_5 & = B_2 = 2 dot 300 + (2 dot 600)/6 (2 + 200/150) + (1 dot 300)/6 (2 + (-150)/150) + \
          & + (2 dot 600)/6 (2 + 100/150) = 1850 \
      B_6 & = B_3 = 300 + (1 dot 200)/6 (2 + (-100)/100) + (2 dot 600)/6 (2 + 150/100) = 1033
    $
  ],
)

Собственные моменты инерции у получающихся балок пренебрежительно мал, поэтому считаем исключительно компонент из теоремы Штейнера
$
  I = 2 dot 917 dot 200^2 + 2 dot 1850 dot 150^2 + 2 dot 1033 dot 100^2 = 177 dot 10^6 "мм"^4
$

Найдем напряжения при изгибающем моменте $M = 2 dot 10^6 Н dot "мм"$
$
  & sigma_1 = M/I dot y_1 = (2 dot 10^6)/(177 dot 10^6) dot 200 = 2.26 "МПа" \
  & sigma_2 = M/I dot y_2 = 2/177 dot 150 = 1.69 "МПа" \
  & sigma_3 = M/I dot y_3 = 2/177 dot 100 = 1.13 "МПа"
$
Соответственно $sigma_4 = -sigma_1$, $sigma_5 = -sigma_2$, $sigma_6 = -sigma_3$.

= Центр жесткости

#v(1em)

#grid(
  columns: (4fr, 1fr),
  column-gutter: 1em,
  [
    $t = 1$ мм.

    $
      q - q_0 = Q/I_(x x) integral_0^S y t dd(S)
    $

    Найдем значения в точках
    $
      q_1 = q_4 = 0 \
      q_12 - q_1 = Q/I_(x x) integral_0^(S_1) 50dd(S) = (50Q S_1)/I_(x x) \
      q_2 = q_3 = (2500Q)/I_(x x) \
      q_23 - q_2 = Q/I_(x x) t integral_0^(S_2) y dd(S) \
      q_23 = Q/I_(x x) t integral_0^(S_2) (50 - S) dd(S) + (2500Q)/I_(x x) = Q/I_(x x) (50S_2 - S_2^2/2 + 2500)
    $

    Нахождение центра жесткости
    $
      P e = 1/2 q_2 dot 50 dot 100 = 2500 dot (2500Q)/I_(x x) => e = 6250000/I_(x x)
    $

    Момент инерции
    $
      I_(x x)_43 = I_(x x)_12 = (b h^3)/12 + b h y_ц^2 = (50 dot 1^3)/12 + 50 dot 1 dot 50^2 = 125000 \
      I_(x x)_23 = (b h^3)/12 = (1 dot 100^3)/12 = 83333 \
      I_(x x) = 2 dot 125000 + 83333 = 333333
    $

    Итого
    $
      e = 6250000/333333 = 18.75
    $

    Усредним сечение балками
    $
      & B_1 = B_4 = (50 dot 1)/6 (2 + 50/50) = 25 \
      & B_2 = B_3 = (50 dot 1)/6 (2 + 50/50) + (100 dot 1)/6 dot (2 + (-50)/50) = 41.66667
    $
  ],
  [
    #figure(
      (
        image("source-figures/sem4-2.png"),
        image("source-figures/sem4-3.png"),
      ).join(),
    )
  ],
)

Момент инерции
$
  I = sum B_i y_i^2 = 2 dot 25 dot 50^2 + 2 dot 41.66667 dot 50^2 = 333333
$

При более точных расчетах получаем более точное соответствие (здесь я округлил люто).

Пересчитаем $q$
$
  q_12 = Q/I_(x x) dot 25 dot 50 = (1250Q)/I_(x x) \
  q_23 = Q/I_(x x) dot (25 dot 50 + 41.66667 dot 50) = (3333Q)/I_(x x)
$

Снова найдем $e$
$
  P e = q_12 dot 50 dot 100 = (1250Q)/I_(x x) dot 50 dot 100 = 6250000/333333 = 18.75
$

Усреднение позволяет быстрее найти центр жесткости, но значения потока касательных напряжений отличаются сильно. Для увеличения точности можно добавить большее количество точек, тогда эпюры будут аппроксимировать истинную эпюру.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/sem4-4.png"),
    )
  ],
  [
    $A_"стрингера" = 100 "мм"^2$

    #table(
      columns: 3,
      [№], [$B$], [$sigma$],
      [1, 9], [217], [302, -302],
      [2, 16], [217], [279],
      [3, 15], [217], [213],
      [4, 14], [217], [116],
      [5, 13], [-], [-],
      [6, 12], [217], [-116],
      [7, 11], [217], [-213],
      [8, 10], [217], [-279],
    )

    $
      & B_1 = 100 + 2 dot (0.8 dot 149.5)/6 (2 + 352/381) = 217 \
      & B_2 = 100 + (0.8 dot 149.5)/6 (2 + 381/352 + 2 + 269.5/352) = 217 \
      & ...
    $

    Момент инерции
    $
      I & = 2 dot 217 dot 381^2 + 4 dot 217 dot 352^2 + \
        & + 4 dot 217 dot 269.5^2 + 2 dot 217 dot 145.8^2 = 252 dot 10^6
    $
  ],
)

Напряжения, $M = 200 dot 10^6 Н dot "мм"$
$
  sigma_1 = (200 dot 10^6)/(252 dot 10^6) dot 381 = 302; quad sigma_2 = 200/252 dot 352 = 279; quad sigma_3 = 200/252 dot 269.5 = 213; quad sigma_4 = 200/252 dot 145.8 = 116
$

Найдем поток касательных напряжений, $Q = 10^5$ Н
$
  & q_(1-2) = 10^5/(2.52 dot 10^8) dot 381 dot 217/2 = 16.4 \
  & q_(2-3) = 10^5/(2.52 dot 10^8) dot (381 dot 217/2 + 352 dot 217) = 46.7 \
  & q_(3-4) = 10^5/(2.52 dot 10^8) dot (381 dot 217/2 + 352 dot 217 + 269.5 dot 217) = 69.9 \
  & q_(4-5) = 10^5/(2.52 dot 10^8) dot (381 dot 217/2 + 352 dot 217 + 269.5 dot 217 + 145.8 dot 217) = 82.5
$

По формуле Бредта ($M_"кр" = 150Q$)
$
  q = M_"кр"/(2A) = (150 dot 10^5)/(2 dot 3.14 dot 381^2) = 16.45
$

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  [
    В симметричных тонкостенных сечениях центр жесткости лежит в точке пересечения осей симметрий. Возьмем прямоугольное сечение, в нем сделаем
    $
      q = q_B + q_S_0
    $
    Посчитаем
    $
      dv(theta, z) = 1/(2A G) integral.cont q dd(s)/t = 1/(2A G) integral.cont (q_B + q_S_0) dd(s)/t,
    $
    при этом
    $
      integral.cont (q_B + q_S_0) dd(s) = 0 => integral.cont q_B dd(s) + integral.cont q_S_0 dd(s) = 0
    $
  ],
  [
    #figure(
      image("source-figures/sem4-5.png"),
    )
  ],
)
