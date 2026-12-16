#import "meta.typ": Ddd, conf, const
#import "@preview/physica:0.9.8": TT, dd, dv, evaluated, mdet, pdv

#show: conf.with(
  title: "Лекции по Строительной механике",
  description: "Лекции Волкова А.В. по Строительной механике",
  date: datetime(year: 2026, month: 09, day: 08),
  head: [Лекции по Строительной механике],
)

#let sp = math.op("sp")
#let ddd(..args) = $dd(..args, d: delta)$

#outline()
#pagebreak(weak: true)

= Введение в линейную теорию упругости

#v(1em)

Основные гипотезы, применяемые в теории

#set enum(numbering: "1.A.")
+ Материал является сплошным (гипотеза сплошности)
+ Материал однороден
+ Материал изотропен
+ Материал упругий
  + Материал линейно упругий
+ Перемещения и их градиенты малы
#set enum(numbering: "1.")

Виды нелинейности в конструкциях
+ Нелинейный материал
+ Геометрическая нелинейность
+ Конструкционная нелинейность

== Напряжения

#v(1em)

#grid(
  columns: (1fr, 3fr),
  column-gutter: 1em,
  [
    Напряжение
    $
      sigma = lim_(dd(A) -> 0) dv(P, A)
    $

    Нормальное напряжение
    $
      sigma_n = lim_(dd(A) -> 0) dv(P_n, A)
    $

    Касательное напряжение
    $
      tau = lim_(dd(A) -> 0) dv(P_tau, A)
    $
  ],
  [
    #figure(
      image("source-figures/lect1-1.png"),
    )
  ],
)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect1-2.png"),
    )
  ],
  [
    Рассмотрим сферу
    $
      t << R
    $

    Разрежем её пополам
    $
      P pi R^2 = sigma dot 2pi R t => sigma = (P pi R^2)/(2pi R t) = (P R)/(2t)
    $
  ],
)

#grid(
  columns: (1fr, 2fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect1-3.png"),
    )
  ],
  [
    Рассмотрим цилиндрическую оболочку
    $
      L >> R >> t
    $

    После разреза #text(red)[поперек] имеем
    $
      p pi R^2 = sigma_L dot 2pi R t => sigma_L = (p pi R^2)/(2pi R t) = (p R)/(2t)
    $

    После разреза #text(blue)[вдоль] имеем
    $
      p L dot 2R = sigma_R dot 2L t => sigma_R = (p L 2R)/(2L t) = (p R)/t
    $
  ],
)

== Принцип Сен-Венана

#v(1em)

В статически эквивалентных упругих системах вдали от места приложения нагрузки напряженно-деформированное состояние (НДС) будет одинаково.

== Компоненты тензора напряжений

#v(1em)

#grid(
  columns: (2fr, 1fr),
  column-gutter: 1em,
  [
    Вырежем кубик малого размера из тела.

    Напряжения могут обозначаться по разному (пример приведен в лекциях по сопромату), на рисунке приведены обозначения, принятые в учебниках по Теории упругости.
  ],
  [
    #figure(
      image("source-figures/lect1-4.png"),
    )
  ],
)

= Уравнения равновесия

#v(1em)

#figure(
  image("source-figures/lect2-1.png", width: 80%),
)

$
  X: (sigma_(x x) + pdv(sigma_(x x), x) dd(x)) dd(z, y) - sigma_(x x) dd(z, y) + (sigma_(y x) + pdv(sigma_(y x), y) dd(y)) dd(x, z) - \ - sigma_(y x) dd(x, z) + (sigma_(z x) + pdv(sigma_(z x), z) dd(z)) dd(x, y) - sigma_(z x) dd(x, y) + X dd(x, y, z) = 0 \
$

Силы
$
  pdv(sigma_(x x), x) + pdv(sigma_(y x), y) + pdv(sigma_(z x), z) + X = 0; quad pdv(sigma_(x y), x) + pdv(sigma_(y y), y) + pdv(sigma_(z y), z) + Y = 0; quad pdv(sigma_(x z), x) + pdv(sigma_(y z), y) + pdv(sigma_(z z), z) + Z = 0 \
$

Моменты
$
  (sigma_(y x) + pdv(sigma_(y x), y) dd(y)) dd(x, z) dd(y)/2 + sigma_(y x) dd(x, z) dd(y)/2 - (sigma_(x y) + pdv(sigma_(x y), x) dd(x)) dd(z, y) dd(x)/2 - sigma_(x y) dd(z, y) dd(x)/2 = 0
$

Убираем особо малые величины
$
  2sigma_(y x) - 2sigma_(x y) = 0 => sigma_(x y) = sigma_(y x)
$

Закон парности касательных напряжений
$
  sigma_(x y) = sigma_(y x); quad sigma_(x z) = sigma_(z x); quad sigma_(y z) = sigma_(z y)
$


Полученная система из 6 уравнений и есть уравнения равновесия

== Напряжения на наклонной плоскости

#v(1em)

#grid(
  columns: (1fr, 1.5fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect2-2.png"),
    )
  ],
  [
    $
      S_(triangle A B C) = dd(A) \
      cos(overline(n), x) = n_x, space cos(overline(n), y) = n_y, space cos(overline(n), z) = n_z \
      S_(triangle O B C) = n_x dd(A), space S_(triangle O B A) = n_z dd(A), space S_(triangle O C A) = n_y dd(A) \
      sum x: -sigma_(x x) n_x dd(A) - sigma_(x z) n_z dd(A) - sigma_(x y) n_y dd(A) + sigma_x dd(A) = 0, \
      sigma_(n x) = sigma_(x x) n_x + sigma_(x y) n_y + sigma_(x z) n_z \
      sigma_(n y) = sigma_(x y) n_x + sigma_(y y) n_y + sigma_(y z) n_z \
      sigma_(n z) = sigma_(x z) n_x + sigma_(y z) n_y + sigma_(z z) n_z
    $

    В матричном виде
    $
      vec(sigma_x, sigma_y, sigma_z) = mat(sigma_(x x), sigma_(x y), sigma_(x z); sigma_(x y), sigma_(y y), sigma_(y z); sigma_(x z), sigma_(y z), sigma_(z z)) vec(n_x, n_y, n_z)
    $

    Нахождение вектора напряжения
    $
      abs(overline(sigma_n)) = sqrt(sigma_(n x)^2 + sigma_(n y)^2 + sigma_(n z)^2)
    $
  ],
)

Система при касательных напряжениях, равных нулю
$
  cases(
    (sigma_(x x) - sigma) n_x + sigma_(x y) n_y + sigma_(x z) n_z = 0,
    sigma_(x y) n_x + (sigma_(y y) - sigma) n_y + sigma_(y z) n_z = 0,
    sigma_(x z) n_x + sigma_(y z) n_y + (sigma_(z z) - sigma) n_z = 0,
  )
$

Характеристическое уравнение
$
  sigma^3 - I_1 sigma^2 + I_2 sigma - I_3 = 0,
$
где $I_1 = sigma_(x x) + sigma_(y y) + sigma_(z z) = tr(sigma_(i j)) = sp(sigma_(i j))$, $I_2 = mdet(sigma_(x x), sigma_(x y); sigma_(x y), sigma_(y y)) + mdet(sigma_(x x), sigma_(x z); sigma_(x z), sigma_(z z)) + mdet(sigma_(y y), sigma_(y z); sigma_(y z), sigma_(z z))$, $I_3 = mdet(sigma_(x x), sigma_(x y), sigma_(x z); sigma_(x y), sigma_(y y), sigma_(y z); sigma_(x z), sigma_(y z), sigma_(z z))$

Решения характеристического уравнения: $sigma_1 >= sigma_2 >= sigma_3$

== Круги Мора

#v(1em)

#grid(
  columns: (1.5fr, 1fr),
  column-gutter: 1em,
  [
    #figure(
      (
        image("source-figures/lect3-1.png"),
        image("source-figures/lect3-2.png"),
      ).join(),
    )
  ],
  [
    Вспомним задачу с цилиндром с внутренним давлением
    $
      sigma_l = (pi R)/(2t), space sigma_R = (pi R)/t
    $
    Вырежем маленький элемент, который в виду размеров представим маленьким

    При вращении площадки на $45degree$ получим
    $
      tau_max = ((pi R)/t - (pi R)/(2t))/2 = (pi R)/(4t)
    $

    В случае с сферической оболочкой круг Мора выражается в точку, касательные напряжения при повороте площадки не возникают.
  ],
)

== Напряжения в произвольной площадке

#v(1em)

Напряжение, действующее на площадке
$
  sigma_n = sqrt(sigma_(n x)^2 + sigma_(n y)^2 + sigma_(n z)^2)
$

Нормальная компонента
$
  S_n & = sigma_(n x) n_x + sigma_(n y) n_y + sigma_(n z) n_z = \ & = (sigma_(x x) n_x + sigma_(x y) n_y + sigma_(x z) n_z) n_x + (sigma_(x y) n_x + sigma_(y y) n_y + sigma_(y z) n_z) n_y + (sigma_(x z) n_x + sigma_(y z) n_y + sigma_(z z) n_z) n_z = \ & = sigma_(x x) n_x^2 + sigma_(y y) n_y^2 + sigma_(z z) n_z^2 + 2sigma_(x y) n_x n_y + 2sigma_(y z) n_y n_z + 2sigma_(x z) n_x n_z
$

Касательная компонента
$
  tau_n = sqrt(sigma_n^2 - S_n^2)
$

Граничные условия (приложено давление $p$)
$
  sigma_(x x) n_x + sigma_(x y) n_y + sigma_(x z) n_z = p_x; quad sigma_(x y) n_x + sigma_(y y) n_y + sigma_(y z) n_z = p_y; quad sigma_(x z) n_x + sigma_(y z) n_y + sigma_(z z) n_z = p_z \
  [sigma_x] = vec(delim: "[", sigma_(x x), sigma_(x y), sigma_(x z)), space [sigma_y] = vec(delim: "[", sigma_(x y), sigma_(y y), sigma_(y z)), space [sigma_z] = vec(delim: "[", sigma_(x z), sigma_(x z), sigma_(z z)), space [p] = vec(delim: "[", p_x, p_y, p_z) \
  [sigma_x] n_x + [sigma_y] n_y + [sigma_z] n_z = [p]
$

== Тензор деформации. Формулы Коши

