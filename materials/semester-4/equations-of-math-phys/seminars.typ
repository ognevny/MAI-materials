#import "meta.typ": conf
#import "@preview/physica:0.9.8": dv, evaluated, pdv

#show: conf.with(
  title: "Семинары по Уравнениям математической физики",
  description: "Семинары Кондратьевой Л.А. по Уравнениям математической физики",
  date: datetime(year: 2026, month: 2, day: 10),
  head: [Семинары по Уравнениям математической физики],
)

#outline()
#pagebreak(weak: true)

= Семинар 1

#v(1em)

+ $z'_x = 1 => z = integral 1 dif x = x + phi(y)$

  Ответ: $x + phi(y)$, где $phi(y)$ -- произвольная функция

+ $z''_(x y) = 1 => z'_y = integral 1 dif x = x + phi(y), space (phi(y) dash "произвольная функция")$

  $z = integral (x + phi(y)) dif y = y x + integral phi(y) dif y = y x + Phi(y) + psi(x)$

  Проверка

  $z'_y = x + phi(y), space (z'_y)'_x = 1 + 0 => 1 equiv 1$

  Ответ: $z = x y + Phi(y) + psi(x)$, где $Phi(y)$ -- первообразная $phi(y)$, $psi(x)$ -- произвольная функция

== УЧП первого порядка

#v(1em)

+ $z_x + z_y = 1, space P = 1, Q = 1, R = 1$

  $display(
    cases(
      (dif x)/1 = (dif y)/1,
      (dif y)/1 = (dif z)/1,
    ) => cases(
      x = y + C_1,
      y = z + C_2,
    ) => cases(
      C_1 = x - y,
      C_2 = y - z,
    ) => Phi(x - y, y - z) = 0 => y - z = phi(x - y) => \ => z = y - phi(x - y)
  )$

  Проверка

  $z'_x = (y_0 - phi(x - y_0))'_x = 0 - phi'_u dot 1 \
  z'_y = (y - phi(x_0 - y))'_y = 1 - phi'_u dot (-1) = 1 + phi'_u \
  -phi'_u + 1 + phi'_u equiv 1$

+ $x y z_x - x^2 z_y = y z, space P = x y, Q = -x^2, R = y z$

  $display(
    cases(
      (dif x)/(x y) = (dif y)/(-x^2),
      (dif x)/(x y) = (dif z)/(y z),
    ) => cases(
      (dif x)/y = (dif y)/(-x),
      (dif x)/x = (dif z)/z,
    ) => cases(
      integral -x dif x = integral y dif y,
      ln abs(x) = ln abs(z) - ln abs(C_2),
    ) => cases(
      -x^2/2 = y^2/2 - C_1/2,
      ln abs(z/x) = ln abs(C_2),
    ) => cases(
      x^2 + y^2 = C_1,
      z/x = tilde(C)_2,
    ) => \ => Phi(x^2 + y^2, z/x) = 0 => z/x = phi(x^2 + y^2) => z = x phi(x^2 + y^2)
  )$

+ $x z_x - y z_y = 0, space z(1, y) = y$

  $display(
    cases(
      (dif x)/x = (dif y)/(-y),
      (dif y)/(-y) = (dif z)/0,
    ) => cases(
      ln abs(x) = -ln abs(y) + ln abs(C_1),
      dif z = 0,
    ) => cases(
      ln abs(x y) = ln abs(C_1),
      z - C_2 = 0,
    ) => cases(
      x y = tilde(C)_1,
      z = C_2,
    ) => Phi(x y, z) = 0 => \ => z = phi(x y)
    \
    evaluated(z)_(x=1) = y <=> cases(delim: bar.v.double, x = 1, z = y) => z = evaluated(phi(x y))_(x=1) = phi(y) = y \
    cases(delim: bar.v.double, phi(t) = t, phi(x y) = x y)
  )$

+ (При решении задачи использовать свойство равной дроби, смотрите лекцию)

  $y z_x + x z_y = x + y, space x = 0: z = y + y^2$

  $display(
    (dif x)/y = (dif y)/x = (dif z)/(x + y) => cases(
      (dif x)/y = (dif y)/x,
      (1 dot dif x + 1 dot dif y)/(1 dot y + 1 dot x) = (dif z)/(x + y),
    ) => cases(
      x dif x = y dif y,
      (dif x + dif y)/cancel(x + y) = (dif z)/cancel(x + y),
    ) => cases(
      x^2/2 = y^2/2 + C_1/2,
      dif(x + y) = dif z,
    ) => \ => cases(
      x^2 - y^2 = C_1,
      x + y = z - C_2,
    ) => cases(
      C_1 = x^2 - y^2,
      C_2 = z - x - y,
    ) => z - x - y = phi(x^2 - y^2) => z = x + y + phi(x^2 - y^2)
  )$

  $display(
    evaluated(z)_(x=0) = evaluated((x + y + phi(x^2 - y^2)))_(x=0) = phi(-y^2) + cancel(y) = cancel(y) + y^2 \
    phi(-y^2) = y^2 \
    phi(t) = -t \
    phi(x^2 - y^2) = -(x^2 - y^2) = y^2 - x^2 \
    z = y^2 - x^2 + x + y
  ) \
  "Альтернативный способ получения частного решения" \
  display(
    cases(
      x^2 - y^2 = C_1,
      z - x - y = C_2,
    ) => cases(
      0 - y^2 = C_1,
      (y + y^2) - 0 - y = C_2,
    ) => cases(
      -y^2 = C_1,
      y^2 = C_2,
    ) => C_1 + C_2 = 0 \
    (x^2 - y^2) + (z - x - y) = 0 => z = x + y + y^2 - x^2
  )$

+ $(x - 4y) z_x - y z_y = 0$

  $display(
    (dif x)/(x - 4y) = (dif y)/(-y) = (dif z)/0 => dif z = 0 => z = C_1 \
    k_1 = 1\, space k_2 = -2 \
    (1 dot dif x - 2 dot dif y)/(1 dot (x - 4y) - 2 dot (-y)) = (dif y)/(-y) => dif(x - 2y)/(x - 2y) = (dif y)/(-y) => ln abs(x - 2y) = -ln abs(y) + C_2 => \ => tilde(C)_2 = x y - 2y^2
  )$

+ (Используется метод подстановки)

  $x z_x + y z_y = sqrt(x^2 + y^2)$

  $display(
    (dif x)/x = (dif y)/y = (dif z)/sqrt(x^2 + y^2) \
    ln abs(x) = ln abs(y) - ln abs(C_1) => ln abs(y/x) = ln abs(C_1) => y/x = C_1 => y = C_1 x \
    (dif x)/x = (dif z)/sqrt(x^2 + (C_1 x)^2) => sqrt(x^2 + x^2 C_1^2)/x dif x = dif z => (cancel(x) sqrt(1 + C_1^2))/cancel(x) dif x = dif z => \ => integral sqrt(1 + C_1^2) dif x = integral dif z => x sqrt(1 + C_1^2) = z - C_2 => x sqrt(1 + y^2/x^2) = z - C_2 => \ => sqrt(x^2 + y^2) = z - C_2 => C_2 = z - sqrt(x^2 + y^2) => Phi(y/x, z - sqrt(x^2 + y^2)) = 0 => \ => z - sqrt(x^2 + y^2) = phi(y/x) => z = phi(y/x) - sqrt(x^2 + y^2)
  )$

