#import "@preview/ctheorems:1.1.3": *
#import "@preview/hydra:0.6.2": hydra
#show: thmrules

#let title-font = "Roboto"
#let headings-font = "Roboto"
#let main-font = "PT Serif"
#let funny-font = "Pennstander Math"

#set page(
  paper: "a5",
  margin: (
    inside: 12mm,
    outside: 12mm,
    top: 18mm,
    bottom: 7mm
  ),
  header: context {
    let page = counter(page).get().first()
    if page < 2 [
      
    ]
    else if calc.even(page) [
      #str(page) #h(1fr) #hydra(1)
      #line(length: 100%)
    ]
    else [
      #hydra(1) #h(1fr) #str(page)
      #line(length: 100%, stroke: .5pt)
    ]
  },
)

#set text(
  lang: "ru",
  size: 10pt,
  font: main-font, 
)

#show footnote: set text(red, weight: "semibold")
// #show math.equation: set text(font: math-font)

#set par(
  first-line-indent: 1.2em,
  justify: true,
  leading: 6pt,
  spacing: 12pt,
)

#show title: set text(
  size: 24pt, 
  weight: "black", 
  font: title-font 
)

#title[Домашнее задание №5]

#show heading: set text(
  size: 13pt, 
  weight: "medium", 
  font: headings-font,
)

#outline()


#set heading(numbering: "1.")

#show heading: it => [
  #set text(                    // base for all
    size: 13pt, 
    weight: "medium", 
    font: headings-font,
    )
  #if it.level == 1 [           // for level 1
    #block(width: 80%, below: 10pt)[#counter(heading).display() #it.body]
  ] else if it.level == 2 [    // for level 2 
    #set text(size: 10pt)
    #block() #counter(heading).display() #it.body.
  ] else [
    #set text(size: 10pt, weight: "regular")
    #counter(heading).display() #it.body.
  ]
]

#let kidmath(body) = {
  show: it => text(font: funny-font, weight: 200, it)
  $body$
}

#let thmplain = thmbox.with(
  padding: (top: 0em, bottom: 0em),
  breakable: true,
  inset: (top: 0em, left: 0em, right: 1.2em),
  namefmt: name => emph([(#name)]),
  titlefmt: emph,
)

#let theorem = thmplain(
  "theorem", 
  "Теорема", 
  titlefmt: strong
)
#let corollary = thmplain(
  "corollary",
  "Следствие",
  base: "theorem",
  titlefmt: strong
)
#let property = thmplain(
  "theorem", 
  "Свойство", 
  titlefmt: strong
)
#let lemma = thmplain(
  "theorem",
  "Лемма",
  titlefmt: strong,
)
#let proposition = thmplain(
  "theorem",
  "Утверждение",
  titlefmt: strong
)
#let definition = thmplain(
  "definition", 
  "Определение", 
  titlefmt: strong
)

#let example = thmplain(
  "example", 
  "Пример"
).with(numbering: none)
#let remark = thmplain(
  "remark",
  "Замечание",
).with(numbering: none)

#let proof = thmproof(
  "proof", 
  "Доказательство",
)
#let practice = thmplain(
  "practice",
  "Упражнение",
  base: none
)


= Аналитическое продолжение (№5.1)
Фиксируем какую-либо ветвь функции $f(z)=sqrt(z^2-9)$ в окрестности точки $z = 5$ и рассмотрим два способа ее аналитического продолжения из точки $z=5$ в точку $x in [-3,3]$: вдоль дуги полуокружности в верхней полуплоскости и вдоль дуги полуокружности в нижней полуплоскости. Результаты обозначим $f(x+i 0)$ и $f(x-i 0)$ соответственно. Как связаны между собой $f(x+i 0)$ и $f(x-i 0)$?

*Решение:* Рассмотрим функцию $f(z) = sqrt(z^2 - 9) = sqrt(z - 3) sqrt(z + 3)$. Точками ветвления первого порядка являются $z_1 = 3$ и $z_2 = -3$. 

Пусть в окрестности $z=5$ зафиксирована произвольная ветвь $f(z)$. Заметим, что $f(5)$ может принимать два значения: $plus.minus 4$. Мы не обязаны конкретизировать выбор ветви, так как искомая связь не зависит от этого выбора.
Обозначим аргументы: $z - 3 = r_1 e^(i phi_1)$ и $z + 3 = r_2 e^(i phi_2)$.
$ f(z) = sqrt(r_1 r_2) e^(i (phi_1 + phi_2) / 2) $

Рассмотрим замкнутый контур $gamma$, начинающийся в точке $x + i 0$, идущий в $z=5$ по верхней полуплоскости, а затем возвращающийся в $x - i 0$ по нижней полуплоскости. Этот контур $gamma$ охватывает точку ветвления $z_1 = 3$ по часовой стрелке (если смотреть из начала координат), но не охватывает $z_2 = -3$.

При обходе по такому контуру от верхнего берега разреза к нижнему:
- Вектор $z - 3$ совершает полный оборот вокруг $z_1 = 3$, поэтому приращение его аргумента $Delta phi_1 = -2 pi$.
- Вектор $z + 3$ не совершает оборота вокруг $z_2 = -3$, он лишь отклоняется и возвращается назад, поэтому $Delta phi_2 = 0$.