#v(1em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect3-3.png"),
    )
  ],
  [
    $
      arrow(u) = vec(u_x, u_y, u_z)
    $

    Предполагаем, что $M'A' = (M'A'')/(cos alpha_x) approx M'A''$ и $M'B' = (M'B'')/(cos alpha_y) approx M'B''$

    Деформации
    $
      & epsilon_(x x) = (dd(x) + u_x + pdv(u_x, x) dd(x) - u_x - dd(x))/dd(x) = pdv(u_x, x) \
      & epsilon_(y y) = pdv(u_y, y)
    $
  ],
)

Углы
$
  alpha_x approx sin alpha_x = (A'A'')/(M'A'') = 1/(1 + epsilon_(x x)) pdv(u_y, x) approx pdv(u_y, x),
  alpha_y approx pdv(u_x, y),
$
где $A'A'' = pdv(u_y, x) dd(x)$, $M'A'' = dd(x) (1 + epsilon_(x x))$

Сдвиговая деформация
$
  gamma_(x y) = pdv(u_x, y) + pdv(u_y, x)
$

Соотношения Коши
$
  epsilon_(i j) = 1/2 (pdv(u_i, x_j) + pdv(u_j, x_i)); quad epsilon_11 = 1/2 (pdv(u_1, x_1) + pdv(u_1, x_1)) = pdv(u_1, x_1); quad epsilon_12 = 1/2 (pdv(u_1, x_2) + pdv(u_2, x_1))
$

Тензор деформации
$
  epsilon_(i j) = mat(epsilon_(x x), gamma_(x y), gamma_(x z); gamma_(x y), epsilon_(y y), gamma_(y z); gamma_(x z), gamma_(y z), epsilon_(z z)) = mat(pdv(u_x, x), 1/2 (pdv(u_x, y) + pdv(u_y, x)), 1/2 (pdv(u_x, z) + pdv(u_z, x)); 1/2 (pdv(u_y, x) + pdv(u_x, y)), pdv(u_y, y), 1/2 (pdv(u_y, z) + pdv(u_z, y)); 1/2 (pdv(u_x, z) + pdv(u_z, x)), 1/2 (pdv(u_z, y) + pdv(u_y, z)), pdv(u_z, z))
$

=== Объемная деформация

#v(1em)

#grid(
  columns: (1fr, 2fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect3-4.png"),
    )
  ],
  [
    $
      dd(V) & = dd(x, y, z) \
      dd(V') & = (1 + epsilon_(x x)) dd(x) (1 + epsilon_(y y)) dd(y) (1 + epsilon_(z z)) dd(z) \
      & = (1 + epsilon_(x x) + epsilon_(y y) + epsilon_(z z) + epsilon_(x x) epsilon_(y y) + epsilon_(x x) epsilon_(z z) + epsilon_(y y) epsilon_(z z) + epsilon_(x x) epsilon_(y y) epsilon_(z z)) dd(x, y, z)
    $

    Объемная деформация
    $
      dd(V', V, prod: -)/dd(V) = epsilon_(x x) + epsilon_(y y) + epsilon_(z z) = theta
    $
  ],
)

=== Уравнения совместности деформаций Сен-Венана

#v(1em)

$
  epsilon_(x x) = pdv(u_x, x), space epsilon_(y y) = pdv(u_y, y) \
  pdv(epsilon_(x x), y, 2) + pdv(epsilon_(y y), x, 2) = pdv(u_x, x, y, [1, 2]) + pdv(u_y, y, x, [1, 2]) = pdv(, x, y) (pdv(u_x, y) + pdv(u_y, x))
$

Соответственно первые 3 уравнения совместности
$
  pdv(epsilon_(x x), y, 2) + pdv(epsilon_(y y), x, 2) = pdv(, x, y) gamma_(x y); quad pdv(epsilon_(x x), z, 2) + pdv(epsilon_(z z), x, 2) = pdv(, x, z) gamma_(x z); quad pdv(epsilon_(y y), z, 2) + pdv(epsilon_(z z), y, 2) = pdv(, y, z) gamma_(y z)
$

А также посчитаем
$
  pdv(gamma_(x y), z) - pdv(gamma_(y z), x) + pdv(gamma_(z x), y) = pdv(, z) (pdv(u_y, x) + pdv(u_x, y)) - pdv(, x) (pdv(u_z, y) + pdv(u_y, z)) + pdv(, y) (pdv(u_x, z) + pdv(u_z, x)) \
  pdv(, x) (pdv(, z) (pdv(u_x, y)) + pdv(, y) (pdv(u_x, z))) = 2pdv(epsilon_(x x), y, z)
$

Получим ещё 3 уравнения
$
  pdv(, x) (pdv(gamma_(x y), z) - pdv(gamma_(y z), x) + pdv(gamma_(z x), y)) = 2pdv(epsilon_(x x), y, z) \
  pdv(, y) (pdv(gamma_(y z), x) - pdv(gamma_(z x), y) + pdv(gamma_(x y), z)) = 2pdv(epsilon_(y y), x, z) \
  pdv(, z) (pdv(gamma_(z x), y) - pdv(gamma_(x y), z) + pdv(gamma_(y z), x)) = 2pdv(epsilon_(z z), x, y)
$

== Закон Гука

#v(1em)

Для одномерного случая
$
  sigma = E epsilon => epsilon = sigma/E
$

Для трехмерного случая
$
  & epsilon_11 = sigma_11/E - mu/E sigma_22 - mu/E sigma_33 + 0sigma_12 + 0sigma_13 + 0sigma_23, \
  & epsilon_22 = -mu/E sigma_11 + 1/E sigma_22 - mu/E sigma_33 + 0sigma_12 + 0sigma_13 + 0sigma_23, \
  & epsilon_33 = -mu/E sigma_11 - mu/E sigma_22 + 1/E sigma_33 + 0sigma_12 + 0sigma_13 + 0sigma_23, \
  & gamma_12 = 0sigma_11 + 0sigma_22 + 0sigma_33 + 1/G sigma_12 + 0sigma_13 + 0sigma_23, \
  & gamma_13 = 0sigma_11 + 0sigma_22 + 0sigma_33 + 0sigma_12 + 1/G sigma_13 + 0sigma_23, \
  & gamma_23 = 0sigma_11 + 0sigma_22 + 0sigma_33 + 0sigma_12 + 0sigma_13 + 1/G sigma_23,
$
где $G = E/(2(1 + mu))$, $mu$ -- коэффициент Пуассона
$
  nu = mu = -epsilon_"поперечная"/epsilon_"продольная", space -1 < mu < 0.5
$
Материалы с отрицательным коэффициентом Пуассона называются ауксетиками

Можно записать коэффициенты в матричном виде
$
  vec(epsilon_11, epsilon_22, epsilon_33, gamma_12, gamma_13, gamma_23) = mat(
    C_11, C_12, C_13, C_14, C_15, C_16;
    C_21, C_22, C_23, C_24, C_25, C_26;
    C_31, C_32, C_33, C_34, C_35, C_36;
    C_41, C_42, C_43, C_44, C_45, C_46;
    C_51, C_52, C_53, C_54, C_55, C_56;
    C_61, C_62, C_63, C_64, C_65, C_66;
  ) vec(sigma_11, sigma_22, sigma_33, sigma_12, sigma_13, sigma_23)
$

Отсюда имеем
$
  epsilon_(x x) = 1/E (sigma_(x x) - nu (sigma_(y y) + sigma_(z z))); quad epsilon_(y y) = 1/E (sigma_(y y) - nu (sigma_(x x) + sigma_(z z))); quad epsilon_(z z) = 1/E (sigma_(z z) - nu (sigma_(x x) + sigma_(y y))) \
  gamma_(x y) = 1/G sigma_(x y); quad gamma_(y z) = 1/G sigma_(y z); quad gamma_(z x) = 1/G sigma_(z x)
$

Суммарно получим
$
  epsilon_(x x) + epsilon_(y y) + epsilon_(z z) = 1/E (sigma_(x x) + sigma_(y y) + sigma_(z z) - 2mu (sigma_(x x) + sigma_(y y) + sigma_(z z)))
$

Обозначим
$
  sigma_0 = 1/3 (sigma_(x x) + sigma_(y y) + sigma_(z z)) \
  theta = epsilon_(x x) + epsilon_(y y) + epsilon_(z z)
$

Итого
$
  theta = underbrace((3(1 - 2mu))/E, K space ("или" B) \ sscript("объемный модуль упругости")) sigma_0
$

Запишем
$
  epsilon_(x x) = 1/E (sigma_(x x) + mu sigma_(x x) - mu (sigma_(x x) + sigma_(y y) + sigma_(z z))) = (1 + mu)/E sigma_(x x) - (3mu)/E sigma_0 = 1/(2G) sigma_(x x) - (3mu)/E E/(3(1 - 2mu)) theta = sigma_(x x)/(2G) - mu/(1 - 2mu) theta
$

Следовательно
$
  sigma_(x x) = 2G epsilon_(x x) + lambda theta,
$
где $lambda$ -- постоянная Коши
$
  lambda = (2G mu)/(1 - 2mu) = (E mu)/((1 + mu)(1 - 2mu))
$

Остальные напряжения
$
  sigma_(y y) = 2G epsilon_(y y) + lambda theta; quad sigma_(z z) = 2G epsilon_(z z) + lambda theta \
  sigma_(x y) = G gamma_(x y); quad sigma_(x z) = G gamma_(x z); quad sigma_(y z) = G gamma_(y z)
$

=== Уравнение теории упругости в перемещениях

#v(1em)

$
  pdv(sigma_(x x), x) + pdv(sigma_(x y), y) + pdv(sigma_(x z), z) + X = 0,
$

где $sigma_(x x) = 2G pdv(u_x, x) + lambda theta$, $sigma_(x y) = G (pdv(u_x, y) + pdv(u_y, x))$, $sigma_(x z) = G (pdv(u_z, x) + pdv(u_x, z))$, $theta = pdv(u_x, x) + pdv(u_y, y) + pdv(u_z, z)$,
$
  2G pdv(u_x, x, 2) + lambda pdv(theta, x) + G (pdv(u_x, y, 2) + pdv(u_y, x, y)) + G (pdv(u_z, x, z) + pdv(u_x, z, 2)) + X = 0 \
  G (pdv(u_x, x, 2) + pdv(u_x, y, 2) + pdv(u_x, z, 2)) + G pdv(, x) (pdv(u_x, x) + pdv(u_y, y) + pdv(u_z, z)) + lambda pdv(theta, x) + X = 0
$

Получим уравнения Ламе
$
  G laplace u_x + (G + lambda) pdv(theta, x) + X = 0; quad G laplace u_y + (G + lambda) pdv(theta, y) + Y = 0; quad G laplace u_z + (G + lambda) pdv(theta, z) + Z = 0
$

= Балочно-стержневые системы

== Кинематический анализ

#v(1em)

#grid(
  columns: (3fr, 1fr),
  column-gutter: 1em,
  [
    Формула Чебышева
    $
      "2D:" 2У + 3Д - С = W, \
      "3D:" 3У + 6Б - С = W,
    $
    где У -- узел, Д -- диск, Б -- блок, С -- стержень, $W$ -- число степеней свободы. Стержни работают только на растяжение-сжатие.

    Мгновенные механизмы позволяют телу немного передвинуться (примеры: узел закреплен двумя стержнями, попарно параллельными друг другу, линия опорных стержней пересекаются в одной точке)
  ],
  [
    #figure(
      image("source-figures/lect4-1.png"),
    )
  ],
)