+ $x z_x + (y - sqrt(R^2 - z^2)) z_y = 0$

  $display(
    (dif x)/x = (dif y)/(y - sqrt(R^2 - z^2)) = (dif z)/0 \
    dif z = 0 => z = C_1
  )$

  $display(
    (dif x)/x = (dif y)/(y - sqrt(R^2 - C_1^2)) => (dif x)/x = dif(y - sqrt(R^2 - C_1^2))/(y - sqrt(R^2 - C_1^2)) => ln abs(x) = ln abs(y - sqrt(R^2 - C_1^2)) - ln abs(C_2) => \ => ln abs((y - sqrt(R^2 - C_1^2))/x) = ln abs(C_2) => tilde(C)_2 = (y - sqrt(R^2 - C_1^2))/x => tilde(C)_2 = (y - sqrt(R^2 - z^2))/x \
    Phi(z, (y - sqrt(R^2 - z^2))/x) = 0 dash "оставляем ответ в неявном виде"
  )$

= Семинар 2

#v(1em)

$ (x^2 + y^2) pdv(z, x) + 2x y pdv(z, y) = 0 $

$display(
  (dif x)/(x^2 + y^2) = (dif y)/(2x y) = (dif z)/0 \
  dif z = 0 => C_1 = z \
  "Воспользуемся свойством равных дробей" \
  (1 dot dif x + 1 dot dif y)/(1 dot (x^2 + y^2) + 1 dot 2x y) = (1 dot dif x - 1 dot dif y)/(1 dot (x^2 + y^2) - 1 dot 2x y) \
  dif(x + y)/(x + y)^2 = dif(x - y)/(x - y)^2 \
  -1/(x + y) = -1/(x - y) + C_2 \
  C_2 = 1/(x - y) - 1/(x + y) = (x + y - x + y)/(x^2 - y^2) = (2y)/(x^2 - y^2) \
  Phi(z, (2y)/(x^2 - y^2)) = 0 => z = phi((2y)/(x^2 - y^2))
)$

Мы два раза использовали свойство равных дробей, поскольку каждая получающаяся дробь равна $lambda$

$ e^(-y) u_x + e^(-y) u_y + z u_z = 0, $ $u(x, y, z)$

$display(
  (dif x)/(e^(-y)) = (dif y)/(e^(-y)) = (dif z)/(z) = (dif u)/0 \
  dif u = 0 => C_1 = u \
  cases(
    (dif x)/(e^(-x)) = (dif y)/(e^(-y)),
    (dif y)/(e^(-y)) = (dif z)/z,
  ) \
  dif e^x = dif e^y => e^x = e^y - C_2 => C_2 = e^y - e^x \
  e^y dif y = (dif z)/z \
  dif e^y = (dif z)/z \
  e^y = ln abs(z) - C_3 => C_3 = ln abs(z) - e^y \
  Phi(u, e^y - e^x, ln abs(z) - e^y) = 0 => u = phi(e^y - e^x, ln abs(z) - e^y)
)$

== УЧП 2-ого порядка

#v(1em)

$
  a_11 u_(x x) + 2a_12 u_(x y) + a_22 u_(y y) + b_1 u_x + b_2 u_y + c u = f(x, y)
$

Характеристическое уравнение

$
  & a_11 (dif y)^2 - 2a_12 dif x dif y + a_22 (dif x)^2 = 0 \
  & t = (dif y)/(dif x) \
  & a_11 t^2 - 2a_12 t + a_22 = 0 \
  & t_(1,2) = (a_12 +- sqrt(a_12^2 - a_11 a_22))/a_11
$

+ $Delta > 0 => cases(xi = phi(x, y), eta = psi(x, y)) => u_(xi eta) = b_1 u_xi + b_2 u_eta + c u + f(xi, eta)$

+ $Delta = 0 => cases(xi = phi(x, y), eta = psi(x, y)) => u_(eta eta) = b_1 u_xi + b_2 u_eta + c u + f(xi, eta)$

+ $Delta < 0 => cases(xi = phi(x, y), eta = psi(x, y)) => u_(xi xi) + u_(eta eta) = b_1 u_xi + b_2 u_eta + c u + f(xi, eta)$

$
  u_(x x) - 4u_(x y) - 21u_(y y) + 2u_x - 3u_y + 5u = x^2
$

$display(
  Delta = (-2)^2 - 1 dot (-21) = 25 > 0 dash "гиперболический" \
  (dif y)^2 + 4 dif x dif y - 21 (dif x)^2 = 0 \
  t = (dif y)/(dif x) \
  t^2 + 4t - 21 = 0 \
  t_(1,2) = (-2 +- 5)/1 = -2 +- 5 \
  cases(
    delim: "[",
    -7 = (dif y)/(dif x),
    3 = (dif y)/(dif x),
  ) => cases(
    delim: "[",
    y = -7x + C_1 => C_1 = y + 7x,
    y = 3x + C_2 => C_2 = y - 3x,
  ) \
  cases(
    xi = y + 7x,
    eta = y - 3x,
  ) \
  xi_x = 7\, space xi_y = 1 \
  eta_x = -3\, space eta_y = 1 \
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: center + horizon,
    [
      $u(v(x, y), s(x, y)) \
      pdv(u, x) = u_v v_x + u_s s_x \
      pdv(u, y) = u_v v_y + u_s s_y$
    ],
    [
      $u(xi(x, y), eta(x, y)) \
      pdv(u, x) = u_xi xi_x + u_eta eta_x \
      pdv(u, y) = u_xi xi_y + u_eta eta_y$
    ],
  ) \
  7u_xi - 3u_eta = u_x \
  u_xi + u_eta = u_y \
  u_(x x) = (u_x)'_x = (7u_xi - 3u_eta)'_x = 7((u_xi)_xi xi_x + (u_xi)_eta eta_x) - 3((u_eta)_xi
    xi_x + (u_eta)_eta eta_x) = 49u_(xi xi) - 21u_(xi eta) - 21u_(eta xi) + 9u_(eta eta) \
  u_(x x) = 49u_(xi xi) - 42u_(xi eta) + 9u_(eta eta)
)$

$display(
  u_(x y) = (u_xi + u_eta)'_x = ((u_xi)_xi xi_x + (u_xi)_eta eta_x) + ((u_eta)_xi xi_x + (u_eta)_eta eta_x) = 7u_(xi xi) - 3u_(xi eta) + 7u_(eta xi) - 3u_(eta eta) \
  u_(x y) = 7u_(xi xi) + 4u_(xi eta) - 3u_(eta eta) \
  u_(y y) = (u_y)'_y = (u_xi + u_eta)'_y = (u_(xi xi) (xi_y + u_(xi eta) eta_y)) + (u_(eta xi) (...)) \
  u_(y y) = u_(xi xi) + 2u_(xi eta) + u_(eta eta)
)$

$display(
  49u_(xi xi) - 42u_(xi eta) + 9u_(eta eta) - 4(7u_(xi xi) + 4u_(xi eta) - 3u_(eta eta)) - 21(u_(xi xi) + 2u_(xi eta) + u_(eta eta)) + 2(7u_xi - 3u_eta) - \ - 3(u_xi + u_eta) + 5u = x^2 \
  -100u_(xi eta) + 11u_xi - 9 u_eta + 5u = 1/100 (xi - eta)^2
)$

= Семинар 3

#v(1em)

$ u_(x x) - 2u_(x y) + u_(y y) - 3u_x + 2u_y + 5u = 0 $

$display(
  Delta = (-1)^2 - 1 dot 1 = 0 => "эллиптический тип" \
  1 (dif y)^2 + 2 dif x dif y + 1 (dif x)^2 = 0 quad t = dv(y, x) \
  t^2 + 2t + 1 = 0 \
  (t + 1)^2 = 0
)$

