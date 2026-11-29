// typst compile --root .. mt4.typ mt4.pdf
#import "bsuir-core/lib.typ": appendices, appendix, stp, title-page

#show: stp.with(
  numbering: "global",
  section-pagebreak: false,
  structural-pagebreak: false,
)
#set math.equation(numbering: none)
#show "—": [--]

// Частоты получены при анализе тела cube_contains.
#let operators = (("ull", 5), ("=", 5), ("cube_special_only()", 2), ("cube_default_only()", 2), ("if", 2), ("return", 3), ("|", 1), ("!=", 2), ("^", 2), (">>", 1), ("&", 2))
#let operands = (("special_a", 4), ("special_b", 2), ("a", 2), ("b", 2), ("false", 2), ("mask", 3), ("SPECIAL_MASK", 1), ("1", 1), ("default_a", 2), ("default_b", 2), ("0ull", 1), ("true", 1))
#let eta-1 = operators.len()
#let eta-2 = operands.len()
#let n-1 = operators.map(item => item.at(1)).sum()
#let n-2 = operands.map(item => item.at(1)).sum()
#let vocabulary = eta-1 + eta-2
#let length = n-1 + n-2
#let volume = length * calc.log(vocabulary, base: 2)
#let edges = 10
#let vertices = 9
#let components = 1
#let complexity = edges - vertices + 2 * components
#let p-count = 2
#let m-count = 1
#let c-count = 4
#let t-count = 0
#let chapin = p-count + 2 * m-count + 3 * c-count + 0.5 * t-count
// Данные для функции cube_special_only.
#let comparison-vocabulary = 3 + 3
#let comparison-length = 3 + 3
#let comparison-volume = comparison-length * calc.log(comparison-vocabulary, base: 2)
#let comparison-complexity = 0 + 1
#let comparison-chapin = 1 + 2 * 0 + 3 * 0 + 0.5 * 0
#let decimal(value) = str(calc.round(value, digits: 2)).replace(".", ",")

#title-page(
  kind: "practical",
  faculty: "Факультет информационной безопасности",
  department: "Кафедра информационно-измерительных систем",
  discipline: [Метрология, стандартизация и сертификация (в информационных технологиях)],
  doc: [ОТЧЕТ],
  work: [к практическому занятию №~4],
  topic: [Метрики качества, сложности и объема],
  student: (name: "Ермаков В.С.", group: "550503"),
  supervisor: (name: "Доронина А.В.", label: "Проверила"),
  city: "Минск",
  year: 2026,
)

= Анализируемый фрагмент

*Цель работы* -- рассчитать метрики объема, потока управления и потока данных для фрагмента программы на языке C.

Функция cube\_contains из проекта rots\_algorithm проверяет покрытие булевых кубов. Например, куб 1x0 покрывает 110 и 100, поскольку x допускает оба значения.

В поле value на каждую из n позиций отведена пара битов. Коды 00, 01 и 10 обозначают 0, 1 и x соответственно. Маски выбирают старший и младший биты этих пар.

Анализируемый фрагмент занимает 15 строк вместе с пустыми строками. Исходный код функции, структура куба и вспомогательные функции приведены в приложении А.

Сначала функция проверяет, есть ли в b символ x там, где в a задано конкретное значение. Затем сравнивает значения в позициях, фиксированных в a. При обоих сравнениях предполагаются кубы одинаковой длины, составленные из 0, 1 и x.

= Метрики Холстеда

Подсчет выполнен по телу функции. Операторами считаются обозначение типа, присваивание, битовые операции, сравнения, ключевые слова управления и каждый вызов по имени функции. Операндами считаются имена переменных, именованная константа и литералы. Скобки и разделители при подсчете опущены.

#figure(
  table(
    columns: (2.25fr, 1fr, 1.6fr, 1fr),
    align: (left, center, left, center),
    table.header([Оператор], [Частота], [Операнд], [Частота]),
    ..range(operands.len()).map(i => {
      let op = operators.at(i, default: ("", ""))
      let operand = operands.at(i)
      (text(op.at(0)), str(op.at(1)), text(operand.at(0)), str(operand.at(1)))
    }).flatten(),
    [Всего], str(n-1), [Всего], str(n-2),
  ),
  caption: [Частоты операторов и операндов],
)

Число различных операторов $eta_1 = #eta-1$, число различных операндов $eta_2 = #eta-2$. Суммарное число их вхождений составляет $N_1 = #n-1$ и $N_2 = #n-2$ соответственно. Тогда словарь, длина и объем фрагмента равны