#grid(
  columns: (1fr, 1.5fr),
  column-gutter: 1em,
  align: center,
  [
    Свободные
    #figure(
      image("source-figures/lect4-2.png", width: 50%),
    )
  ],
  [
    Нормально закрепленные
    #figure(
      image("source-figures/lect4-3.png", width: 50%),
    )
  ],
)

#grid(
  columns: (1fr, 2.5fr),
  column-gutter: 1em,
  align: horizon,
  [
    #figure(
      (
        image("source-figures/lect4-4.png"),
        image("source-figures/lect4-5.png"),
        image("source-figures/lect4-6.png"),
      ).join(),
    )
  ],
  [
    Соответственно сверху вниз
    $
      W = 4 dot 2 + 3 dot 0 - 8 = 0, \
      W = 0 dot 2 + 3 dot 1 - 4 = -1, \
      W = 3Д - 2(Ш) - С,
    $
    где $Ш$ -- шарнир
  ],
)

#grid(
  columns: (4fr, 1fr),
  column-gutter: 1em,
  [
    Необходимый признак геометрической неизменяемости -- расстояние между точками тела меняется без деформации
    + Нормально закрепленная система -- $W <= 0$
    + Плоская свободная система -- $W <= 3$
    + Пространственная свободная система -- $W <= 6$
  ],
  [
    #figure(
      image("source-figures/lect4-7.png"),
    )
  ],
)

#grid(
  columns: (1fr, 1.5fr),
  column-gutter: 1em,
  [
    #figure(
      (
        image("source-figures/lect4-8.png"),
        image("source-figures/lect4-9.png"),
      ).join(),
    )
  ],
  [
    Для верхней системы имеем
    $
      cases(
        N_1 a + N_2 (a + b) = 0,
        N_1 a + N_2 (a + b) = 0,
      )
    $
    Количество решений бесконечно большое

    Для нижней системы
    $
      cases(
        N_1 a + N_2 (a + b) = 0,
        N_1 (a + b) + N_2 a = 0,
      )
    $
    Получается тривиальное решение $N_1 = N_2 = 0$
  ],
)

=== Метод вырезания узлов

#v(1em)

#grid(
  columns: (2fr, 1fr),
  column-gutter: 1em,
  align: horizon,
  [
    #figure(
      image("source-figures/lect4-10.png"),
    )
  ],
  [
    $
      W = 2У - 8 = 0
    $

    Запишем уравнения для нахождения реакций
    $
      sum x: R_(4x) + P = 0 => R_(4x) = -P \
      sum y: R_(4y) + R_(3y) => R_(4y) = -R_(3y) \
      sum M_4: -R_(3y) a + P a => R_(3y) = P
    $
  ],
)

Запишем уравнения для первого узла
$
  sum x: N_12 = 0 \
  sum y: N_14 = 0
$

Для третьего
$
  sum x: N_34 = 0 \
  sum y: N_32 + P => N_32 = -P
$

Для второго
$
  sum y: -N_24 dot 1/sqrt(2) - N_23 = 0 => N_24 = -sqrt(2) N_23 = sqrt(2) P
$

#figure(
  image("source-figures/lect4-11.png"),
)

Вырежем крайний справа узел
$
  sum y: -P - 1/2 N_89 = 0 => N_89 = -2P \
  sum x: -N_87 - N_89 dot sqrt(3)/2 = 0 => N_87 = -P sqrt(3)
$

Теперь девятый
$
  sum y': N_97 = 0 \
  sum x': N_98 - N_910 = 0 => N_98 = N_910
$

Седьмой узел
$
  sum y: N_710 = 0 \
  sum x: N_87 - N_67 = 0 => N_67 = N_87 = -P sqrt(3)
$


#grid(
  columns: (1.5fr, 1fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect4-12.png"),
    )
  ],
  [
    $
      W = 2 dot 6 - 12 = 0
    $

    Часть решения упущена, вот значения из вырезанных узлов
    $
      N_12 = 0, space N_16 = 0, space N_25 = 0, space N_34 = 0, \ N_32 = P, space N_54 = P/2, space N_24 = -sqrt(2)/2 P
    $

    Можно вырезать не только узлы, но и участки
    $
      sum M_6: N_12 = 0
    $
  ],
)

$
  sum y: N_62 dot 1/sqrt(2) - P/2 = 0 => N_62 = sqrt(2)/2 P \
  sum x: N_62 dot 1/sqrt(2) + N_56 - P = 0 => N_56 = P - sqrt(2)/2 P dot 1/sqrt(2) = P/2
$

== Перемещения стержневых систем

#v(1em)

#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect5-1.png", width: 90%),
      caption: [],
    ) <работа_прямо>

    Для графика снизу (@работа_прямо)
    $
      A = 1/2 P_i v_i
    $
    Для тел сверху (@работа_прямо)
    $
      A = P u "или" A = P v
    $
  ],
  [
    #figure(
      image("source-figures/lect5-2.png", width: 40%),
    )

    $
      A = P u cos alpha
    $
  ],
  [
    #figure(
      image("source-figures/lect5-3.png", width: 50%),
    )

    $
      M = P u \
      theta -> 0 => A = 2P theta a/2 = P a theta = M theta
    $
  ],
)

Теорема Клапейрона
$
  A = sum_(i=1)^n P_i v_i
$

#grid(
  columns: (1fr, 3fr),
  column-gutter: 1em,
  [
    #figure(
      (
        image("source-figures/lect5-4.png"),
        image("source-figures/lect5-5.png"),
      ).join(),
    )
  ],
  [
    $
      A = A_1 + A_2 + P_1 v_12
    $
    Для консольных балок
    $
      A_1 = P_1 v_1, \
      A_2 = P_2 v_2, \
      A = A_1 + A_2 + P_1 v_12,
    $
    где $v_12$ -- перемещение по направлению силы $P_1$ после приложения силы $P_2$.

    Теорема о взаимности Бетти
    $
      A = A_2 + A_1 + P_2 v_21 => #rect[$ P_1 v_12 = P_2 v_21 $]
    $
    Если $P_1 = P_2$, то получим теорему о взаимности Максвелла
    $
      v_12 = v_21
    $
  ],
)

#grid(
  columns: (1fr, 4fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect5-6.png"),
    )
  ],
  [
    $
      F Ddd(l(p)) = p Ddd(V(F)) \
      epsilon_l = -p/E + mu p/E dot 2 \
      Ddd(l(p)) = epsilon_l l = -(1 - 2mu)/E l p \
      Ddd(V(F)) = (F Ddd(l(p)))/p \
      Ddd(V) = -(1 - 2mu)/E l F
    $
  ],
)

== Потенциальная энергия деформации стержневой системы

#v(1em)

#grid(
  columns: (2fr, 1fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect5-7.png"),
    )
  ],
  [
    $
      sigma = E epsilon = N/A \
      epsilon = Ddd(l)/l => Ddd(l) = l epsilon \
      Delta(dd(x)) = (N dd(x))/(E A) \
      dd(U_N) = 1/2 N Delta(dd(x)) = 1/2 (N N dd(x))/(E A) = \ = 1/2 (N^2 dd(x))/(E A)
    $
  ],
)

#grid(
  columns: (1fr, 5fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect5-8.png"),
    )
  ],
  [
    $
      dd(theta) = dd(x)/rho \
      dd(U_m) = 1/2 M_y dd(theta) = 1/2 M_y/rho dd(x) \
      1/rho = M_y/(E I_z) => dd(U_m) = M_y^2/(2 E I_z) dd(x)
    $
  ],
)

Общая формула для упругой энергии стержня
$
  dd(U) = sum_(j=1)^N (integral_l_j N^2/(2E A) dd(x) + integral_l_j M_y^2/(2E I_z) dd(x) + integral_l_j M_z^2/(2E I_y) dd(x) + integral_l_j M_"кр"^2/(2G I_p) dd(x) + K_z integral_l_j Q_z^2/(2G A) dd(x) + integral_l_j Q_y^2/(2G A) dd(x)),
$
где $K_z$ и $K_y$ -- константы, зависящая от геометрии сечения. Последние две слагаемые часто оказываются пренебрежимо малы, поэтому их можно опускать. Вместо $dd(x)$ можно взять $dd(s)$ (интегрирование по длине).

У стержневых систем
$
  U_"стержня" = sum_(i=1)^n integral_0^(l_i) N_i^2/(2E_i A_i) dd(s) = sum_(i=1)^n N_i^2/(2E_i A_i) integral_0^(l_i) dd(s) = sum_(i=1)^n (N_i^2 l_i)/(2E_i A_i)
$

=== Теорема Кастильяно

#v(1em)

#grid(
  columns: (3fr, 1fr),
  column-gutter: 1em,
  [
    Рассмотрим систему, нагруженную системой сил
    $
      U = U(P_1, P_2, ..., P_n)
    $
    $P_i$ получает приращение $dd(P_i)$, получим
    $
      tilde(U) = U + pdv(U, P_i) dd(P_i)
    $
    Приращение работы
    $
      tilde(A) = A + 1/2 dd(P_i, v_i) + v_i dd(P_i),
    $
    где $dd(v_i)$ -- приращение перемещения $v_i$. Уберем очень малые величины
    $
      tilde(A) = A + v_i dd(P_i)
    $
    При этом $tilde(U) = tilde(A)$ и $U = A$
    $
      pdv(U, P_i) dd(P_i) = v_i dd(P_i) => v_i = pdv(U, P_i)
    $

    Теорема Кастильяно -- перемещение точки приложения силы в направлении действия этой силы равно частной производной от внутренней энергии деформации по этой силе.
  ],
  [
    #figure(
      image("source-figures/lect6-1.png"),
    )
  ],
)