$display(
  t = -1 => dv(y, x) = -1 => integral dif y = integral -dif x => y = -x + C => C = x + y \
  cases(
    xi = x + y,
    eta = x,
  ) \
  xi_x = 1 quad xi_y = 1 \
  eta_x = 1 quad eta_y = 0 \
  u_x = u_xi xi_x + u_eta eta_x = u_xi + u_eta \
  u_y = u_xi xi_y + u_eta eta_y = u_xi \
  u_(x x) = (u_x)'_x = (u_xi + u_eta)'_x = (u_xi)_xi xi_x + (u_xi)_eta eta_x + (u_eta)_xi xi_x + (u_eta)_eta eta_x = u_(xi xi) + 2u_(xi eta) + u_(eta eta) \
  u_(x y) = ... \
  ...
)$

== Приведение к каноническому виду. Уравнения с переменными коэффициентами

#v(1em)

$ x u_(x x) - y u_(y y) = 0 $

$display(
  Delta = 0^2 - x dot (-y) = x y \
  cases(
    x y < 0 "для точек, лежащих на II и III четвертях",
    x y = 0 "для точек, лежащих на осях",
    x y > 0 "для точек, лежащих на I и IV четвертях",
  )
)$

$ 1/x^2 u_(x x) + 1/y^2 u_(y y) = 0 $

$display(
  Delta = 0 - 1/(x^2 dot y^2) = -1/(x y)^2
  cases(
    -1/(x y)^2 > 0 "не выполняется, поскольку" (x y)^2 > 0,
    -1/(x y)^2 = 0 "не выполняется",
    -1/(x y)^2 < 0 "эллиптический тип",
  )
)$

$ x^2 u_(x x) + 2x y u_(x y) + y^2 u_(y y) = 0 $

$display(
  Delta = (x y)^2 - x^2 dot y^2 = 0 "параболический тип" \
  x^2 (dif y)^2 - 2x y dif x dif y + y^2 (dif x)^2 = 0 => (x dif y - y dif x)^2 = 0 \
  x dif y = y dif x => integral (dif y)/y = integral (dif x)/x \
  ln abs(y) = ln abs(x) + ln abs(C) => C = y/x \
  cases(
    xi = y/x,
    eta = y,
  ) \
  xi_x = -y/x^2 quad xi_y = 1/x \
  eta_x = 0 quad eta_y = 1 \
  u_x = u_xi xi_x + u_eta eta_x = u_xi (-y/x^2) \
  u_y = u_xi xi_y + u_eta eta_y = 1/x u_xi + u_eta \
  u_(x x) = (u_x)'_x = (u_xi (-y/x^2))'_x = (u_xi)'_x (-y/x^2) + (-y/x^2)'_x u_xi = (2y)/x^3 u_xi - y/x^2 ((u_xi)_xi xi_x + (u_xi)_eta eta_x) = \ = (2y)/x^3 u_xi - y/x^2 (u_(xi xi) dot (-y/x^2))
)$