$ eta = eta_1 + eta_2 = #eta-1 + #eta-2 = #vocabulary, $
$ N = N_1 + N_2 = #n-1 + #n-2 = #length, $
$ V = N log_2 eta = #length log_2 #vocabulary approx #decimal(volume). $

= Метрика Маккейба

На рисунке 1 показан граф потока управления. Последовательные вычисления без ветвлений объединены в вершины 2 и 5. Все операторы возврата ведут в общую вершину выхода.

#figure(
  image("images/pz4/cfg.svg", width: 120mm, alt: "Граф с двумя условными вершинами и тремя путями от входа до выхода"),
  caption: [Граф потока управления функции],
)

В графе #edges дуг, #vertices вершин и одна компонента связности. Цикломатическая сложность равна

$ Z(G) = e - nu + 2p = #edges - #vertices + 2 dot #components = #complexity. $

Для трех независимых путей можно взять следующие пары кубов:

- a = 110, b = 1x0 -- первое условие истинно
- a = 1x0, b = 111 -- второе условие истинно
- a = 1x0, b = 110 -- оба условия ложны, покрытие есть

#pagebreak()

= Метрика Чепина

В полной метрике Чепина учитываются параметры и локальные переменные. К управляющим отнесены переменные, которые непосредственно используются в условиях if.

#figure(
  table(
    columns: (1.55fr, 2.5fr, 0.65fr, 0.55fr),
    align: (left, left, center, center),
    table.header([Группа], [Переменные], [Число], [Вес]),
    [$P$ -- входные], [a, b], str(p-count), [1],
    [$M$ -- вычисляемые], text("mask"), str(m-count), [2],
    [$C$ -- управляющие], [special\_a, special\_b, default\_a, default\_b], str(c-count), [3],
    [$T$ -- неиспользуемые], [Отсутствуют], str(t-count), [0,5],
  ),
  caption: [Распределение переменных по группам],
)

Параметры a и b передают исходные данные, а mask участвует в вычислении сравниваемых значений. Именованная маска SPECIAL\_MASK объявлена вне функции и в расчет Чепина для ее тела не входит.

$ Q = p + 2m + 3c + 0.5t = #p-count + 2 dot #m-count + 3 dot #c-count + 0.5 dot #t-count = #chapin. $

= Сравнение результатов

Для сравнения использована функция cube\_special\_only из того же файла. При одинаковых правилах подсчета для нее $V = #comparison-length log_2 #comparison-vocabulary approx #decimal(comparison-volume)$, $Z(G) = #comparison-complexity$ и $Q = #comparison-chapin$. У cube\_contains все три значения выше. Она выполняет больше операций, содержит две проверки и использует четыре управляющие переменные.

#heading(numbering: none)[ВЫВОДЫ]

Для функции cube\_contains получены объем Холстеда #decimal(volume), цикломатическая сложность #complexity и метрика Чепина #chapin. При двух проверках получаются три независимых пути. Основной вклад в метрику Чепина дают четыре переменные в условиях.

#pagebreak(weak: true)
#show: appendices
#appendix[Исходный код]

#figure(
  raw("#define ull unsigned long long
constexpr ull SPECIAL_MASK = 0xAAAAAAAAAAAAAAAA;
constexpr ull DEFAULT_MASK = 0x5555555555555555;

typedef struct Cube {
    int n;
    ull value;
} Cube;

ull cube_special_only(Cube cube) {
    return cube.value & SPECIAL_MASK;
}

ull cube_default_only(Cube cube) {
    return (cube.value & DEFAULT_MASK)
        & ((SPECIAL_MASK ^ cube_special_only(cube)) >> 1);
}", block: true, lang: "c"),
  caption: [Представление куба и выделение разрядов],
)

#figure(
  raw("bool cube_contains(Cube a, Cube b) {
    ull special_a = cube_special_only(a);
    ull special_b = cube_special_only(b);
    if ((special_a | special_b) != special_a)
        return false;

    ull mask = ((special_a ^ SPECIAL_MASK) >> 1);
    ull default_a = cube_default_only(a) & mask;
    ull default_b = cube_default_only(b) & mask;

    if ((default_a ^ default_b) != 0ull)
        return false;

    return true;
}", block: true, lang: "c"),
  caption: [Проверка покрытия одного куба другим],
)