#grid(
  columns: (1.5fr, 1fr),
  column-gutter: 1em,
  [
    Пример на эту теорему
    $
      U = integral_0^L M_z^2/(2E I_y) dd(s) = integral_0^L (-P x)^2/(2E (b h^3)/12) dd(s) = \ = (6P^2)/(E b h^3) integral_0^L x^2 dd(s) = (6P^2)/(E b h^3) L^3/3 = (2P^2 L^3)/(E b h^3)
    $
    Воспользуемся теоремой
    $
      v_i = pdv(U, P) = (4P L^3)/(E b h^3)
    $
  ],
  [
    #figure(
      image("source-figures/lect6-2.png"),
    )
  ],
)

== Интеграл Мора

#v(1em)

#grid(
  columns: (4.5fr, 1fr),
  column-gutter: 1em,
  [
    Возьмем точку $m$, к которой не приложена нагрузка. Силовые факторы в исходной системе $N$, $Q_z$, $Q_y$, $M_y$, $M_z$, $M_"кр"$, в единичной системе $overline(N)$, $overline(Q_z)$, $overline(Q_y)$, $overline(M_y)$, $overline(M_z)$, $overline(M_"кр")$.

    $
      tilde(A) = overline(A) + A + 1 dot v_i
    $
    Внутренние усилия в системе с учетом всех нагрузок
    $
      tilde(N) = N + overline(N)
    $
    Остальные силовые факторы получаются аналогично
  ],
  [
    #figure(
      image("source-figures/lect6-3.png"),
    )
  ],
)

$
  tilde(U) & = 1/2 sum_(i=1)^N (integral_l_i tilde(N)_i^2/(E_i A_i) dd(s) + ... + K_y integral_0^(l_i) tilde(Q)_(y i)^2/(G_i A_i) dd(s)) = \
  & = 1/2 sum_(i=1)^N (integral_0^(l_i) (N_i + overline(N)_i)^2/(E_i A_i) dd(s) + ... + K_y integral_0^(l_i) (Q_(y i) + overline(Q)_(y i))^2/(G_i A_i) dd(s)) = \
  & = 1/2 sum_(i=1)^N (integral_0^(l_i) (N_i^2 + 2N_i overline(N)_i overline(N)_i^2)/(E_i A_i) dd(s) + ... + K_y integral_0^(l_i) (Q_(y i)^2 + 2Q_y overline(Q)_(y i) + overline(Q)_(y i)^2)/(G_i A_i) dd(s)) \
  tilde(U) & = U + overline(U) + sum_(i=1)^N [integral_0^(l_i) (N_i overline(N_i))/(E_i A_i) dd(s) + ... + integral_0^(l_i) (Q_(y i) overline(Q)_(y i))/(G_i A_i) dd(s)]
$

Получим, что
$
  1 dot v_i = sum_(i=1)^N [integral_0^(l_i) (N_i overline(N_i))/(E_i A_i) dd(s) + ... + integral_0^(l_i) (Q_(y i) overline(Q)_(y i))/(G_i A_i) dd(s)]
$

Решим ту же задачу интегралом Мора
$
  overline(M) = x \
  integral_0^L (M overline(M))/(E I) dd(x) = integral_0^L (-P x x)/(E I) dd(x) = evaluated(-(P x^3)/(3E I))_0^L = -(P L^3)/(3E I) = -(P L^3 dot 12)/(3E b h^3) = -(4P L^3)/(E b h^3)
$

Для стержневой системы имеем
$
  v_(i "стержневой") = sum_(i=1)^N (N_i overline(N)_i)/(E_i A_i) l_i
$

#grid(
  columns: (1fr, 3fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect6-4.png"),
    )
  ],
  [
    Монтажная деформация
    $
      sigma = N/A = E epsilon => N/A = E Ddd(l)/l => N = (Ddd(l)/l E A)_i
    $
  ],
)

Температурная деформация
$
  epsilon_т = alpha Ddd(T) => Ddd(l_т)/l = alpha Ddd(T) => N_т = (alpha Ddd(T) E A)
$

#grid(
  columns: (2fr, 1fr),
  column-gutter: 1em,
  [
    Рассмотрим пример
    $
      W = 2 dot 4 - 8 = 0
    $
    Реакции
    $
      R_(3y) = -P, space R_(3x) = -P, space R_(2y) = P
    $
    Усилия в стержнях
    $
      N_14 = 0, space N_43 = 0, space N_12 = -P, space N_32 = 0, space N_13 = P sqrt(2)
    $

    Без учета температурной нагрузки
    $
      U = sum_(i=1)^N (N_i^2 l_i)/(2E_i A_i) = 1/(2E A) ((-P)^2 dot a + (P sqrt(2))^2 dot a sqrt(2)) = (P^2 a)/(2E A) (1 + 2sqrt(2)),
    $
    возьмем $E A = const$
  ],
  [
    #figure(
      image("source-figures/lect6-5.png"),
    )
  ],
)

По теореме Кастильяно
$
  v_i = pdv(U, P) = (P a)/(E A) (1 + 2sqrt(2))
$

Для применения интеграла Мора приложим единичную нагрузку в ту же сторону, тогда в значениях $N$ нужно вместо $P$ подставить 1.

$
  v_i = sum_(i=1)^N integral (N_i overline(N)_i)/(E A) dd(s) = (-P dot (-1))/(E A) a + (sqrt(2) P dot sqrt(2))/(E A) dot sqrt(2) a = (P a)/(E A) (1 + 2sqrt(2))
$

Для нахождения #text(green)[_вертикального_] перемещения нужно пересчитать усилия. Реакции
$
  R_(3y) = 0, R_(2y) = -1
$
Усилия
$
  overline(N)_43 = 0, space overline(N)_13 = 0, space overline(N)_32 = 0, space overline(N)_14 = 0, space overline(N)_12 = 1
$
Интеграл Мора
$
  v_i = (-P dot 1)/(E A) dot a = -(P a)/(E A)
$
(минус значит, что перемещение идет вниз)

Теперь нагреем стержень 4-3
$
  N_т_43 = alpha Ddd(T) E A
$

Суммарное перемещение
$
  v_i = ((N_43 + N_т_43) overline(N)_43)/(E A) L_43 = ((-P + alpha dot 80E A) a)/(E A)
$

== Метод сил

#v(1em)

#grid(
  columns: (1.5fr, 1fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect7-1.png"),
    )
  ],
  [
    $
      W = 2У + 3Д - С = 2 dot 8 + 3 dot 0 - 16 = 0,
    $
    или
    $
      W = 3Д - 2Т - С_"ОП" = \ = 3 dot 13 - 2 (1 dot 2 + 2 dot 2 + 3 dot 4) - 3 = 0,
    $
    где Д отмечены на рисунке #text(purple)[так]\; Т -- простые шарниры (одинарный -- соединяют два стержня, три стержня -- двукратный, четыре -- трехкратный и так далее), подставляется как сумма произведений кратности на количество; $С_"ОП"$ -- опорные стержни.
  ],
)

Степень статической неопределимости для нормально закрепленной системы
$
  N = -W,
$
у свободной двумерной
$
  N = 3 - W,
$
у свободной трехмерной
$
  N = 6 - W
$

#figure(
  image("source-figures/lect7-2.png"),
)

ЗС -- заданная система
$
  W = 3 dot 1 - 2 dot 0 - (2 + 3) = -2 => N = 2,
$
заделка эквивалентна 3 стержням.

Основной системой метода сил называют геометрически неизменяемую и статически определимую систему, которая получается из заданной удалением лишних связей, а эквивалентная система получается из основной заменой лишних связей из заданной системы соответствующими усилиями (реакциями отброшенных связей $X_1$, $X_2$, ..., $X_n$).

Красным перечеркнута геометрически мгновенно изменяемая система.

Требование о равенстве 0 суммарных перемещений в направлении сил $X_i$ в эквивалентной системе приводит к системе уравнений относительно неизвестных сил. Приняв $X_i = 1$, можно записать уравнение в канонической форме.

Пусть $Delta_i$ -- перемещение в направлении $i$-ой связи
$
  Delta_i = Delta_(i 0) + delta_(i 1) X_1 + delta_(i 2) X_2 + ... + delta_(i n) X_n,
$
где $Delta_(i 0)$ -- перемещение от внешних сил; $delta_(i k)$ -- перемещение в направление $i$-ой связи от действия единичной силы $overline(X)_k$ ($delta_(i k) = S_(k i)$). Получаем
$
  Delta_(i 0) + sum_(k=1)^n delta_(i k) X_k = 0 space forall i = 1, 2, ..., n
$

= Вариационные методы теории упругости

#v(1em)

#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 1em,
  align: horizon,
  [
    Линейно-упругое тело
    $
      A = 1/2 P v
    $

    #figure(
      image("source-figures/lect8-1.png"),
    )
  ],
  [
    #figure(
      image("source-figures/lect8-2.png"),
    )
  ],
  [
    #figure(
      image("source-figures/lect8-3.png"),
    )

    $
      A(v) = integral_0^v P(v) dd(v)
    $
  ],
)

Потенциал силы $P$
$
  Pi(v) = -P v
$

$P$ получает приращение $ddd(P)$, тогда $v$ получит приращение $ddd(v)$
$
  Ddd(A) = P ddd(v) + 1/2 ddd(P, v) + ...
$

Возможная (виртуальная) работа силы $P$
$
  ddd(A) = P ddd(v)
$

Изменение потенциала
$
  Ddd(Pi) = Pi(v + ddd(v)) - Pi(v) = -P(v + ddd(v)) - (-P v) = -P ddd(v)
$

Вариация потенциала работы
$
  ddd(Pi) = -P ddd(v) = -ddd(A)
$

#grid(
  columns: (1fr, 3fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect8-4.png"),
    )
  ],
  [
    $omega$ -- поверхность тела
    $
      omega = omega_p + omega_n,
    $
    где $omega_n$ -- часть поверхности, где заданы перемещения; $omega_p$ -- часть, свободная от закреплений.
  ],
)

Вектор объемной силы
$
  [R] = vec(delim: "[", R_x, R_y, R_z)
$

Прочие векторы
$
  [P] = vec(delim: "[", P_x, P_y, P_z), space [u] = vec(delim: "[", u_x, u_y, u_z)
$

Работа объемных сил в малом объеме $dd(tau)$
$
  1/2 (R_x u_x + R_y u_y + R_z u_z) dd(tau)
$

Работа всех сил
$
  A & = 1/2 [integral_tau (R_x u_x + R_y u_y + R_z u_z) dd(tau) + integral_omega (P_x u_x + P_y u_y + P_z u_z) dd(omega)] = \
  & = integral_tau [u]^TT [R] dd(tau) + integral_omega [u]^TT [P] dd(omega)
