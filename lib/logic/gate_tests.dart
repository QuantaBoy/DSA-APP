import 'dart:math';

import 'gate.dart';
import 'models.dart';

/// Built-in practice for GATE DA: outside resources per section and ready-made MCQ tests.
/// Test questions are written for this app (not copied from any paper site). Answering one files it
/// in your stack under its subtopic, so it comes back on the usual review schedule.

typedef GateResource = ({String name, String url});

/// Shown on every section page: these sites cover the whole GATE DA syllabus.
const gateResources = <GateResource>[
  (name: 'PracticePaper: GATE previous papers & mock tests', url: 'https://practicepaper.in/'),
];

typedef _Mcq = ({String topic, String q, List<String> o, int a, String why});

const _tests = <String, List<_Mcq>>{
  'prob': [
    (
      topic: 'prob-count',
      q: 'How many distinct arrangements are there of the letters of LEVEL?',
      o: ['30', '60', '120', '20'],
      a: 0,
      why: '5 letters with L twice and E twice: 5! / (2! · 2!) = 120 / 4 = 30.',
    ),
    (
      topic: 'prob-count',
      q: 'In how many ways can a committee of 3 be chosen from 7 people?',
      o: ['210', '21', '35', '42'],
      a: 2,
      why: 'Order does not matter: C(7,3) = 7·6·5 / 3! = 35.',
    ),
    (
      topic: 'prob-axioms',
      q: 'P(A) = 0.5, P(B) = 0.4 and P(A ∩ B) = 0.2. What is P(A ∪ B)?',
      o: ['0.9', '0.7', '0.5', '0.2'],
      a: 1,
      why: 'P(A ∪ B) = P(A) + P(B) − P(A ∩ B) = 0.5 + 0.4 − 0.2 = 0.7.',
    ),
    (
      topic: 'prob-axioms',
      q: 'A and B are mutually exclusive with P(A) = 0.3 and P(B) = 0.5. What is the probability that neither occurs?',
      o: ['0.35', '0.8', '0.15', '0.2'],
      a: 3,
      why: 'Mutually exclusive, so P(A ∪ B) = 0.3 + 0.5 = 0.8. Neither = 1 − 0.8 = 0.2.',
    ),
    (
      topic: 'prob-cond',
      q: 'Two fair dice are rolled. Given that the first die shows an even number, what is the probability that the sum is 8?',
      o: ['1/6', '5/36', '1/3', '1/12'],
      a: 0,
      why: '18 equally likely outcomes have an even first die. Sum 8 among them: (2,6), (4,4), (6,2), so 3/18 = 1/6.',
    ),
    (
      topic: 'prob-cond',
      q: 'A disease affects 1% of people. A test detects it 90% of the time and gives a false positive 10% of the time. '
          'A person tests positive. Roughly what is the probability they have the disease?',
      o: ['0.90', '0.50', '0.083', '0.01'],
      a: 2,
      why: 'Bayes: P(D|+) = 0.9·0.01 / (0.9·0.01 + 0.1·0.99) = 0.009 / 0.108 ≈ 0.083.',
    ),
    (
      topic: 'prob-cond',
      q: 'P(A) = 0.4, P(B) = 0.5 and P(A ∩ B) = 0.2. Which is true?',
      o: ['A and B are independent', 'A and B are mutually exclusive', 'P(A | B) = 0.5', 'P(B | A) = 0.4'],
      a: 0,
      why: 'P(A)·P(B) = 0.2 = P(A ∩ B), so they are independent; then P(A | B) = 0.4 and P(B | A) = 0.5.',
    ),
    (
      topic: 'prob-desc',
      q: 'What is the (population) standard deviation of 2, 4, 4, 4, 5, 5, 7, 9?',
      o: ['4', '2', '√2', '5'],
      a: 1,
      why: 'Mean = 40/8 = 5. Squared deviations: 9,1,1,1,0,0,4,16 sum to 32; variance = 32/8 = 4; SD = 2.',
    ),
    (
      topic: 'prob-desc',
      q: 'What is the median of 3, 1, 7, 5, 9, 11?',
      o: ['5', '7', '6', '36'],
      a: 2,
      why: 'Sorted: 1, 3, 5, 7, 9, 11. Even count, so the median is (5 + 7) / 2 = 6.',
    ),
    (
      topic: 'prob-desc',
      q: 'Y = −3X + 2 for every data point. What is the correlation coefficient between X and Y?',
      o: ['−3', '−1', '0', '1'],
      a: 1,
      why: 'An exact linear relation with negative slope gives correlation −1, whatever the slope size.',
    ),
    (
      topic: 'prob-rv',
      q: 'X is the outcome of one roll of a fair six-sided die. What is Var(X)?',
      o: ['35/12', '3.5', '91/6', '2.5'],
      a: 0,
      why: 'E[X] = 3.5, E[X²] = 91/6. Var = 91/6 − 12.25 = 35/12 ≈ 2.92.',
    ),
    (
      topic: 'prob-rv',
      q: 'Var(X) = 4. What is Var(2X + 3)?',
      o: ['11', '8', '19', '16'],
      a: 3,
      why: 'Var(aX + b) = a²·Var(X) = 4 · 4 = 16; the constant shift does not change spread.',
    ),
    (
      topic: 'prob-discrete',
      q: 'X ~ Binomial(n = 10, p = 0.3). What is Var(X)?',
      o: ['3', '2.1', '0.21', '7'],
      a: 1,
      why: 'Var = n·p·(1 − p) = 10 · 0.3 · 0.7 = 2.1 (the mean is 3).',
    ),
    (
      topic: 'prob-discrete',
      q: 'A fair coin is tossed 4 times. What is the probability of exactly 2 heads?',
      o: ['1/2', '1/4', '3/8', '1/16'],
      a: 2,
      why: 'C(4,2) · (1/2)⁴ = 6/16 = 3/8.',
    ),
    (
      topic: 'prob-discrete',
      q: 'X is uniform on {1, 2, …, n}. What is Var(X)?',
      o: ['(n² − 1) / 12', '(n + 1) / 2', 'n² / 12', '(n − 1)² / 12'],
      a: 0,
      why: 'E[X] = (n+1)/2, E[X²] = (n+1)(2n+1)/6, and the difference simplifies to (n² − 1)/12.',
    ),
    (
      topic: 'prob-continuous',
      q: 'X ~ Exponential with rate λ = 2. What is P(X > 1)?',
      o: ['e⁻¹', '1 − e⁻²', 'e⁻²', '1/2'],
      a: 2,
      why: 'For an exponential, P(X > x) = e^(−λx) = e^(−2).',
    ),
    (
      topic: 'prob-continuous',
      q: 'X is exponential. P(X > 5 | X > 3) equals which of these?',
      o: ['P(X > 5)', 'P(X > 2)', 'P(X > 8)', 'P(X > 3)'],
      a: 1,
      why: 'Memoryless property: P(X > s + t | X > s) = P(X > t), here t = 2.',
    ),
    (
      topic: 'prob-continuous',
      q: 'X ~ Poisson with mean 4. What is its variance?',
      o: ['2', '16', '4', '8'],
      a: 2,
      why: 'A Poisson distribution has mean = variance = λ = 4.',
    ),
    (
      topic: 'prob-continuous',
      q: 'X ~ N(μ = 50, σ = 10). Approximately what is P(X > 70)?',
      o: ['0.0228', '0.1587', '0.05', '0.0013'],
      a: 0,
      why: 'z = (70 − 50)/10 = 2, and P(Z > 2) ≈ 0.0228.',
    ),
    (
      topic: 'prob-continuous',
      q: 'What are the mean and variance of a chi-square distribution with 5 degrees of freedom?',
      o: ['5 and 5', '5 and 25', '10 and 5', '5 and 10'],
      a: 3,
      why: 'χ² with k degrees of freedom has mean k and variance 2k.',
    ),
    (
      topic: 'prob-clt',
      q: 'Samples of size 100 are drawn from a population with standard deviation 20. What is the standard error of the sample mean?',
      o: ['0.2', '2', '20', '200'],
      a: 1,
      why: 'SE = σ / √n = 20 / 10 = 2. By the CLT the sample mean is about normal with this spread.',
    ),
    (
      topic: 'prob-clt',
      q: 'X has CDF F(x) = x² on [0, 1]. What is P(X ≤ 0.5), and what is the PDF?',
      o: ['0.5, f(x) = 2x', '0.25, f(x) = x', '0.25, f(x) = 2x', '0.5, f(x) = x²'],
      a: 2,
      why: 'P(X ≤ 0.5) = F(0.5) = 0.25, and f(x) = F′(x) = 2x.',
    ),
    (
      topic: 'prob-tests',
      q: 'For a two-sided 95% confidence interval with known σ, which critical value is used?',
      o: ['1.645', '2.576', '1.96', '1.282'],
      a: 2,
      why: '2.5% in each tail of the standard normal leaves z = 1.96.',
    ),
    (
      topic: 'prob-tests',
      q: 'A one-sample t-test uses a sample of 16 with unknown σ. How many degrees of freedom does the t statistic have?',
      o: ['16', '15', '14', '4'],
      a: 1,
      why: 'One-sample t-test: df = n − 1 = 15.',
    ),
    (
      topic: 'prob-tests',
      q: 'H₀: μ = 50, known σ = 8, n = 64, sample mean 52. What is the z statistic?',
      o: ['0.25', '1', '2', '4'],
      a: 2,
      why: 'z = (52 − 50) / (8 / √64) = 2 / 1 = 2.',
    ),
  ],
};

/// Number of built-in test questions for a section (0 when it has no test yet).
int gateTestSize(String sectionId) => _tests[sectionId]?.length ?? 0;

/// The section's test in a random order. A question you already have in your stack comes back as that
/// card (keeping its schedule); the rest are fresh cards with stable ids, so answering never duplicates them.
List<AptCard> gateTest(String sectionId, List<AptCard> mine, {Random? rnd}) {
  final byId = {for (final c in mine) c.id: c};
  return [
    for (final (i, m) in (_tests[sectionId] ?? const <_Mcq>[]).indexed)
      byId['test-$sectionId-$i'] ??
          AptCard.fresh(
            id: 'test-$sectionId-$i',
            question: m.q,
            options: m.o,
            answer: m.a,
            explanation: m.why,
            topic: gateTag(m.topic),
          ),
  ]..shuffle(rnd);
}
