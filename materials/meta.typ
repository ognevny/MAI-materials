#import "@preview/physica:0.9.8": dd, difference
#import "@preview/quick-maths:0.2.1": shorthands

/// Основная метаинформация
#let conf(
  title: [],
  description: [],
  date: datetime(year: 2006, month: 6, day: 23),
  head: [],
  put_author: false,
  group: "М1О-304БВ-24",
  doc,
) = {
  set text(lang: "ru")

  set document(
    title: title,
    author: "Максим Бондаренков",
    description: description
      + [. Распространяется на условиях лицензии CC-BY-SA-4.0. Исходный код конспекта доступен в #link("https://github.com/ognevny/MAI-materials")],
    date: date,
  )

  let header_text = {
    if put_author {
      emph(head + [. Конспект составил студент группы #group Бондаренков М.В.])
    } else {
      emph(head)
    }
  }

  set page(
    paper: "a4",
    numbering: "1",
    header: [
      #set text(5pt)
      #h(1fr) #header_text
    ],
    margin: (
      top: 10mm,
      bottom: 15mm,
      left: 10mm,
      right: 10mm,
    ),
  )

  set par(justify: true)

  set enum(full: true)

  show figure.where(kind: table): set figure.caption(position: top)
  show circle: set align(center + horizon)

  set rect(stroke: 0.5pt)

  show: shorthands.with(
    ($+-$, $plus.minus$),
    ($-+$, $minus.plus$),
  )

  show math.equation: it => {
    show regex("\d+\.\d+"): it => {
      show ".": { "," + h(0pt) }
      it
    }
    it
  }

  let __integral_types = ([#math.integral], [#math.integral.double], [#math.integral.triple], [#math.integral.cont])
  let __integral_style = (font: "New Computer Modern Math", stylistic-set: 2)

  show math.integral: set text(..__integral_style)
  show math.integral.double: set text(..__integral_style)
  show math.integral.triple: set text(..__integral_style)
  show math.integral.cont: set text(..__integral_style)

  show math.attach: it => {
    if it.base in __integral_types {
      let temp = it.fields()
      math.attach(
        math.limits.with(inline: false)(temp.remove("base")),
        ..temp,
      )
    } else {
      it
    }
  }

  doc
}

// Недостающие операторы
#let arctg = math.op("arctg")
#let const = math.op("const")
#let grad = math.op("grad")
#let sign = math.op("sign")

/// Разделитель для vec()
#let delimsys = ("{", "|")

/// Раскрашивает лишь подчёркивание
#let clrundrln(color: black, equation) = block(
  stroke: (bottom: color),
  outset: (bottom: 1.5pt),
  $equation$,
)

/// У нас принято обозначать вектора палочкой над переменным, поэтому это сокращение нужно для большей читаемости
#let ov(var) = $overline(#var)$

/// Для ТММ пока
#let un(var) = $underline(#var)$

#let Ddd(..args) = $difference(..args)$
#let ddd(..args) = $dd(..args, d: delta)$

// Критерии подобия
#let Bi = math.op("Bi")
#let Eu = math.op("Eu")
#let Fo = math.op("Fo")
#let Fr = math.op("Fr")
#let Gr = math.op("Gr")
#let Kn = math.op("Kn")
#let Ne = math.op("Ne")
#let Nu = math.op("Nu") // большая ню вряд ли возникнет
#let Nw = math.op("Nw")
#let Pe = math.op("Pe")
#let Pr = math.op("Pr", limits: false) // стандартный оператор почему-то имеет пределы, а не индексы
#let Re = math.op("Re") // стандартный здесь точно не нужен
#let Sh = math.op("Sh")
#let St = math.op("St")