$

Вариация работы
$
  ddd(A) = integral_tau (R_x dd(u_x) + R_y dd(u_y) + R_z dd(u_z)) dd(tau) + integral_omega (P_x ddd(u_x) + P_y ddd(u_y) + P_z ddd(u_z)) dd(omega)
$

Введем вектор
$
  [ddd(u)] = vec(delim: "[", ddd(u_x), ddd(u_y), ddd(u_z))
$

Тогда векторная форма
$
  & ddd(A) = integral_tau [ddd(u)]^TT [R] dd(tau) + integral_omega [ddd(u)]^TT [P] dd(omega) \
  & ddd(A) = integral_tau [ddd(u)]^TT [R] dd(tau) + integral_(omega_p) [ddd(u)]^TT [P] dd(omega)
$

Вариация потенциала
$
  ddd(Pi) = -(integral_tau [ddd(u)]^TT [R] dd(tau) + integral_(omega_p) [ddd(u)]^TT [P] dd(omega))
$

Потенциал
$
  Pi = -(integral_tau [u]^TT [R] dd(tau) + integral_(omega_p) [u]^TT [P] dd(omega))
$

== Потенциальная энергия деформации

#v(1em)

#grid(
  columns: (1.5fr, 1fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect8-5.png"),
    )
  ],
  [
    Работа нормального напряжения
    $
      1/2 sigma_(x x) dd(y, z) dot epsilon_(x x) dd(x) = 1/2 sigma_(x x) epsilon_(x x) dd(tau),
    $
    где $dd(tau)$ -- элемент объема.

    Работа касательных напряжений
    $
      1/2 sigma_(x y) dd(x, z) dot gamma_(x y) dd(y) = 1/2 sigma_(x y) gamma_(x y) dd(tau)
    $
  ],
)

Потенциальная энергия объема
$
  dd(U) = 1/2 (sigma_(x x) epsilon_(x x) + sigma_(y y) epsilon_(y y) + sigma_(z z) epsilon_(z z) + sigma_(x y) gamma_(x y) + sigma_(x z) gamma_(x z) + sigma_(y z) gamma_(y z)) dd(tau)
$

Удельная потенциальная энергия деформаций
$
  W = dv(u, tau) = 1/2 (sigma_(x x) epsilon_(x x) + sigma_(y y) epsilon_(y y) + sigma_(z z) epsilon_(z z) + sigma_(x y) gamma_(x y) + sigma_(x z) gamma_(x z) + sigma_(y z) gamma_(y z))
$

Соответственно векторы напряжений и деформаций
$
  [sigma] = vec(delim: "[", sigma_(x x), sigma_(y y), sigma_(z z), sigma_(x y), sigma_(y z), sigma_(z x)), space [epsilon] = vec(delim: "[", epsilon_(x x), epsilon_(y y), epsilon_(z z), gamma_(x y), gamma_(y z), gamma_(z x))
$

Иногда можно встретиться с нотацией Фойгта (особенно в композитах): $sigma_(x x)$, $sigma_(y y)$, $sigma_(z z)$, $sigma_(y z)$, $sigma_(x z)$, $sigma_(x y)$.

Матричный вид $W$
$
  W = 1/2 [sigma]^TT [epsilon] = 1/2 [epsilon]^TT [sigma]
$

Объемная потенциальная энергия деформации
$
  U = integral_tau W dd(tau)
$

Матричная запись закона Гука
$
  [sigma] = [k] [epsilon] => [epsilon] = [Phi] [sigma],
$
где $[Phi] = mat(delim: "[", 1/E, -mu/E, -mu/E, 0, 0, 0; ...; ...; ...; ...; ...)$

Тогда запишем $W$ как
$
  W = 1/2 [epsilon]^TT [k] [epsilon]; space W = 1/2 [sigma]^TT [Phi] [sigma]
$

Подставим туда $[sigma]$ и $[Phi]$
$
  W = G/2 [2(epsilon_(x x)^2 + epsilon_(y y)^2 + epsilon_(z z)^2) + gamma_(x y)^2 + gamma_(y z)^2 + gamma_(z x)^2] + lambda/2 theta^2
$

При этом всём $W >= 0$

Также имеем
$
  W = (1 + mu)/(2E) [sigma_(x x)^2 + sigma_(y y)^2 + sigma_(z z)^2 + 2(sigma_(x y)^2 + sigma_(y z)^2 + sigma_(z x)^2)] - mu/(2E) (sigma_(x x) + sigma_(y y) + sigma_(z z))^2
$

Приращения значений
$
  ddd(sigma_(x x)), ddd(sigma_(y y)), ddd(sigma_(z z)), ddd(sigma_(x y)), ddd(sigma_(y z)), ddd(sigma_(z x)) \
  ddd(u_x), ddd(u_y), ddd(u_z) \
  ddd(epsilon_(x x)), ddd(epsilon_(y y)), ddd(epsilon_(z z)), ddd(epsilon_(x y)), ddd(epsilon_(y z)), ddd(epsilon_(z x))
$

$
  ddd(W) = [ddd(epsilon)]^TT [sigma] \
  [ddd(U)] = integral_tau ddd(W) dd(tau) = integral_tau [ddd(epsilon)]^TT [sigma] dd(tau)
$

#grid(
  columns: (1fr, 4fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect9-1.png"),
    )
  ],
  [
    $
      [R] = vec(delim: "[", R_x, R_y, R_z), space p = vec(delim: "[", p_x, p_y, p_z) \
      u = vec(delim: "[", u_x (x, y, z), u_y (x, y, z), u_z (x, y, z)), ddd(u) = vec(delim: "[", ddd(u_x) (x, y, z), ddd(u_y) (x, y, z), ddd(u_z) (x, y, z))
    $
    $omega_u$ -- часть границы, где заданы перемещения, $omega_p$ -- часть границы, где заданы нагрузки
  ],
)

$
  ddd(A) = integral_tau [ddd(u)]^TT [R] dd(tau) + integral_omega_p [ddd(u)]^TT [p] dd(omega) \
  ddd(U) = integral_tau [ddd(epsilon)]^TT [sigma] dd(tau) = integral_tau (sigma_(x x) ddd(epsilon_(x x)) + sigma_(y y) ddd(epsilon_(y y)) + ... + sigma_(x z) ddd(gamma_(x z))) dd(tau)
$

Воспользуемся соотношениями Коши
$
  ddd(U) = integral_tau {sigma_(x x) pdv(, x) (ddd(u_x)) + sigma_(x y) pdv(, x) (ddd(u_y)) + sigma_(x z) pdv(, x) (ddd(u_z)) + sigma_(x y) pdv(, y) (ddd(u_x)) + sigma_(y y) pdv(, y) (ddd(u_y)) + \ + sigma_(y z) pdv(, y) (ddd(u_z)) + sigma_(x z) pdv(, z) (ddd(u_x)) + sigma_(y z) pdv(, z) (ddd(u_y)) + sigma_(z z) pdv(, z) (ddd(u_z))} dd(tau) \
  ddd(U) = integral_tau (pdv([ddd(u)]^TT, x) [sigma_x] + pdv([ddd(u)]^TT, y) [sigma_y] + pdv([ddd(u)]^TT, z) [sigma_z]) dd(tau)
$

Вспомнив формулу $pdv(f, t) phi = pdv((f dot phi), t) - pdv(phi, t) f$, запишем
$
  ddd(U) = integral_tau {pdv(, x) ([ddd(u)]^TT [sigma_x]) + pdv(, y) ([ddd(u)]^TT [sigma_y]) + pdv(, z) ([ddd(u)]^TT [sigma_z])} dd(tau) - integral_tau [ddd(u)]^TT (pdv([sigma_x], x) + pdv([sigma_y], y) + pdv([sigma_z], z)) dd(tau)
$

Воспользуемся формулой Остроградского-Гаусса
$
  integral_t (pdv(Q_x, x) + pdv(Q_y, y) + pdv(Q_z, z)) dd(t) = integral_w (Q_x n_x + Q_y n_y + Q_z n_z) dd(w)
$
$[ddd(u)] = 0$ на $omega_n$
$
  ddd(U) = integral_omega_p [ddd(u)]^TT ([sigma_x] n_x + [sigma_y] n_y + [sigma_z] n_z) dd(omega) - integral_tau [ddd(u)]^TT (pdv([sigma_x], x) + pdv([sigma_y], y) + pdv([sigma_z], z)) dd(tau)
$

Итого
$
  ddd(U) = integral_omega_p [ddd(u)]^TT [p] + integral_tau [ddd(u)]^TT [R] = ddd(A)
$

Принцип возможных перемещений
$
  ddd(U) = ddd(A)
$
Для тела, находящегося в равновесии, работа внешних сил на любых возможных перемещениях равна вариации потенциальной энергии деформации. Отсюда $ddd(U + Pi) = 0$, пусть $V = U + Pi$ -- полная потенциальная энергия системы, тогда $ddd(V) = 0$ -- принцип Лагранжа -- среди всех перемещений, допускаемых наложенными на тело связями, в действительности будут реализовываться такие, для которых потенциальная энергия системы минимальна.

= Тонкостенные подкрепленные конструкции

#v(1em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  [
    Предположим #text(blue)[следующие направления] касательных напряжений в стержнях.

    В решениях используем следующую величину -- поток касательных сил
    $
      q = tau t [Н/м],
    $
    где $t$ -- толщина. В англоязычной литературе именуется shear flow.
  ],
  [
    #figure(
      image("source-figures/lect10-1.png"),
    )
  ],
)

#grid(
  columns: (1fr, 1.5fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect10-2.png"),
    )
  ],
  [
    Рассчитаем усилия в стержнях. Первое сечение
    $
      sum x: -N_A - N_E + 4000 dot sqrt(3)/2 = 0 \
      sum y: q_4 dot 300 - 5000 - 4000 dot 1/2 = 0 => q_4 = 23.33 \
      sum M_E: -N_A dot 300 + 5000 dot 250 + 2000 dot 750 + 3464 dot 100 => \ => N_A = 10321 => N_E = -6857
    $
  ],
)