Следовательно, полное приращение фазы функции $f(z)$ вдоль этого пути равно:
$ Delta arg f(z) = (Delta phi_1 + Delta phi_2) / 2 = -2 pi / 2 = -pi $

Умножение на $e^(-i pi) = -1$ означает смену знака:
$ f(x - i 0) = f(x + i 0) e^(-i pi) = - f(x + i 0) $

*Ответ:* $f(x + i 0) = -f(x - i 0)$.

= Ветвь логарифма (№5.2)
Пусть $D$ --- вся полуплоскоть с разрезами по лучам $(-oo, -1]$ и $[1, +oo)$, а $h(z)$ --- регулярная ветвь многозначной функции $log (1-z^2)$ в области $D$, удовлетворяющая условию $h(0) = 0$. найдите $h(i)$, $h(-i)$, $h(2+i 0)$, $h(2-i 0)$.

*Решение:* Функцию $h(z)$ можно строго определить через интеграл от её производной вдоль пути $gamma$ в односвязной области $D$:
$ h(z) = integral_0^z h'(zeta) dif zeta = integral_0^z (-2 zeta) / (1 - zeta^2) dif zeta $

1. *Значения $h(plus.minus i)$:*
  Путь интегрирования — отрезок вдоль мнимой оси $zeta = i t$, где $t$ меняется от $0$ до $1$ (или $-1$).
  На этом отрезке $1 - zeta^2 = 1 + t^2 > 0$. Значения логарифма остаются вещественными.
  $ h(plus.minus i) = ln|1 - (plus.minus i)^2| = ln 2 $
2. *Значения на берегах правого разреза $h(2 plus.minus i 0)$:*
  Представим $1 - z^2$ как $(1 - z)(1 + z)$. Точка ветвления здесь $z = 1$.
  Рассмотрим непрерывное изменение аргумента $w(z) = 1 - z^2$ при движении от $z=0$ к $z=2$ по верхней и нижней полуплоскостям.
  
  При движении по верхней полуплоскости (подход к $2 + i 0$):
  Вектор $(1 - z)$ поворачивается на $-pi$ (так как мы обходим точку $z=1$ сверху), а вектор $(1 + z)$ не меняет аргумента (остается положительным вещественным).
  $ arg(1 - z^2) = arg(1 - z) + arg(1 + z) = -pi + 0 = -pi $
  Тогда $h(2 + i 0) = ln|1 - 2^2| - i pi = ln 3 - i pi$.
  
  При движении по нижней полуплоскости (подход к $2 - i 0$):
  Вектор $(1 - z)$ обходит точку $z=1$ снизу, его аргумент меняется от $0$ до $+pi$.
  $ arg(1 - z^2) = pi + 0 = pi $

  Тогда $h(2 - i 0) = ln 3 + i pi$.

= Поведение на бесконечности (№5.3)
Исследуйте поведение каждой из однозначных ветвей аналитической функции $ sin (1)/(1+sqrt(z/(z-1))) $ в окрестности точки $z=oo$ и определите тип соответствующих особенностей.

*Решение:* Рассмотрим функцию $g(z) = sin (1)/ (1 + sqrt(z / (z - 1)))$.
Обозначим радикал $w(z) = sqrt(z / (z - 1)) = sqrt(1 + 1 / (z - 1))$.

В проколотой окрестности $z = oo$ существуют две регулярные ветви $w_1(z)$ и $w_2(z)$, так как $lim_(z -> oo) z / (z - 1) = 1$.
- Ветвь $w_1$: $w_1(oo) = 1$.
- Ветвь $w_2$: $w_2(oo) = -1$.
    
1. Для ветви $w_1(z)$:
   $ lim_(z -> oo) g_1(z) = sin(1) / (1 + 1) = sin(1) / 2 $
   Предел существует и отличен от нуля. Точка $z = oo$ — _устранимая особая точка_.

2. Для ветви $w_2(z)$:
   Имеем $w_2(z) -> -1$, следовательно знаменатель стремится к нулю. Найдем главную часть ряда Лорана.
   Пусть $t = 1 / (z - 1)$, при $z -> oo$ имеем $t -> 0$.
   Разложим $w_2(z)$ по степеням $t$:
   $ w_2(t) = - (1 + t)^(1/2) = - (1 + t / 2 - t^2 / 8 + o(t^2)) $
   
   Вычислим знаменатель $1 + w_2$:
   $ 1 + w_2 = 1 - 1 - t / 2 + t^2 / 8 + o(t^2) = - t / 2 (1 - t / 4 + o(t)) $
   
   Теперь подставим это в $g_2(z)$ и вернемся к переменной $z$:
   $ g_2(z) = sin(1) / (- 1 / (2 (z - 1)) (1 - 1 / (4(z - 1)) + o(1/z))) = -2 (z - 1) sin(1) (1 + 1 / (4(z - 1)) + o(1/z)) $
   
   Раскрывая скобки, получаем:
   $ g_2(z) = -2 sin(1) z + 2 sin(1) - 1/2 sin(1) + o(1) = -2 sin(1) z + 3/2 sin(1) + o(1) $
   
   Главная часть разложения в окрестности бесконечности содержит только первую степень $z$. Следовательно, точка $z = oo$ является _полюсом первого порядка_ для ветви $g_2(z)$.