$display(
  u_(x y) = (u_xi (-y/x^2))'_y = (-y/x^2)'_y u_xi - y/x^2 (u_xi)'_y = -1/x^2 u_xi - y/x^2 ((u_xi)'_xi xi_y + (u_xi)'_eta eta_y) = -1/x^2 u_xi - y/x^3 u_(xi xi) - y/x^2 u_(xi eta) \
  u_(y y) = (1/x u_xi + u_eta)'_y = (1/x)'_y u_xi + 1/x (u_xi)'_y + (u_eta)'_y = 1/x ((u_xi)_xi xi_y + (u_xi)_eta eta_y) + (u_eta)_eta eta_y + (u_eta)_xi xi_y = \ = 1/x^2 u_(xi xi) + 1/x u_(xi eta) + u_(eta eta) + 1/x u_(xi eta) = 1/x^2 u_(xi xi) + 2/x u_(xi eta) + u_(eta eta) \
  x^2 ((2y)/x^3 u_xi + y^2/x^4 u_(xi xi)) + 2x y (-1/x^2 u_xi - y/x^3 u_(xi xi) - y/x^2 u_(xi eta)) + y^2 (1/x^2 u_(xi xi) + 2/x u_(xi eta) + u_(eta eta)) = 0 \
  0 dot u_(xi xi) + 0 dot u_(xi eta) + y^2 u_(eta eta) + 0 dot u_xi = 0 \
  eta^2 u_(eta eta) = 0 \
  eta = y = 0 => x^2 u_(x x) = 0 => u_(x x) = 0 \
  x = 0 => y^2 u_(y y) = 0 => u_(y y) = 0 \
  x != 0 space y != 0 => u_(eta eta) = 0 \
)$

$display(
  dv(u_eta, eta) = 0 => integral u_(eta eta) dif eta = integral 0 dif eta => u_eta = phi(xi) \
  integral u_eta dif eta = integral phi(xi) dif eta => u = eta phi(xi) + psi(xi) => u = y phi(y/x) + psi(y/x)
)$

$ 2u_(x x) - 2y u_(y y) - u_y = 0 $

$display(
  Delta = -2 dot (-2y) = 4y \
  cases(
    4y > 0 "при" y > 0,
    4y = 0 "при" y = 0,
    4y < 0 "при" y < 0,
  ) \
  2(dif y)^2 - 2y (dif x)^2 = 0 => (dv(y, x))^2 = y => dv(y, x) = +- sqrt(y) \
  cases(
    (dif y)/sqrt(y) = dif x,
    (dif y)/sqrt(y) = -dif x,
  ) => cases(
    2sqrt(y) = x + C_1,
    2sqrt(y) = -x + C_2,
  ) => cases(
    C_1 = 2sqrt(y) - x,
    C_2 = 2sqrt(y) + x,
  ) \
  cases(
    xi = 2sqrt(y) - x,
    eta = 2sqrt(y) + x,
  )
)$

Для эллиптического типа

$display(
  (dv(y, x))^2 = y => (dv(y, x))^2 = -(-y) = i^2 (-y) => dv(y, x) = +- i sqrt(-y) \
  integral (dif y)/sqrt(-y) = +- integral i dif x => -2sqrt(-y) = +- i x + C_(1,2) => C_(1,2) = 2sqrt(-y) +- i x \
  cases(
    xi = 2sqrt(-y),
    eta = x,
  ) \
  xi_x = 0 quad xi_y -1/sqrt(-y) \
  eta_x = 1 quad eta_y = 0 \
  u_x = u_xi xi_x + u_eta eta_x = u_eta \
  u_y = u_xi xi_y + u_eta eta_y = -1/sqrt(-y) u_xi
)$

$display(u_(y y) = (-1/sqrt(-y) u_xi)'_y = ...)$

= Семинар 4

#v(1em)

$
  u_(x x) + 4u_(x y) + 5u_(y y) = 0
$

$display(
  Delta = 2^2 - 1 dot 5 = -1 < 0 dash "эллиптический тип" \
  (dif y)^2 - 4dif x dif y + 5 (dif x)^2 = 0 \
  t = dv(y, x) \
  t^2 - 4t + 5 = 0 \
  D/4 = (-2)^2 - 5 = -1 = i^2 \
  t_(1,2) = 2 +- i \
  dif y = (2 +- i) dif x \
  y = (2 +- i) x + C \
  C = y - (2 +- i) x = y - 2x +- i x \
  cases(
    xi = y - 2x,
    eta = x,
  ) \
  xi_x = -2 quad xi_y = 1 \
  eta_x = 1 quad eta_y = 0 \
  u_x = u_xi xi_x + u_eta eta_x = -2u_xi + u_eta \
  u_y = u_xi xi_y + u_eta eta_y = u_xi \
  u_(x x) = (u_x)'_x = -2((u_xi)_xi xi_x + (u_xi)_eta eta_x) + (u_eta)_xi xi_x + (u_eta)_eta eta_x = 4u_(xi xi) - 2u_(xi eta) - 2u_(xi eta) + u_(eta eta) = 4u_(xi xi) - 4u_(xi eta) + u_(eta eta) \
  u_(x y) = (u_y)'_x = (u_xi)'_x = u_(xi xi) xi_x + u_(xi eta) eta_x = -2u_(xi xi) + u_(xi eta) \
  u_(y y) = (u_y)'_y = (u_xi)'_y = u_(xi xi) xi_y + u_(xi eta) eta_y = u_(xi xi) \
  4u_(xi xi) - 4u_(xi eta) + u_(eta eta) + 4(-2u_(xi xi) + u_(xi eta)) + 5u_(xi xi) = 0 \
  u_(xi xi) + u_(eta eta) = 0 \
  "Получаем уравнение Лапласа" laplace u = 0
)$

$display(
  u = phi(C_1) + psi(C_2) = phi(y - 2x + i x) + psi(y - 2x - i x) \
  u = "Re" f(C) = "Re" f(y - 2x + i) \
  u = "Im" f(C) = "Im" f(y - 2x + i)
)$

$f$ -- произвольная аналитическая функция

На контрольной можно взять один из вариантов в качестве ответа

$
  x^2 u_(x x) - y^2 u_(y y) - 2y u_y = 0
$

$display(Delta = 0^2 - x^2 dot (-y^2) = x^2 y^2)$

При $x = y = 0$ уравнение не имеет смысла

Для точек на осях тип - параболический, пусть $x != 0$, $y != 0$, тогда это гиперболический тип

$display(
  x^2 (dif y)^2 - y^2 (dif x)^2 = 0 \
  (dv(y, x)) = y^2/x^2 \
  dv(y, x) = +- y/x \
  cases(
    (dif y)/y = (dif x)/x,
    (dif y)/y = -(dif x)/x,
  ) => cases(
    ln abs(y) = ln abs(x) + ln abs(C_1),
    ln abs(y) = -ln abs(x) + ln abs(C_2),
  ) => cases(
    C_1 = y/x,
    C_2 = x y,
  ) \
  cases(
    xi = y/x,
    eta = x y,
  ) space "Для точек вне осей" \
  xi_x = -y/x^2 quad xi_y = 1/x \
  eta_x = y quad eta_y = x \
  u_x = u_xi xi_x + u_eta eta_x = -y/x^2 u_xi + y u_eta \
  u_y = u_xi xi_y + u_eta eta_y = 1/x u_xi + x u_eta \
  u_(x x) = (-y/x^2 u_xi + y u_eta)'_x = (-y/x^2)'_x u_xi + (-y/x^2) ((u_xi)'_xi xi_x + (u_xi)'_eta eta_x) + 0 dot u_eta + \ + y ((u_eta)'_xi xi_x + (u_eta)'_eta eta_x) = (2y)/x^3 u_xi + y^2/x^4 u_(xi xi) - y^2/x^2 u_(xi eta) - y^2/x^2 u_(xi eta) + y^2 u_(eta eta) = \ = (2y)/x^3 u_xi + y^2/x^4 u_(xi xi) - (2y^2)/x^2 u_(xi eta) + y^2 u_(eta eta) \
  u_(y y) = (u_y)'_y = (1/x u_xi + x u_eta)'_y = 0 dot u_xi + 0 dot u_eta + 1/x ((u_xi)'_xi xi_y + (u_xi)'_eta eta_y) + \ + x ((u_eta)'_xi xi_y + (u_eta)'_eta eta_y) = 1/x^2 u_(xi xi) + u_(xi eta) + u_(xi eta) + x^2 u_(eta eta) = 1/x^2 u_(xi xi) + 2u_(xi eta) + x^2 u_(eta eta) \
  x^2 ((2y)/x^3 u_xi + y^2/x^4 u_(xi xi) - (2y^2)/x^2 u_(xi eta) + y^2 u_(eta eta)) - y^2 (1/x^2 u_(xi xi) + 2u_(xi eta) + x^2 u_(eta eta)) - 2y (1/x u_xi + x u_eta) = 0 \
  (2y)/x u_xi - (2y)/x u_xi + y^2/x^2 u_(xi xi) - y^2/x^2 u_(xi xi) - 2y^2 u_(xi eta) - 2y^2 u_(xi eta) + x^2 y^2 u_(eta eta) - x^2 y^2 u_(eta eta) - 2x y u_eta = 0 \
  -4y^2 u_(xi eta) - 2x y u_eta = 0
)$

$display(
  u_(xi eta) = - x/(2y) u_eta = -u_eta/(2xi) \
  v = u_eta \
  v_xi = v/(-2xi)
)$

При фиксированном $eta = eta_0$

$display(
  dv(v, xi) = v/(-2xi) \
  integral (dif v)/v = integral (dif xi)/(-2xi) \
  ln abs(v) = -1/2 ln abs(xi) + ln abs(phi(eta)) \
  ln abs(v) = ln abs(phi(eta)/sqrt(abs(xi))) => abs(v) = abs(phi(eta)/sqrt(abs(xi)))
)$

$display(
  v = +- phi(eta)/sqrt(abs(xi)) = (tilde(phi)(eta))/sqrt(abs(xi)) \
  u_eta = (tilde(phi)(eta))/sqrt(abs(xi)) <=> dv(u, xi) = (tilde(phi)(eta))/sqrt(abs(xi)) \
  integral dif u = integral (tilde(phi)(eta))/sqrt(abs(xi)) dif xi => u = 1/sqrt(abs(xi)) Phi(eta) + phi_2(xi)
)$

$Phi$ -- первообразная для $tilde(phi) = +- phi$

$phi$, $phi_2$ -- произвольные функции

$
  u = 1/sqrt(abs(y/x)) Phi(x y) + phi_2(y/x)
$

= Семинар 5

== Формула д'Аламбера

#v(1em)

$
  & u_(t t) = 49u_(x x) \
  & evaluated(u)_(t=0) = 0 \
  & evaluated(u_t)_(t=0) = cos x
$

$display(
  phi(x) = 0 \
  psi(x) = cos x \
  u(x, t) = 1/2 dot 0 + 1/(2 dot 7) integral_(x-7t)^(x+7t) cos z dif z = 1/14 evaluated(sin z)_(x-7t)^(x+7t) = 1/14 (sin(x + 7t) - sin(x - 7t)) = \ = 1/7 sin (x + 7t - x + 7t)/2 cos (x + 7t + x - 7t)/2 = 1/7 sin 7t cos x
)$

Узнать положение струны через время $pi$

$
  & u_(t t) = u_(x x) \
  & evaluated(u)_(t=0) = sin x \
  & evaluated(u_t)_(t=0) = cos x
$

$display(
  u(x, t) = 1/2 (sin(x + t) + sin(x - t)) + 1/2 integral_(x-t)^(x+t) cos z dif z = 1/2 sin(x + t) + 1/2 sin(x - t) + \ + 1/2 (sin(x + t) - sin(x - t)) = sin(x + t) \
  t = pi\, space u(x, pi) = sin (x + pi)\, space u(x, pi) = -sin x
)$

$
  & u_(t t) = u_(x x) \
  & evaluated(u)_(t=0) = x \
  & evaluated(u_t)_(t=0) = -x
$

$display(
  u(x, t) = 1/2 (x + t + x - t) + 1/2 integral_(x-t)^(x+t) (-z) dif z = x - 1/2 dot evaluated(z^2/2)_(x-t)^(x+t) = x - 1/4 ((x + t)^2 - (x - t)^2) = \ = x - 1/4 (x + t - x + t)(x + t + x - t) = x - 1/4 2t dot 2x = x - t x
)$

$
  & u_(t t) = u_(x x) + e^t \
  & evaluated(u)_(t=0) = 0 \
  & evaluated(u_t)_(t=0) = 2e^x
$

$display(
  u(x, t) = 1/2 dot 0 + 1/2 integral_(x-t)^(x+t) 2e^z dif z + 1/2 integral_0^t integral_(x-t+tau)^(x+t-tau) e^tau dif z dif tau = e^(x+t) - e^(x-t) + 1/2 integral_0^t dif tau [integral_(x-t+tau)^(x+t-tau) e^tau dif z] = \ = e^(x+t) - e^(x-t) + 1/2 integral_0^t (x + t - tau - x + t - tau) e^tau dif tau = e^(x+t) - e^(x-t) + 1/2 integral_0^t (2t - 2tau) e^tau dif tau = \ = e^(x+t) - e^(x-t) + integral_0^t t e^tau dif tau - integral_0^t tau dif e^tau = e^(x+t) - e^(x-t) + t (e^t - e^0) - (t e^t - 0 dot e^0 - integral_0^t e^tau dif tau) = \ = e^(x+t) - e^(x-t) + t e^t - t - t e^t + e^t - e^0 = e^(x+t) - e^(x-t) + e^t - t - 1
)$

$
  & u_(t t) = 4u_(x x) \
  & evaluated(u)_(t=0) = 0 \
  & evaluated(u_t)_(t=0) = x
$

$display(
  u(x, t) = 1/2 dot 0 + 1/(2 dot 2) integral_(x-2t)^(x+2t) z dif z = 1/4 evaluated(z^2/2)_(x-2t)^(x+2t) = 1/8 ((x + 2t)^2 - (x - 2t)^2) = 1/8 (x + 2t - x + 2t) times \ times (x + 2t + x - 2t) = 1/8 dot 2x dot 4t = x t
)$

= Семинар 7

== Первая краевая задача

#v(1em)

Задача Штурма-Лаувиля: нахождение нетривиального решения при заданных краевых условиях $ X'' + overline(lambda) X = 0 \
overline(lambda) = ((pi n)/l)^2 \
X(x) = sin (pi n x)/l $

$
  u(x, t) = sum_1^oo [A_n cos (pi n a t)/l + B_n sin (pi n a t)/l] sin (pi n x)/l \
  A_n = 2/l integral_0^l phi(x) sin (pi n x)/l dif x \
  B_n = 2/(a pi n) integral_0^l psi(x) sin (pi n x)/l dif x
$

Струна, закрепленная на концах в точке $x = 0$ и $x = 4$ и имеет в начальный момент времени форму параболы $x (4 - x)$. Найти смещение точек струны, определяемое уравнением $u_(t t) = u_(x x)$, если начальные скорости отсутствуют.

$
  u_(t t) = u_(x x) quad cases(
    evaluated(u)_(t=0) = x (4 - x),
    evaluated(u_t)_(t=0) = 0,
  ) quad cases(
    evaluated(u)_(x=0) = 0,
    evaluated(u)_(x=4) = 0,
  ) quad cases(
    delim: #none,
    0 < x < 4,
    0 < t < oo,
  )
$

$B_n = 0$

$display(
  A_n = 2/4 integral_0^4 x (4 - x) sin (pi n x)/4 dif x = 1/2 integral_0^4 (4x - x^2) sin (pi n x)/4 dif x = 1/2 (4/(pi n) evaluated(((x^2 - 4x) cos (pi n x)/4))_0^4 - \ - 4/(pi n) integral (2x - 4) cos (pi n x)/4 dif x) = 2 (1/(pi n) ((16 - 16) cos pi n - 0 dot cos 0) - 4/(pi^2 n^2) (evaluated((2x - 4) sin (pi n x)/4)_0^4 - \ - integral_0^4 2sin (pi n x)/4 dif x)) = -8/(pi^2 n^2) ((8 - 4) sin pi n - (-4) sin 0 + 8/(pi n) evaluated(cos (pi n x)/4)_0^4) = -64/(pi^3 n^3) (cos (pi n) - cos 0) = \ = -64/(pi^3 n^3) ((-1)^n - 1) = cases(
    0 quad & n = 2k,
    128/(pi^3 n^3) quad & n = 2k - 1,
  ) \
  u(x, t) = sum_1^oo 128/(pi^3 (2k - 1)^3) cos (pi (2k - 1) t)/4 sin (pi (2k - 1) x)/4
)$

На отрезке $(0, 1)$ найти решение уравнения
$
  u_(t t) = 4u_(x x) quad cases(
    evaluated(u)_(t=0) = phi(x) = 0,
    evaluated(u_t)_(t=0) = x (1 - x),
  ) quad cases(
    evaluated(u)_(x=0) = 0,
    evaluated(u)_(x=1) = 0,
  )
$

$display(
  A_n = 0 \
  (2pi n)/1 B_n = 2integral_0^1 (x - x^2) sin (pi n x) dif x = 2(1/(pi n) evaluated((x^2 - x) cos (pi n x))_0^1 - 1/(pi n) integral_0^1 (2x - 1) cos (pi n x) dif x) = \ = 2/(pi n) ((1 - 1) cos (pi n) - 0 dot cos 0 - 1/(pi n) (evaluated((2x - 1) sin (pi n x))_0^1 - 2integral_0^1 sin (pi n x) dif x)) = -2/(pi^2 n^2) times \ times ((2 - 1) sin pi n + sin 0) + 4/(pi^2 n^2) 1/(pi n)
)$

= Семинар 8

== Уравнение теплопроводности

#v(1em)

Первая краевая задача
$
  u_t = a^2 u_(x x) quad evaluated(u)_(t=0) = phi(x) quad cases(
    delim: #none,
    evaluated(u)_(x=0) = 0,
    evaluated(u)_(x=l) = 0,
  ) quad cases(
    delim: #none,
    0 < x < l,
    0 < t < oo,
  ) \
  u(x, t) = sum_1^oo A_n e^(-a^2 ((pi n)/l)^2 t) sin (pi n x)/l \
  A_n = 2/l integral_0^l phi(x) sin (pi n x)/l dif x
$

Задача
$
  u_t = 4 u_(x x) quad evaluated(u)_(t=0) = 1/2 quad cases(
    delim: #none,
    evaluated(u)_(x=0) = 0,
    evaluated(u)_(x=2) = 0,
  )
$

$display(
  a = 2 quad l = 2 \
  A_n = 2/2 integral_0^2 1/2 sin (pi n x)/2 dif x = -1/(pi n) evaluated(cos (pi n x)/2)_0^2 = -1/(pi n) (cos(pi n) - 1) = -1/(pi n) ((-1)^n - 1) = cases(
    0 quad & n = 2k,
    2/(pi n) quad & n = 2k - 1,
  ) \
  u(x, t) = sum_1^oo 2/(pi (2k - 1)) e^(-4 ((pi (2k - 1))/2)^2 t) sin (pi (2k - 1) x)/2 = sum_1^oo 2/(pi (2k - 1)) e^(-(pi (2k - 1) t)) sin (pi (2k - 1) x)/2 \
)$

$
  u_t = 9u_(x x) quad evaluated(u)_(t=0) = 3 - x quad cases(
    delim: #none,
    evaluated(u)_(x=0) = 0,
    evaluated(u)_(x=3) = 0,
  )
$

$display(
  a = 3 quad l = 3 \
  A_n = 2/3 integral_0^3 (3 - x) sin (pi n x)/3 dif x = mat(delim: "|", align: #left, u = 3 - x, dif u = -dif x; dif v = sin (pi n x)/3 dif x, v = -3/(pi n) cos (pi n x)/3) = 2/3 dot (-3/(pi n)) dot (evaluated((3 - x) cos (pi n x)/3)_0^3 + \ + integral_0^3 cos (pi n x)/3 dif x) = -2/(pi n) ((3 - 3) dot cos pi n - 3 dot cos 0 + 3/(pi n) evaluated(sin (pi n x)/3)_0^3) = ... \
  u(x, t) = sum_1^oo 12/(pi^2 (2k - 1)^2) e^(-9 ((pi (2k - 1))/3)^2 t) sin (pi (2k - 1) x)/3 = sum_1^oo 12/(pi^2 (2k - 1)^2) e^(-pi (2k - 1) t) sin (pi (2k - 1) x)/3 \
)$

$
  u_t = u_(x x) + t sin 6x quad evaluated(u)_(t=0) = sin 5x quad cases(
    delim: #none,
    evaluated(u)_(x=0) = 0,
    evaluated(u)_(x=3) = 0,
  )
$

$display(a = 1 quad l = pi)$

Решение для неоднородных ищем в виде
$
  u(x, t) = sum_1^oo T_n (t) X_n (x),
$
где $X_n (x)$ -- собственные функции

$display(
  X(x) = sin (pi n x)/l = sin (pi n x)/pi = sin(n x) \
  T'_n (t) + a^2 T_n (t) = f_n (t) \
  sum_1^oo T_n (t) X_n (x) = sum_1^oo T_n (t) sin(n x) \
  u'_t = sum_1^oo T'_n (t) X_n (x) \
  u''_(x x) = sum_1^oo T_n (t) (-n^2 sin(n x)) \
  sum_1^oo T'_n (t) sin(n x) = a^2 sum_1^oo T_n (t) (-n^2 sin(n x)) + sum_1^oo f_n (t) sin(n x) \
  f_n (t) = 2/l integral_0^l t sin 6x sin(n x) dif x \
  sum_1^oo [T'_n + n^2 T_n (t)] sin n x = sum_1^oo f_n (t) sin n x\; quad T_n(0) = phi_n \
  T'_n (t) + n^2 T_n (t) = f_n (t) \
  f(x, t) = t sin 6x \
  f_n (t) = 2/pi integral_0^pi t sin 6x sin n x dif x = 2/pi t integral_0^pi sin 6x sin n x dif x = cases(
    0 quad n != 6,
    t quad n = 6,
  ) \
  f(x, t) = t sin 6x = a_1 sin x + a_2 sin 2x + ... + a_b sin b x + ... = t sin 6x \
  sin 5x = a_1 sin x + a_2 sin 2x + ... + a_b sin b x + ... = sin 5x \
  n != 5\, space n != 6: T'_n (t) + n^2 T_n (t) = 0 quad T_n (0) = 0 \
  n = 5: T'_5 (t) + 25T_5 (t) = 0 quad T_5 (0) = 1 \
  n = 6: T'_6 (t) + 36T_6 (t) = t quad T_6 (0) = 0
)$

$display(
  T'_n (t) + n^2 T_n (t) = 0 quad T_n (0) = 0 \
  k + n^2 = 0 <=> k = -n^2 => T_n (t) = C e^(-n^2 t) \
  T_n (0) = 0: C e^0 = 0 => C = 0 => T_n (t) equiv 0
)$

= Семинар 9

#v(1em)

Продолжаем решать неоднородное уравнение.

$display(
  T'_5 (t) + 25T_5 (t) = 0 quad T_5 (0) = 1 \
  k + 25 = 0 <=> k = -25 => T_5 (t) = C_1 e^(-25t) \
  T_5(0) = C_1 dot 1 = 1 => C_1 = 1 \
  T_5 (t) = e^(-25t) \
  T'_6 (t) + 36T_6 (t) = t quad T_6 (0) = 0 \
  k + 36 = 0 <=> k = -36 => T_"общ" (t) = C_1 e^(-36t) \
  T_"част" = A t + B \
  T'_"част" = A \
  A + 36A t + 36B = t => cases(
    A + 36B = 0,
    36A = 1,
  ) => cases(
    A = 1/36,
    B = -1/1296
  ) \
  T_6 (t) = C_1 e^(-36t) + 1/36 t - 1/1296 \
  T_6 (0) = C_1 dot 1 + 1/36 dot 0 - 1/1296 = 0 => C_1 = 1/1296 \
  T_6 (t) = 1/1296 e^(-36t) + 1/36t - 1/1296 \
  u = T_1 sin x + T_2 sin 2x + ... + T_5 sin 5x + T_6 sin 6x + ... \
  u(x, t) = e^(-25t) sin 5x + 1/1296 (e^(-36t) - 1) + t/36
)$

$
  u_t = u_(x x) + 2x quad evaluated(u)_(t=0) = x quad cases(
    delim: #none,
    evaluated(u)_(x=0) = 0,
    evaluated(u)_(x=pi) = 0,
  )
$

$display(
  f(x, t) = 2x => f(x, t) = sum_1^oo f_n (t) sin n x \
  f_n (t) = 2/pi integral_0^pi 2x sin n x dif x = -4/(pi n) (evaluated(x cos n x)_0^pi - integral_0^pi cos n x dif x) = -4/(pi n) (pi cos pi n - 0 dot cos 0 - evaluated(1/n sin n x)_0^pi) = \ = -4/n dot (-1)^n + 4/(pi n^2) (sin pi n - sin 0) = 4/n dot (-1)^(n+1) \
  u = sum_1^oo T_n (t) sin n x\, space "где" T_n (t) space dash "решение" T'_n (t) + n^2 T_n (t) = f_n (t) "с НУ" T_n (0) = phi_n \
  phi_n = 2/pi integral_0^pi x sin n x dif x = 2/n dot (-1)^(n+1) \
  T'_n (t) + n^2 T_n (t) = 4/n dot (-1)^(n+1) "с НУ" T_n (0) = 2/n dot (-1)^(n+1) \
  k + n^2 = 0 => k = -n^2 => T_"одн" = C_1 e^(-n^2 t) \
  T_"част" = A \
  T'_"част" = 0
)$

$display(
  n^2 dot A = 4/n dot (-1)^(n+1) => A = 4/n^3 dot (-1)^(n+1) \
  T_n (t) = C_1 e^(-n^2 t) + 4/n^3 dot (-1)^(n+1) \
  T_n (0) = C_1 dot 1 + 4/n^3 dot (-1)^(n+1) = 2/n dot (-1)^(n+1) => C_1 = (2/n - 4/n^3) dot (-1)^(n+1)
)$

$display(
  T_n (t) = (-1)^(n+1) dot (2/n - 4/n^3) e^(-n^2 t) + 4/n^3 dot (-1)^(n+1) \
  u = sum_1^oo [(-1)^(n+1) dot (2/n - 4/n^3) e^(-n^2 t) + 4/n^3 dot (-1)^(n+1)] sin n x
)$

== Задача Дирихле

#v(1em)

$
  laplace u = 0 quad cases(
    delim: #none,
    0 < r < R_0,
    -pi < phi <= pi,
  ) quad evaluated(r)_(r=R_0) = f(phi) \
  u(r, phi) = A_0/2 + sum_1^oo (A_n cos n phi + B_n sin n phi) r^n \
  A_n = 1/(pi R_0^n) integral_(-pi)^pi f(phi) cos n phi dif phi \
  B_n = 1/(pi R_0^n) integral_(-pi)^pi f(phi) sin n phi dif phi \
  A_0 = 1/pi integral_(-pi)^pi f(phi) dif phi
$

Задача

$
  laplace u = 0 quad cases(
    delim: #none,
    0 < r < 2,
    -pi < phi <= pi,
  ) quad evaluated(r)_(r=2) = 2phi + 1
$

$display(
  A_0 = 1/pi integral_(-pi)^pi (2phi + 1) dif phi = 1/pi evaluated(phi^2 + phi)_(-pi)^pi = 1/pi (pi^2 + pi - pi^2 + pi) = 2
)$

$display(
  A_n = 1/pi integral_(-pi)^pi (2phi + 1) cos n phi dif phi = 1/(pi n) (evaluated((2phi + 1) sin n phi)_(-pi)^pi - integral_(-pi)^pi 2sin n phi dif phi) = 1/(pi n) ((2pi + 1) sin pi n - \ - (-2pi + 1) dot sin(-pi n) + 2/n evaluated(cos n phi)_(-pi)^pi) = 2/(pi n^2) (cos pi n - cos(-pi n)) = 0 \
  B_n = 1/pi integral_(-pi)^pi (2phi + 1) sin n phi dif phi = -1/(pi n) (evaluated((2phi + 1) cos n phi)_(-pi)^pi - integral_(-pi)^pi 2cos n phi dif phi) = -1/(pi n) ((2pi + 1) cos pi n - \ - (-2pi + 1) dot cos(-pi n) - 2/n evaluated(sin n phi)_(-pi)^pi) = -1/(pi n) ((-1)^n (2pi + 1 + 2pi - 1) - 2/n (sin pi n - sin(-pi n))) = 4/n dot (-1)^(n+1) \
  u(r, phi) = 1 + sum_1^oo 4/n dot (-1)^(n+1) sin n phi dot r^n
)$

= Семинар 10

#v(1em)

Задача Дирихле

$
  laplace u = 0 quad cases(
    delim: #none,
    0 < r < R_0,
    -pi <= phi < pi,
  ) quad evaluated(u)_(r=R_0) = f(phi) \
  u = A_0/2 + sum_1^oo r^n (A_n cos n phi + B_n sin n phi) \
  A_0 = 1/pi integral_(-pi)^pi f(phi) dif phi quad A_n = 1/(pi R_0^n) integral_(-pi)^pi f(phi) cos n phi dif phi quad B_n = 1/(pi R_0^n) integral_(-pi)^pi f(phi) sin n phi dif phi
$

Если краевое условие является отрезком ряда Фурье, то есть
$ evaluated(u)_(r=R_0) = a_o/2 + sum_1^N (a_n cos n phi + b_n sin n phi), $ тогда $display(a_n = A_n R_0^n\, space b_n = B_n R_0^n)$

Отсюда
$
  u = a_0/2 + sum_1^oo r^n/R_0^n (a_n cos n phi + b_n sin n phi)
$

Задача
$
  laplace u = 0 quad cases(
    delim: #none,
    0 < r < 2,
    -pi <= phi < pi,
  ) quad evaluated(u)_(r=2) = cos^3 phi
$

Из тригонометрии
$
  cos^3 phi = 1/4 (3cos phi + cos 3phi) = 3/4 cos phi + 1/4 cos 3phi
$

Поэтому
$
  u = r^1/2^1 dot 3/4 cos phi + r^3/2^3 dot 1/4 cos 3phi = (3r)/8 cos phi + r^3/32 cos 3phi
$

Задача 2
$
  laplace u = 0 quad cases(
    delim: #none,
    0 < r < 2,
    -pi <= phi < pi,
  ) quad evaluated(u)_(r=2) = 2 + cos phi + 4cos^3 phi + 4sin^3 phi
$

$display(
  2 + cos phi + 4cos^3 phi + 4sin^3 phi = 2 + cos phi + 4 dot 1/4 (3cos phi + cos 3phi) + 4 dot 1/4 (3sin phi - sin 3phi) = \ = 2 + 4cos phi + cos 3phi + 3sin phi - sin 3phi \
  u = 2 + r/2 dot 4cos phi + r/2 dot 3sin phi + r^3/8 cos 3phi - r^3/8 sin 3 phi = 2 + 2r cos phi + r^3/8 cos 3phi + (3r)/2 sin phi - r^3/8 sin 3 phi
)$

Задача Неймана
$
  laplace u = 0 quad cases(
    delim: #none,
    0 < r < R_0,
    -pi <= phi < pi,
  ) quad evaluated(pdv(u, r))_(r=R_0) = f(phi) \
  u = C + sum_1^oo r^n (A_n cos n phi + B_n sin n phi) \
  A_n = 1/(pi n R_0^(n-1)) integral_(-pi)^pi f(phi) cos n phi dif phi quad B_n = 1/(pi n R_0^(n-1)) integral_(-pi)^pi f(phi) sin n phi dif phi
$

По аналогии с задачей Дирихле $display(a_n = n R_0^(n-1) A_n\, space b_n = n R_0^(n-1) B_n)$
$
  u = C + sum_1^oo r^n/(n R_0^(n-1)) (a_n cos n phi + b_n sin n phi)
$

Задача
$
  laplace u = 0 quad cases(
    delim: #none,
    0 < r < 3,
    -pi <= phi < pi,
  ) quad evaluated(pdv(u, r))_(r=3) = 8cos^3 phi + sin^3 phi
$

$display(
  8cos^3 phi + sin^3 phi = 8 dot 1/4 (3cos phi + cos 3phi) + 1/4 (3 sin phi - sin 3phi) = 6cos phi + 2cos 3phi + 3/4 sin phi - 1/4 sin 3phi
)$

$
  u = C + r/(1 dot 3^0) dot 6cos phi + r^3/(3 dot 3^2) dot 2cos 3phi + r/(1 dot 3^0) dot 3/4 sin phi - r^3/(3 dot 3^2) dot 1/4 sin 3phi = \ = C + 6r cos phi + (2r^3)/27 cos 3phi + (3r)/4 sin phi - r^3/108 sin 3phi
$

== Элементы вариационного исчисления

#v(1em)

$forall y(x) in EE: J[y(x)] in RR$

(Определения из лекции)

$
    CC & [x_0, x_1] space dash "множество непрерывных на" [x_0, x_1] "функций" \
  CC^1 & [x_0, x_1] space dash "множество непрерывных функций, имеющих непрерывно производные на" [x_0, x_1]
$

Рассматривается
$
  J[y(x)] = integral_(x_0)^(x_1) F(x, y, y') dif x quad cases(delim: #none, y(x_0) = y_0, y(x_1) = y_1)
$
Требуется найти экстремум функционала.

$
  delta J[tilde(y)(x)] = 0
$

Уравнение Эйлера
$
  F_y - dv(, x) F_y' = 0
$

Найдем
$
  dv(, x) F_y' (x, y, y') = pdv(F_y', x) dv(x, x) + pdv(F_y', y) dv(y, x) + pdv(F_y', y') dv(y', x)
$

В развернутой форме уравнение Эйлера (экстремальное уравнение)
$
  y'' F_(y' y') + y' F_(y y') + F_(x y') - F_y = 0
$
Работает для экстремалей, только на них достигаются экстремумы.

+ $F(x, y) <=> F_y' = 0 => F_y = 0$

  $
    J[y] = integral_0^1 (x sin y + cos y) dif x quad cases(delim: #none, y(0) = 0 quad y(1) = pi/4)
  $

  $display(
    F_y = x cos y - sin y \
    x cos y - sin y = 0 \
    y = "arctg"y \
    y(0) = "arctg"(0) = 0 \
    y(1) = "arctg"(1) = pi/4
  )$

+ $F(x, y, y') = P(x, y) + y' Q(x, y)$, при котором $pdv(P, y) = pdv(Q, x)$, отсюда $dif u = 0 => u = "const"$, $dif u = P dif x + Q dif y$

  $
    J[y] = integral_0^1 [(x y' + 1) e^y + x^2 - y^2 y'] dif x quad cases(delim: #none, y(0) = 0 quad y(1) = 2)
  $

  $display(
    (x y' + 1) e^y + x^2 - y^2 y' = e^y + x^2 + y' (x e^y - y^2) \
    P(x, y) = e^y + x^2 quad Q(x, y) = x e^y - y^2 \
    pdv(P, y) = e^y quad pdv(Q, x) = e^y => pdv(P, y) = pdv(Q, x) = e^y
  )$

  Экстремумов нет

+ $F(x, y, y') = F(y') => F_y = 0 => dv(, x) F_y' = 0 => y'' F_(y' y') = 0$

  $
    J[y(x)] = integral_0^1 (y'^2 + y' + 1) dif x quad cases(y(0) = 1, y(1) = 2)
  $

  $display(
    y'' dot 2 = 0 <=> y = C_1 x + C_2 \
    cases(
      y(0) = 1,
      y(1) = 2,
    ) <=> cases(
      C_1 dot 0 + C_2 = 1,
      C_1 dot 1 + C_2 = 2,
    ) <=> cases(
      C_2 = 1,
      C_1 = 1,
    ) \
    y = x + 1
  )$

+ $F(x, y, y') = F(x, y') => F_y = 0 => F_y' = C$

  $
    J[y(x)] = integral_1^e (x y'^2 - 2y') dif x quad cases(y(1) = 1, y(e) = 2)
  $

  $display(
    F_y' = 2x y' - 2 \
    2x y' - 2 = C => dv(y, x) dot 2x = C + 2 => integral dif y = integral (C + 2)/(2x) dif x => y = (C + 2)/2 dot ln x + C_1 \
    cases(
      y(1) = 1,
      y(e) = 2,
    ) <=> cases(
      (C + 2)/2 dot ln 1 + C_1 = 1,
      (C + 2)/2 dot ln e + C_1 = 2,
    ) <=> cases(
      C_1 = 1,
      C = 0,
    ) \
    y = ln x + 1
  )$

+ $F(x, y, y') = F(y, y') => y' F_y' - F = C$

  $
    J[y(x)] = integral_0^(ln 2) y sqrt(1 + y'^2) dif x quad cases(y(0) = 1, y(ln 2) = 5/4)
  $

  $display(
    F_y' = y dot 1/(2sqrt(1 + y'^2)) dot 2y' = (y y')/sqrt(1 + y'^2) \
    y' dot (y y')/sqrt(1 + y'^2) - y sqrt(1 + y'^2) = C \
    y dot y'^2/sqrt(1 + y'^2) - y sqrt(1 + y'^2) = C \
    y (y'^2 - (1 + y'^2))/sqrt(1 + y'^2) = C \
    y/sqrt(1 + y'^2) = tilde(C) \
    y = tilde(C) sqrt(1 + y'^2) \
    P(x) = y' => y = tilde(C) sqrt(1 + p^2) => dv(y, x) = (tilde(C) sqrt(1 + p^2))'_x = p
  )$

  $display(
    p = tilde(C) 1/(2sqrt(1 + p^2)) dot 2p dot p' => p' = C_1 sqrt(1 + p^2) => tilde(C) integral dif x = integral (dif p)/sqrt(1 + p^2) \
    p = "sh"t => sqrt(1 + p^2) = sqrt(1 + "sh"^2 t) = "ch"t \
    tilde(C) integral dif x = integral ("ch"t dif t)/("ch"t) => tilde(C) x + C_1 = t \
    cases(
      x = 1/tilde(C) (t + C_1),
      y = tilde(C) sqrt(1 + p^2) = tilde(C) "ch"t,
    ) \
    y = tilde(C) "ch"(tilde(C) x + C_1) \
    cases(
      C_1 = 0,
      tilde(C) = 1,
    ) \
    y = "ch"x
  )$

= Семинар 12

#v(1em)

$
  J[y(x)] = integral_0^1 (x + 2y + 1/2 y'^2) dif x quad cases(y(0) = 0, y(1) = 0)
$

$display(
  F_y = 2 quad F_(y y') = 0 \
  F_y' = y' quad F_(y' y') = 1 quad F_(x y') = 0 \
  y'' dot 1 + y' dot 0 + 0 - 2 = 0 <=> y'' = 2 <=> y' = 2x + C_1 <=> y = x^2 + C_1 x + C_2 \
  y(0) = 0^2 + C_1 dot 0 + C_2 = 0 => C_2 = 0 \
  y(1) = 1^2 + C_1 dot 1 = 0 => C_1 = -1 \
  tilde(y) = x^2 - x \
  y = x^2 + C_1 x
)$

Получаем параболы, которые проходят через $(0, 0)$, а одна из ветвей -- через $(-C_1, 0)$. Получили центральное поле из семейства экстремалей.

$display(F_(y' y') = 1 > 0 => "сильный минимум, поскольку не зависит от" y "и" y')$

$
  J[y(x)] = integral_0^1 (e^y' + 3) dif x quad cases(y(0) = 0, y(2) = 1)
$

$display(
  F_y = 0 quad F_(y y') = 0 \
  F_y' = e^y' quad F_(y' y') = e^y' quad F_(x y') = 0 \
  y'' dot e^y' + y' dot 0 + 0 - 0 = 0 <=> y'' dot e^y' = 0 <=> y'' = 0 <=> y = C_1 x + C_2 \
  y(0) = C_1 dot 0 + C_2 = 0 => C_2 = 0 \
  y(2) = C_1 dot 2 = 1 => C_1 = 1/2 \
  tilde(y) = x/2 \
  y = C_1 x
)$

Получаем семейство прямых, проходящих через $(0, 0)$ -- центральное поле.

$display(F_(y' y') = e^y' = e^(1/2) = sqrt(e) > 0 space forall y\, y' => "сильный минимум")$

$
  J[y(x)] = integral_(-1)^1 (y'^3 + y'^2) dif x quad cases(y(-1) = -1, y(1) = 3)
$

$display(
  F_y = F_(y y') = F_(x y') = 0 \
  F_(y' y') = 6y' + 2 \
  y'' dot (6y' + 2) = 0 <=> cases(
    delim: "[",
    y'' = 0,
    3y' + 1 = 0
  ) <=> cases(
    delim: "[",
    y = C_1 x + C_2,
    y = -1/3 x + C_1,
  ) \
  y(-1) = C_2 - C_1 = -1 => C_2 = C_1 - 1\; space y(1) = C_1 + C_2 = 2C_1 - 1 = 3 => C_1 = 2 => C_2 = 1 \
  y(-1) = -1/3 dot (-1) + C_1 = -1 => C_1 = -4/3\; space y(1) = -1/3 dot 1 + C_1 = -1 => C_1 = -2/3 \
  tilde(y) = 2x + 1 \
  y = C_1 x + 1
)$

Семейство экстремалей представляет собой прямые, проходящие через $(0, 1)$ -- центральное поле.

$display(F_(y' y') = 6y' + 2 = 6 dot 2 + 2 = 14 > 0 => "слабый минимум, поскольку есть зависимость от знака" y')$

$
  J[y(x)] = integral_0^1 (x y'^4 - 2y y'^3) dif x quad cases(y(1) = 0, y(2) = 1)
$

$display(
  F_y = -2y'^3 quad F_(y y') = -6y'^2 \
  F_y' = 4x y'^3 - 6y y'^2 quad F_(y' y') = 12x y'^2 - 12y y' quad F_(x y') = 4y'^3 \
  y'' dot (12x y'^2 - 12y y') + y' dot (-6y'^2) + 4y'^3 + 2y'^3 = 0 <=> y'' dot y' dot (x y' - y) = 0 \
  cases(
    delim: "[",
    y'' = 0,
    y' = 0,
    x y' - y = 0,
  ) <=> cases(
    delim: "[",
    y = C_1 x + C_2,
    y = C_1,
    y = C_1 x,
  )
)$

С учётом начальных условий получим

$display(
  tilde(y) = x - 1 \
  y = C_1 x - 1 \
  F_(y' y') = 12y' (x y' - y) = 12 dot 1 (x dot 1 - x - 1) = 12 > 0 => "слабый минимум"
)$