#grid(
  columns: (1fr, 2fr),
  column-gutter: 1em,
  [
    #figure(
      (
        image("source-figures/lect10-3.png"),
        image("source-figures/lect10-4.png"),
        image("source-figures/lect10-5.png"),
        image("source-figures/lect10-6.png"),
      ).join(),
    )
  ],
  [
    Второе сечение
    $
      sum x: -N_B - N_F + 3464 = 0 \
      sum y: q_3 dot 300 - 2000 = 0 => q_3 = 6.67 \
      sum M_F: -N_B dot 300 + 3464 dot 100 + 2000 dot 500 => \ => N_B = 4488 => N_F = -1024
    $

    Третье сечение
    $
      sum x: -q_I dot 250 + q_(I I) dot 250 + 3464 = 0 => \ => (-q_I + q_(I I)) dot 250 = -3464 \
      sum y: q_I dot 200 + q_(I I) dot 100 - 2000 = 0 \
      cases(
        (q_I - q_(I I)) dot 250 = 3464,
        q_I dot 200 + q_(I I) dot 100 = 2000
      ) => cases(
        q_(I I) = 20 - 2q_I,
        (3q_I - 20) dot 250 = 3464,
      ) => cases(
        q_I = 11.3,
        q_(I I) = -2.6,
      )
    $

    Четвертое сечение
    $
      q_(I V) - q_(I I I) = 23.33 - 6.67 = 16.66 \
      5000 - 16.66 dot 300 approx 0
    $
  ],
)

== Структурная идеализация

#v(1em)

Балочные типы фюзеляжа -- монокок и полумонокок. Также фюзеляжи могут быть ферменными. Балочные фюзеляжи соответственно считаются как балки. За счет силового набора в полумонококе мы можем рассчитать изгиб для стрингеров, при этом шпангоуты разделяют стрингеры на мелкие участки, для каждой из которых отдельно считается в том числе потеря устойчивости.

#figure(
  image("source-figures/lect10-7.png"),
)

В случае монокока рассмотрим обшивку в двух точках как систему из двух стрингеров ($B_1$, $B_2$ от английского "Boom" -- площади поперечного сечения)
$
  sigma_1 B_1 b = sigma_2 t b b/2 + 1/2 (sigma_1 - sigma_2) t b dot 2/3 b \
  B_1 = (t b)/6 (2 + sigma_2/sigma_1)
$

Из условий симметрии
$
  B_2 = (t b)/6 (2 + sigma_1/sigma_2)
$

Найдем отношение напряжений
$
  sigma_2/sigma_1 = (M/I y_2)/(M/I y_1) = y_2/y_1
$

#grid(
  columns: (1.5fr, 1fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect10-8.png"),
    )
  ],
  [
    #figure(
      image("source-figures/lect10-9.png"),
    )
  ],
)

Преобразуем следующую систему $A_"уголка" = 300 "мм"^2$
$
  & B_1 = 300 + (3 dot 400)/6 (2 + (-200)/200) + (2 dot 600)/6 (2 + 150/200) = 1050 = B_6 \
  & B_2 = B_5 = 300 dot 2 + (2 dot 600)/6 (2 + 200/150) + (2.5 dot 300)/6 (2 + (-150)/150) + (1.5 dot 600)/6 (2 + 100/150) = 1791.7 \
  & B_3 = B_4 = 891.7
$

Найдем момент инерции системы относительно оси $x$
$
  I_(x x) = 2B_1 dot 200 + 2B_2 dot 150 + 2B_3 dot 100
$

#grid(
  columns: (1fr, 1.5fr),
  column-gutter: 1em,
  align: horizon,
  [
    #figure(
      image("source-figures/lect10-10.png"),
    )
  ],
  [
    $
      y_"цт" = (sum B_i y_i)/(sum B_i)
    $
  ],
)

= Теория пластин

#v(1em)

#grid(
  columns: (2fr, 1fr),
  column-gutter: 1em,
  [
    Пластины -- тела, у которого один из характерных размеров сильно меньше двух других. Эта характеристика называется толщиной, обозначим как $h$. Прерывистой линией обозначена срединная поверхность

    Виды пластин
    + Тонкие пластины с большими деформациями
    + Тонкие пластины с малыми деформациями
    + Толстые пластины (условно толщина больше 1/5 длины или ширины)
    + Мембраны
  ],
  [
    #figure(
      image("source-figures/lect11-1.png"),
    )
  ],
)

Пусть функция прогиба $w(x, y)$ -- перемещение срединной поверхности по оси $z$. Малые деформации -- $w <= 1/4 h$. Приведенная теория работает только для типа 2.

Гипотезы Кирхгофа
+ Нормальные к срединной плоскости отрезки остаются прямолинейными и нормальными к деформированной срединной поверхности и сохраняют свою длину
+ Слои, параллельные срединной поверхности не оказывают давления друг на друга ($sigma_z$ пренебрежимо мало)

#grid(
  columns: (2fr, 1fr),
  column-gutter: 1em,
  [
    Рассмотрим изгиб пластины. Сделаем такой разрез.

    Угол между касательной и линией $m_1 n_1$
    $
      alpha_x approx tg alpha_x = pdv(w, x) => alpha_x approx pdv(w, x)
    $

    Перемещение по оси $x$
    $
      u_x = -z sin alpha_x approx -z alpha_x => u_x approx -z pdv(w, x)
    $

    Соответственно перемещение по оси $y$
    $
      u_y = -z pdv(w, y)
    $
  ],
  [
    #figure(
      image("source-figures/lect11-2.png"),
    )
  ],
)

Проекция $m_1 n_1$ на ось $z$ равна $m_1 n_1 cos alpha_x approx m_1 n_1$. Будем считать $u_z = w(x, y)$.

Получим соотношения Коши для данного случая
$
  & epsilon_(x x) = pdv(u_x, x), space epsilon_(y y) = pdv(u_y, y), space epsilon_(z z) = pdv(u_z, z) \
  & gamma_(x y) = pdv(u_x, y) + pdv(u_y, x), space gamma_(y z) = pdv(u_y, z) + pdv(u_z, y), space gamma_(x z) = pdv(u_x, z) + pdv(u_z, x) \
  & epsilon_(x x) = -z pdv(w, x, 2), space epsilon_(y y) = -z pdv(w, y, 2), space epsilon_(z z) approx 0 \
  & gamma_(x y) = -2z pdv(w, x, y), space gamma_(y z) approx 0, space gamma_(x z) approx 0
$

Из этого получается $sigma_(z z) approx 0$, возникает плосконапряженное состояние
$
  & epsilon_(x x) = 1/E sigma_(x x) - nu/E sigma_(y y), space epsilon_(y y) = 1/E sigma_(y y) - nu/E sigma_(x x) => sigma_(y y) = E epsilon_(y y) + nu sigma_(x x) \
  & epsilon_(x x) = 1/E sigma_(x x) - nu/E (E epsilon_(y y) + nu sigma_(x x)) = 1/E sigma_(x x) - nu epsilon_(y y) - nu^2/E sigma_(x x) = sigma_(x x) (1/E - nu^2/E) - nu epsilon_(y y)
$

$
  sigma_(x x) (1 - nu^2)/E = epsilon_(x x) + nu epsilon_(y y) => sigma_(x x) = (epsilon_(x x) + nu epsilon_(y y)) dot E/(1 - nu^2)
$

Итого получим закон Гука для плоскодеформированного состояния
$
  sigma_(x x) = E/(1 - nu^2) (epsilon_(x x) + nu epsilon_(y y)), space sigma_(x x) = E/(1 - nu^2) (epsilon_(y y) + nu epsilon_(x x)), space sigma_(x y) = G gamma_(x y) = E/(2(1 + nu)) gamma_(x y)
$
Подставив сюда значения из формул выше
$
  sigma_(x x) = -(E z)/(1 - nu^2) (pdv(w, x, 2) + nu pdv(w, y, 2)), space sigma_(y y) = -(E z)/(1 - nu^2) (pdv(w, y, 2) + nu pdv(w, x, 2)), \
  sigma_(x y) = -(E z)/(1 + nu) pdv(w, x, y), space sigma_(x z) = G gamma_(x z), space sigma_(y z) = G gamma_(y z)
$

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  [
    Вырежем элемент из пластины.

    $
      dd(P_x) = integral_(-h/2)^(h/2) sigma_(x x) dd(y, z)
    $

    Силы считаются погонно. Погонная нормальная сила
    $
      N_x = integral_(-h/2)^(h/2) sigma_(x x) dd(z) space [Н/"мм"]
    $
  ],
  [
    #figure(
      image("source-figures/lect11-3.png"),
    )
  ],
)

Также вводим
$
  N_y = integral_(-h/2)^(h/2) sigma_(y y) dd(z)
$

Касательные погонные нагрузки
$
  N_(x y) = integral_(-h/2)^(h/2) sigma_(x y) dd(z)
$

Погонный изгибающий момент
$
  M_x = integral_(-h/2)^(h/2) sigma_(x x) z dd(z), space M_y = integral_(-h/2)^(h/2) sigma_(y y) z dd(z)
$

Погонный сдвигающий момент
$
  M_(x y) = M_(y x) = integral_(-h/2)^(h/2) sigma_(x z) z dd(z)
$

Погонные перерезывающие силы
$
  Q_x = integral_(-h/2)^(h/2) sigma_(x z) dd(z), space Q_y = integral_(-h/2)^(h/2) sigma_(y z) dd(z)
$

Подставим напряжение в $N_x$
$
  N_x = -E/(1 - nu^2) (pdv(w, x, 2) + nu pdv(w, y, 2)) integral_(-h/2)^(h/2) z dd(z) = 0
$
Аналогично $N_y = N_(x y) = 0$.

#grid(
  columns: (1fr, 4fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect12-1.png"),
    )
  ],
  [
    Кривизна#footnote[Обозначается как #sym.kappa или k]
    $
      1/r_x = pdv(, x) (pdv(w, x)) = kappa_x, space 1/r_y = pdv(, y) (pdv(w, y)) = kappa_y
    $
    Кручение
    $
      1/r_(x y) = pdv(, x) (pdv(w, y)) = kappa_(x y)
    $
    В матричном виде
    $
      mat(kappa_x, kappa_(x y); kappa_(x y), kappa_y)
    $
  ],
)

Для кривизны можно так же рисовать круг Мора.

Первый инвариант -- Гауссова кривизна -- $kappa_1 kappa_2$, второй инвариант -- средняя кривизна -- $kappa_x + kappa_y$

Вернемся к той пластине. Подставим напряжения в погонные моменты
$
  & M_x = -E/(1 - mu^2) (pdv(w, x, 2) + mu pdv(w, y, 2)) integral_(-h/2)^(h/2) z^2 dd(z), \
  & M_x = -D (pdv(w, x, 2) + mu pdv(w, y, 2)); quad M_y = -D (pdv(w, y, 2) + mu pdv(w, x, 2)); quad M_(x y) = -D (1 - mu) pdv(w, x, y),
