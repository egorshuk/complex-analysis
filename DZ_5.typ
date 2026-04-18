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


= Задание №5.1
Фиксируем какую-либо ветвь функции $f(z)=sqrt(z^2-9)$ в окрестности точки $z = 5$ и рассмотрим два способа ее аналитического продолжения из точки $z=5$ в точку $x in [-3,3]$: вдоль дуги полуокружности в верхней полуплоскости и вдоль дуги полуокружности в нижней полуплоскости. Результаты обозначим $f(x+i 0)$ и $f(x-i 0)$ соответственно. Как связаны между собой $f(x+i 0)$ и $f(x-i 0)$?

#pagebreak()

= Задание №5.2
Пусть $D$ --- вся полуплоскоть с разрезами по лучам $(-oo, -]$ и $[1, +oo)$, а $h(z)$ --- регулярная ветвь многозначной функции $log (1-z^2)$ в области $D$, удовлетворяющая условию $h(0) = 0$. найдите $h(i)$, $h(-i)$, $h(2+i 0)$, $h(2-i 0)$.

#pagebreak()

= Задание №5.3
Исследуйте поведение каждой из однозначных ветвей аналитической функции $ sin (1)/(1+sqrt(z/(z-1))) $ в окрестности точки $z=oo$ и определите тип соответствующих особенностей.

#pagebreak()