$
где $D = (E h^3)/(12(1 - mu^2))$ -- изгибная жесткость пластины (цилиндрическая жесткость).

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect12-2.png"),
    )
  ],
  [
    Вывод уравнения Софи Жермен
    $
      sum z: (Q_x + pdv(Q_x, x) dd(x)) dd(y) - Q_x dd(y) + \ + (Q_y + pdv(Q_y, y) dd(y)) dd(x) - Q_y dd(x) + P dd(x, y) = 0, \
      pdv(Q_x, x) + pdv(Q_y, y) + p = 0, \
    $

    Сумма моментов относительно оси II
  ],
)

$
  (M_x + pdv(M_x, x) dd(x)) dd(y) - M_x dd(y) + (M_(x y) + pdv(M_(x y), y) dd(y)) dd(x) - M_(x y) dd(x) - (Q_x + pdv(Q_x, x) dd(x)) dd(y) dd(x)/2 - Q_x dd(y) dd(x)/2 = 0, \
  Q_x = pdv(M_x, x) + pdv(M_(x y), y) = -D pdv(, x) (pdv(w, x, 2) + mu pdv(w, x, y)) - D (1 - mu) (pdv(w, x, y)) = -D pdv(, x) (pdv(w, x, 2) + pdv(w, y, 2)) = -D pdv(, x) laplace w, \
  Q_y = pdv(M_y, y) + pdv(M_(x y), x) = -D pdv(, y) laplace w,
$
где $laplace = nabla^2 = pdv(, x, 2) + pdv(, y, 2)$

Получим искомое уравнение
$
  -D pdv(, x, 2) nabla^2 w - D pdv(, y, 2) nabla^2 w + p = 0 => #rect[$ D nabla^2 nabla^2 w = p $] \
  D (pdv(w, x, 4) + 2pdv(w, x, y, [2, 2]) + pdv(w, y, 4)) = p(x, y)
$

Могут использоваться следующие граничные условия
+ #grid(
    columns: (4.5fr, 1fr),
    column-gutter: 1em,
    [
      Жесткая заделка

      $x = 0$, $x = a$: $w = 0$, $pdv(w, x) = 0$
    ],
    [
      #figure(
        image("source-figures/lect12-3.png"),
      )
    ],
  )
+ #grid(
    columns: (4.5fr, 1fr),
    column-gutter: 1em,
    [
      Шарнирная опора

      $x = 0$, $x = a$: $w = 0$, $pdv(w, x, 2) = 0$

      $y = 0$, $y = a$: $w = 0$, $pdv(w, y, 2) = 0$
    ],
    [
      #figure(
        image("source-figures/lect12-4.png"),
      )
    ],
  )
+ #grid(
    columns: (4.5fr, 1fr),
    column-gutter: 1em,
    [
      Свободный край (на рисунке $x = a$)

      $M_x, M_(x y), Q_x = 0$

      #grid(
        columns: (1fr, 1.5fr),
        column-gutter: 1em,
        [
          #figure(
            image("source-figures/lect12-6.png"),
          )
        ],
        [
          Обобщенная перерезывающая сила Кирхгофа
          $
            Q^* = Q_x + pdv(M_(x y), y)
          $

          Тогда условия можно записать как $M_x = 0$, $Q^* = 0$
        ],
      )
    ],
    [
      #figure(
        image("source-figures/lect12-5.png"),
      )
    ],
  )

Запишем
$
  pdv(w, x, 2) + mu pdv(w, y, 2) = -M_x/D,
$
отсюда
$
  sigma_(x x) = (12M_x)/h^3 z
$

Аналогично
$
  sigma_(y y) = (12M_y)/h^3 z, space sigma_(x y) = (12M_(x y))/h^3 z
$

Имеем
$
  sigma_(x x)_max = +-(6M_x)/h^2, space sigma_(y y)_max = +-(6M_y)/h^2, space sigma_(x y)_max = +-(6M_(x y))/h^2
$

Найдем остальные уравнения из уравнений равновесия
$
  pdv(sigma_(x x), x) + pdv(sigma_(x y), y) + pdv(sigma_(x z), z) = 0; quad pdv(sigma_(x y), x) + pdv(sigma_(y y), y) + pdv(sigma_(y z), z) = 0; quad pdv(sigma_(x z), x) + pdv(sigma_(y z), y) + pdv(sigma_(z z), z) = 0
$

Подставим известные значения
$
  pdv(sigma_(x z), z) -(12z)/h^3 (pdv(M_x, x) + pdv(M_(x y), y)) => sigma_(z x) = -(6z^2)/h^3 Q_x + f(x, y) \
  sigma_(z x) (h/2) = -6/h^3 dot (h/2)^2 + f(x, y) = 0 => f(x, y) = (3Q_x)/(2h) \
  sigma_(z x) = (3Q_x)/(2h) (1 - (4z^2)/h^2), space sigma_(y z) = (3Q_y)/(2h) (1 - (4z^2)/h^2)
$
$f(x, y)$ получили из граничных условий -- на гранях напряжений нет.

$
  sigma_(z x)_max = (3Q_x)/(2h), space sigma_(z y)_max = (3Q_y)/(2h)
$

Найдем $sigma_(z z)$
$
  pdv(sigma_(z z), z) = (3p)/(2h) (1 - (4z^2)/h^2) => sigma_(z z) = p/2 (1 + (3z)/h - (4z^3)/h^3)
$

#grid(
  columns: (1fr, 1.5fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect12-7.png"),
    )
  ],
  [
    Граничные условия

    $x = 0$, $x = a$: $w = 0$, $pdv(w, x, 2) = 0$; $y = 0$, $y = b$: $w = 0$, $pdv(w, y, 2) = 0$

    Найдем решение в виде
    $
      w = sum_(m=1)^oo sum_(n=1)^oo A_(m n) sin (m pi x)/a sin (n pi y)/b
    $

    Подставим в уравнение Софи Жермен
    $
      D (pdv(w, x, 4) + 2pdv(w, x, y, [2, 2]) + pdv(w, y, 4)) = p(x, y) \
    $
  ],
)

$
  D sum_(m=1)^oo sum_(n=1)^oo A_(m n) [((m pi)/a)^4 + 2((m pi)/a)^2 ((n pi)/b)^2 + ((n pi)/b)^4] sin (m pi x)/a sin (m pi y)/b = p(x, y)
$

Введем $gamma = a/b$
$
  (pi^4 D)/a^4 sum_(m=1)^oo sum_(n=1)^oo A_(m n) (m^2 + gamma^2 n^2)^2 sin (m pi x)/a sin (m pi y)/b = p(x, y)
$

Представим функцию $f(x)$ на участке $[0, a]$ в виде ряда Фурье
$
  f(x) = sum_(m=1)^oo a_m sin (m pi x)/n, \
  a_m = 2/a integral_0^a f(x) sin (m pi x)/a dd(x)
$

Тогда функция $p(x, y)$
$
  p(x, y) = sum_(m=1)^oo sum_(n=1)^oo B_(m n) sin (m pi x)/a sin (m pi y)/b, \
  B_(m n) = 4/(a b) integral_0^a integral_0^b p(x, y) sin (m pi x)/a sin (m pi y)/b dd(x, y)
$

Отсюда получим
$
  A_(m n) = (a^4 B_(m n))/(pi^4 D (m^2 + gamma^2 n^2))
$

Пусть $p(x, y) = const$, тогда
$
  B_(m n) = (4p)/(a b) integral_0^a sin (m pi x)/a dd(x) integral_0^b sin (n pi y)/b dd(y)
$

После интегрирования получим
$
  B_(m n) = (16p)/(pi^2 m n),
$
при этом и $m$ и $n$ нечетны.

$
  A_(m n) = (16p a^4)/(pi^6 D m n (m^2 + gamma^2 n^2)^2)
$

Итого
$
  w(x, y) = (16p a^4)/(pi^6 D) sum_(m=1,3,...)^oo sum_(n=1,3,...)^oo (sin (m pi x)/a sin (m pi y)/b)/(m n (m^2 + gamma^2 n^2)^2)
$

= Безмоментная теория оболочек вращения

#v(1em)

#grid(
  columns: (2fr, 1fr),
  column-gutter: 1em,
  [
    Оболочка -- тело, образованное двумя поверхностями, расстояние между которыми значительно меньше двух других характерных размеров. Срединная поверхность -- поверхность, расположенная посередине между образующими поверхностями. Оболочка вращения -- оболочка, образованная путем вращения кривой относительно оси на $360degree$. Ось называется образующей, I -- меридиан, II -- параллель.

    Выберем точку, близкую к точке M. $R_1 = O_1 M$ -- первый главный радиус кривизны, $R_2 = O_2 M$ -- второй главный радиус кривизны.

    Соотношения между параметрами
    $
      r = R_2 sin theta \
      dd(S_1) = R_1 dd(theta)
    $

    Пусть угол $dd(psi) = M_2 O_2 M$
    $
      dd(S_2) = R_2 dd(psi) \
      dd(r) = dd(S_1) cos theta
    $

    В безмоментной теории предполагается, что напряжения по толщине постоянны.

    #grid(
      columns: (1.5fr, 1fr),
      column-gutter: 1em,
      [
        #figure(
          image("source-figures/lect13-4.png"),
        )
      ],
      [
        Введем погонные нагрузки
        $
          N_1 = sigma_11 S \
          N_2 = sigma_22 delta
        $
      ],
    )
  ],
  [
    #figure(
      (
        image("source-figures/lect13-1.png"),
        image("source-figures/lect13-2.png"),
        image("source-figures/lect13-3.png", width: 50%),
      ).join(),
    )
  ],
)

#grid(
  columns: (1.5fr, 1fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect13-5.png"),
    )
  ],
  [
    Запишем равновесие сил на нормали
    $
      & -N_1 dd(S) dd(theta)/2 - [N_1 dd(S_2) + dif(N_1 dd(S_2)) dd(theta)/2 - \
      & - 2N_2 dd(S_1)] dd(psi)/2 + P_n dd(S_1, S_2) = 0 \
      & -N_1/R_1 dd(S_1, S_2) - N_2/R_2 dd(S_1, S_2) + P_n dd(S_1, S_2) = 0 \
      & -N_1 dd(S_2, theta) - N_2 dd(S_1, psi) + P_t dd(S_1, S_2) = 0
    $
    Уравнение Лапласа
    $
      N_1/R_1 + N_2/R_2 = P_n
    $
  ],
)

#grid(
  columns: (1fr, 1.5fr),
  column-gutter: 1em,
  align: horizon,
  [
    #figure(
      image("source-figures/lect13-6.png"),
    )
  ],
  [
    $
      N_1 sin theta 2pi r = Phi,
    $
    где $Phi$ -- результирующая внешних сил, действующих на отсеченную часть.

    Тогда запишем
    $
      N_1 = Phi/(2pi R_2 sin^2 theta)
    $
  ],
)

#grid(
  columns: (1fr, 3.5fr),
  column-gutter: 1em,
  [
    #figure(
      image("source-figures/lect14-1.png"),
    )
  ],
  [
    $
      Phi = Phi_0 + 2pi integral_0^(S_1) (p'_n cos theta' + p'_t sin theta') r' dd(s'_1)
    $
    $dd(s'_1) = dd(r')/(cos theta')$
    $
      Phi = Phi_0 + 2pi integral_(r_0)^r (p'_n - p'_t tg theta') r' dd(r')
    $
  ],
)

Или положим $dd(s'_1) = R'_1 dd(theta')$, $r' = R'_2 sin theta'$
$
  Phi = Phi_0 + 2pi integral_(theta_0)^theta (p'_n cos theta' - p'_t sin theta') R'_1 R'_2 sin theta' dd(theta')
$

#grid(
  columns: (4fr, 1fr),
  column-gutter: 1em,
  [
    Пусть к оболочке приложено только внутреннее равномерное давление и оболочка замкнута в вершине.

    $p_t = 0$, $p_n = 0$, $Phi_0 = 0$, $r_0 = 0$:
    $
      Phi = 2pi integral_0^r p r' dd(r') = 2pi p evaluated(r'^2/2)_0^r = pi r^2 p \
      N_1 = (pi r^2 p)/(2pi R_2 sin^2 theta) = (r^2 p)/(2R_2 sin^2 theta), space r = R_2 sin theta
    $
    $
      N_1 = (p R_2^2 sin^2 theta)/(2R_2 sin^2 theta) = (p R_2)/2
    $
  ],
  [
    #figure(
      image("source-figures/lect14-2.png"),
    )
  ],
)

Подставим в уравнение Лапласа
$
  N_2 = R_2 (p - N_1/R_1) = p R_2 - R_2/R_1 N_1 = p R_2 - R_2/R_1 dot (p R_2)/2 = (p R_2)/2 (2 - R_2/R_1)
$

Первый пример -- сферическая оболочка. $R_1 = R_2 = R$. $N_1 = N_2 = (p R)/2 => sigma_11 = sigma_22 = (p R)/(2delta)$.

Второй пример -- цилиндрическая оболочка (сверху замкнуто, снизу днище). $R_1 = oo$, $R_2 = R$.
$
  N_2 = (p R)/2 => N_1 = (p R)/2 (2 - R/oo) = p R => sigma_11 = (p R)/(2delta), space sigma_22 = (P R)/delta
$

#grid(
  columns: (4fr, 1fr),
  column-gutter: 1em,
  [
    Коническая оболочка. $R_1 = oo$, $R_2 = r/(cos alpha)$
    $
      N_1 = (p r)/(2cos alpha), space N_2 = (p r)/(cos alpha)
    $
  ],
  [
    #figure(
      image("source-figures/lect14-3.png"),
    )
  ],
)

== Пределы применимости безмоментной теории

#v(1em)

Разделим оболочку, образованную из цилиндра с днищем и полусферы сверху.

В полусфере
$
  sigma_11 = sigma_22 = (p R)/(2delta) \
  epsilon_22 = 1/E (sigma_22 - mu sigma_11 - mu sigma_33) = 1/E ((p R)/(2delta) - mu (p R)/(2delta)) = (p R)/(2E delta) (1 - mu)
$
$epsilon_22$ -- изменение длины окружности, отнесенная к ее первоначальной длине. Пусть дана окружность, и её радиус увеличился на величину $Delta_1$
$
  epsilon_22 = (2pi (R + Delta_1) - 2pi R)/(2pi R) = Delta_1/R => Delta_1 = R epsilon_22 = (p R^2)/(2 E delta) (1 - mu)
$

Для цилиндра
$
  sigma_11 = (p R)/(2delta), space sigma_22 = (p R)/delta \
  epsilon_22 = 1/E (sigma_22 - mu sigma_11) = (p R)/(2E delta) (2 - mu)
$
Аналогично полусфере
$
  Delta_2 = (p R^2)/(2E delta) (2 - mu)
$

Зона стыка тогда становится несовместной в виду различных изменений толщин на отдельных участках. Безмоментное состояние нарушается
+ При резких изменениях геометрии (скачкообразно меняется радиус кривизны или толщины)
+ При резком изменении нагрузки
+ В местах закрепления

= Устойчивость пластин

#v(1em)

Допустим у нас есть плоские напряжения $sigma_(x x)^0 (x, y)$, $sigma_(y y)^0 (x, y)$, $sigma_(x y)^0 (x, y)$, тогда
$
  N_x (x, y) = h sigma_(x x)^0; space N_y (x, y) = h sigma_(y y)^0; space N_(x y) (x, y) = h sigma_(x y)^0
$

Уравнение равновесия
$
  pdv(N_x, x) + pdv(N_(x y), y) = 0; space pdv(N_(x y), y) + pdv(N_y, y) = 0
$

Предположим, что равновесие пластины возможно только при наличии прогиба $w(x, y)$
$
  M_x = -D (pdv(w, x, 2) + mu pdv(w, y, 2)), space M_y = -D (pdv(w, y, 2) + mu pdv(w, x, 2)) \
  M_(x y) = -D (1 - mu) pdv(w, x, y) \
$

Вырежем кусок пластины, условие равновесия элемента на ось $z$
$
  z_Q + z_N_x + z_N_y + z_N_(x y) = 0
$

Предполагаем, что перерезывающие силы проецируются на $z$ в натуральную величину
$
  z_Q = (Q_x + pdv(Q_x, x) dd(x)) dd(y) - Q_x dd(y) + (Q_y + pdv(Q_y, y) dd(y)) dd(x) - Q_y dd(x) = (pdv(Q_x, x) + pdv(Q_y, y)) dd(x, y) \
  z_N_x = (N_x + pdv(N_x, x) dd(x)) dd(y) (pdv(w, x) + pdv(w, x, 2) dd(x) - N_x dd(y) pdv(w, x))
$

Убираем бесконечно малые третьего порядка
$
      z_N_x & = (N_x pdv(w, x, 2) + pdv(N_x, x) pdv(w, x)) dd(x, y) \
      z_N_y & = (N_y pdv(w, y, 2) + pdv(N_y, y) pdv(w, y)) dd(x, y) \
  z_N_(x y) & = (N_(x y) + pdv(N_(x y), x) dd(x)) dd(y) (pdv(w, y) + pdv(w, x, y) dd(x)) - N_(x y) dd(y) pdv(w, y) + \
            & + (N_(x y) + pdv(N_(x y), y) dd(y)) dd(x) (pdv(w, x) + pdv(w, x, y) dd(x)) - N_(x y) dd(x) pdv(w, x) \
  z_N_(x y) & = (2N_(x y) pdv(w, x, y) + pdv(N_(x y), x) pdv(w, y) + pdv(N_(x y), y) pdv(w, x)) dd(x, y)
$

Итого уравнение равновесия
$
  pdv(Q_x, x) + pdv(Q_y, y) + N_x pdv(w, x, 2) + N_y pdv(w, y, 2) + 2N_(x y) pdv(w, x, y) + cancel((pdv(N_x, x) + pdv(N_(x y), y)) pdv(w, x)) + cancel((pdv(N_(x y), x) + pdv(N_y, y)) pdv(w, y)) = 0 \
  pdv(Q_x, x) + pdv(Q_y, y) + N_x pdv(w, x, 2) + N_y pdv(w, y, 2) + 2N_(x y) pdv(w, x, y) = 0 \
  D nabla^2 nabla^2 w = N_x pdv(w, x, 2) + N_y pdv(w, y, 2) + 2N_(x y) pdv(w, x, y)
$

#grid(
  columns: (2fr, 1fr),
  column-gutter: 1em,
  [
    Рассмотрим пример: $N_x = -N$, $N_y = 0$, $N_(x y) = 0$

    $
      D (pdv(w, x, 4) + 2pdv(w, x, y, [2, 2]) + pdv(w, y, 4)) + N pdv(w, x, 2) = 0
    $

    ГУ: $w = 0$, $pdv(w, x, 2) = 0$ при $x = 0$ и $x = a$; $w = 0$, $pdv(w, y, 2) = 0$ при $y = 0$ и $y = b$
  ],
  [
    #figure(
      image("source-figures/lect14-4.png"),
    )
  ],
)

Найдем $w(x, y)$ в виде
$
  w(x, y) = A sin (m pi x)/a sin (n pi y)/b,
$
где $m$, $n$ -- целые положительные, $A$ -- постоянная. $m$ -- число полуволн в продольном направлении, $n$ -- число полуволн в поперечном направлении.

Подставим
$
  A [D ((m^4 pi^4)/a^4 + 2 (m^2 pi^2)/a^2 (n^2 pi^2)/b^2 + (n^4 pi^4)/b^4) - N (m^2 pi^2)/a^2] sin (m pi x)/a sin (n pi x)/b = 0, \
  N = D a^2/(m^2 pi^2) ((m^4 pi^4)/a^4 + 2 (m^2 pi^2)/a^2 (n^2 pi^2)/b^2 + (n^4 pi^4)/b^4) = D a^2/(m^2 pi^2) dot (m^2 pi^2)/(a^2) dot pi^2/b^2 ((m^2 b^2)/a^2 + 2n^2 + n^4/m^2 a^2/b^2),
$
снова обозначим $gamma = a/b$
$
  N = (pi^2 D)/b^2 (m/gamma + n^2 (gamma)/m)^2
$

Наименьшее значение при $n = 1$
$
  N_"кр" = k (pi^2 D)/b^2, \
  k = (m/gamma + gamma/m)^2
$

Представим, что $m$ непрерывна
$
  k = m^2/gamma^2 + 2 + gamma^2/m^2 \
  dv(k, m) = (2m)/gamma^2 - (2gamma^2)/m^3 = 0 => m = gamma => k_min = 4,
$
или же
$
  k = (1/gamma + gamma)^2
$

Критическое напряжение
$
  sigma_"кр" = N_"кр"/h = 1/h k pi^2/b^2 (E h^3)/(12(1 - mu^2)) = pi^2/(12(1 - mu^2)) (k E)/(b/h)^2
$

Если принять $mu = 0.3$
$
  pi^2/(12(1 - mu^2)) approx 0.9 => sigma_"кр" = (0.9k E)/(b/h)^2
$
