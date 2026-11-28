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
  // GATE CS: original questions in the style of recent papers (topics and patterns, not copied text).
  'cs-math': [
    (topic: 'cs-graphs', q: 'A simple undirected graph on 8 vertices is disconnected. What is the maximum number of edges it can have?', o: ['28', '21', '27', '20'], a: 1, why: 'Put 7 vertices in a complete graph and leave 1 isolated: C(7,2) = 21.'),
    (topic: 'cs-comb', q: 'In how many ways can 5 identical balls be placed in 3 identical bins (bins may be empty)?', o: ['5', '7', '21', '10'], a: 0, why: 'Partitions of 5 into at most 3 parts: 5, 4+1, 3+2, 3+1+1, 2+2+1 — five ways.'),
    (topic: 'cs-prob', q: 'Two fair coins are tossed. A = both heads, B = first is head, C = second is head. Which pair is independent?', o: ['A and B', 'B and C', 'A and C', 'No pair'], a: 1, why: 'P(B∩C) = 1/4 = P(B)·P(C). But P(A∩B) = 1/4 ≠ 1/4·1/2 = P(A)·P(B), and likewise for A and C.'),
    (topic: 'cs-linalg', q: 'A is the adjacency matrix of a simple undirected graph. The number of triangles in the graph equals', o: ['trace(A³)', 'trace(A³) / 2', 'trace(A³) / 3', 'trace(A³) / 6'], a: 3, why: 'trace(A³) counts closed walks of length 3; each triangle is counted 3 starting points × 2 directions = 6 times.'),
    (topic: 'cs-groups', q: 'In a group G, x² = e for every element x. Then G is', o: ['always abelian', 'never abelian', 'abelian only if |G| is prime', 'always cyclic'], a: 0, why: 'Every element is its own inverse, so xy = (xy)⁻¹ = y⁻¹x⁻¹ = yx.'),
    (topic: 'cs-calc', q: 'What is lim (x→0⁺) √x / (1 − e^(3√x))?', o: ['−1/3', '1/3', '−3', '0'], a: 0, why: 'Let t = √x. 1 − e^(3t) ≈ −3t, so the limit is t / (−3t) = −1/3.'),
    (topic: 'cs-logic', q: 'Which statement implies ∀x (P(x) → ∃y Q(x, y))?', o: ['∃x (P(x) ∧ ∃y Q(x, y))', '∀x ∀y Q(x, y)', '∃x P(x)', '∀x P(x)'], a: 1, why: 'If Q(x, y) holds for all x and y, then for every x some y satisfies Q, whatever P is. The others say nothing about every x.'),
  ],
  'cs-digital': [
    (topic: 'cs-numbers', q: '4-bit registers hold 2’s complement numbers. Which addition overflows?', o: ['0101 + 0100', '1100 + 0011', '1111 + 1110', '0011 + 0010'], a: 0, why: '5 + 4 = 9 exceeds the 4-bit range −8…7. The others are −4+3, −1−2 and 3+2, all in range.'),
    (topic: 'cs-numbers', q: 'A number is written 213 in base 4. What is it in base 5?', o: ['124', '213', '139', '104'], a: 0, why: '213₄ = 2·16 + 1·4 + 3 = 39 = 1·25 + 2·5 + 4 = 124₅.'),
    (topic: 'cs-circuits', q: 'A 2:1 multiplexer’s output is fed back to its input 0; input 1 is data and the select line is an enable. The circuit behaves as a', o: ['D flip-flop', 'D latch', 'T flip-flop', 'Half adder'], a: 1, why: 'Select = 1 passes data through (transparent); select = 0 holds the old output. Level-triggered storage is a latch.'),
    (topic: 'cs-boolean', q: 'F(X, Y, Z) = Σm(3, 5, 6, 7). Which expression equals F?', o: ['XY + YZ + XZ', 'X + Y + Z', 'XYZ', 'X ⊕ Y ⊕ Z'], a: 0, why: 'The minterms are exactly the inputs with at least two 1s: the majority function XY + YZ + XZ.'),
    (topic: 'cs-numbers', q: 'Which value does the IEEE-754 single-precision pattern 0x41200000 represent?', o: ['10.0', '12.0', '−10.0', '2.5'], a: 0, why: 'Sign 0, exponent 1000 0010 = 130 → 2³, mantissa 1.01₂ = 1.25. 1.25 × 8 = 10.'),
    (topic: 'cs-circuits', q: 'Four D flip-flops form a shift register; the complement of the last output is fed to the first input (Johnson counter). How many distinct states does it cycle through?', o: ['4', '8', '16', '15'], a: 1, why: 'An n-stage Johnson (twisted-ring) counter has 2n states: 2 × 4 = 8.'),
  ],
  'cs-coa': [
    (topic: 'cs-io', q: 'Which method moves bulk data from disk to main memory with the highest throughput?', o: ['Polling', 'Interrupt-driven I/O', 'DMA', 'Programmed I/O'], a: 2, why: 'DMA transfers whole blocks without the CPU touching every word.'),
    (topic: 'cs-pipeline', q: 'A 3-stage pipeline has stage delays 10, 25 and 15 ns and no hazards. How long do 50 instructions take?', o: ['1300 ns', '2500 ns', '1250 ns', '1275 ns'], a: 0, why: 'Cycle = slowest stage = 25 ns. Cycles = 3 + (50 − 1) = 52; 52 × 25 = 1300 ns.'),
    (topic: 'cs-memory', q: 'A 32 KB, 8-way set-associative cache has 64-byte blocks and 32-bit addresses. How many tag bits?', o: ['20', '17', '23', '14'], a: 0, why: '512 blocks / 8 = 64 sets → 6 index bits; offset 6 bits; tag = 32 − 6 − 6 = 20.'),
    (topic: 'cs-memory', q: 'Cache hit time is 5 ns, hit rate 0.9, miss penalty 50 ns. What is the average memory access time?', o: ['9.5 ns', '50 ns', '10 ns', '5.5 ns'], a: 2, why: 'AMAT = hit time + miss rate × penalty = 5 + 0.1 × 50 = 10 ns.'),
    (topic: 'cs-isa', q: 'A 32-bit instruction format must encode 60 opcodes and one of 64 registers. How many bits remain for an immediate in “ADD R1, #imm”?', o: ['16', '20', '22', '24'], a: 1, why: 'Opcode needs 6 bits (2⁶ ≥ 60), register 6 bits: 32 − 12 = 20.'),
    (topic: 'cs-pipeline', q: '30% of instructions are branches, each stalling 2 cycles (base CPI 1). A predictor removes the stall for 75% of branches. Speed-up (same clock)?', o: ['1.39', '1.60', '1.15', '1.25'], a: 0, why: 'Old CPI 1 + 0.3·2 = 1.6; new CPI 1 + 0.3·0.25·2 = 1.15; 1.6 / 1.15 ≈ 1.39.'),
  ],
  'cs-prog': [
    (topic: 'cs-c', q: 'int x = 1, z[2] = {10, 11}; int *p = &x; *p = 5; *(&z[0] + 1) += 4; printf("%d %d %d", x, z[0], z[1]); prints', o: ['1 10 11', '5 14 11', '1 10 15', '5 10 15'], a: 3, why: '*p = 5 changes x. &z[0] + 1 is &z[1], so z[1] becomes 15.'),
    (topic: 'cs-c', q: 'int f() { static int x = 2; x++; return x; }  main: a = f(); b = f() + a; printf("%d", a + b); prints', o: ['10', '9', '8', '12'], a: 0, why: 'static keeps its value: a = 3, second call returns 4 so b = 7; a + b = 10.'),
    (topic: 'cs-ds', q: 'The best algorithm to reverse a singly linked list using O(1) extra space takes, in the worst case,', o: ['Θ(log n)', 'Θ(n)', 'Θ(n log n)', 'It cannot be done in O(1) space'], a: 1, why: 'One pass with three pointers (prev, cur, next) flips every link: Θ(n).'),
    (topic: 'cs-trees', q: 'Stored in A[1..7], which sequence is a max-heap?', o: ['30, 25, 20, 10, 26, 15, 5', '30, 20, 25, 21, 15, 10, 5', '30, 20, 25, 10, 15, 22, 5', '30, 20, 25, 10, 15, 26, 5'], a: 2, why: 'Children of i are 2i and 2i+1. Only the third keeps every parent ≥ its children (25 ≥ 22, 5).'),
    (topic: 'cs-trees', q: 'A binary min-heap holds 40 keys. What is its height (edges on the longest root-to-leaf path)?', o: ['5', '6', '4', '40'], a: 0, why: 'A heap is a complete tree: height = ⌊log₂ 40⌋ = 5.'),
    (topic: 'cs-ds', q: 'Push 1, 2, 3, 4, 5 onto an empty stack, then pop twice. What is on top?', o: ['3', '5', '2', '4'], a: 0, why: 'Pops remove 5 and 4, leaving 3 on top.'),
  ],
  'cs-algo': [
    (topic: 'cs-complexity', q: 'T(n) = 2T(n/2) + n solves to', o: ['Θ(n)', 'Θ(n log n)', 'Θ(n²)', 'Θ(log n)'], a: 1, why: 'Master theorem case 2: n^(log₂2) = n matches f(n), giving Θ(n log n).'),
    (topic: 'cs-complexity', q: 'Bubble sort runs on 20 distinct numbers in descending order. How many swaps does it make?', o: ['190', '200', '380', '20'], a: 0, why: 'Every pair is an inversion: C(20,2) = 190 swaps.'),
    (topic: 'cs-design', q: 'Keys are chosen by an adversary trying to cause collisions. Which hashing strategy best defends against this?', o: ['h(k) = k mod m', 'Multiplication method with a fixed A', 'Universal hashing', 'Division method with m prime'], a: 2, why: 'Picking the hash function at random from a universal family means no fixed key set is bad in expectation.'),
    (topic: 'cs-graphalgo', q: 'How many spanning trees does the complete graph K₄ have?', o: ['12', '16', '24', '4'], a: 1, why: 'Cayley’s formula: nⁿ⁻² = 4² = 16.'),
    (topic: 'cs-graphalgo', q: 'All edge weights of a connected graph are distinct. Which is always true?', o: ['The lightest edge crossing any cut is in every MST', 'The heaviest edge of the graph is never in an MST', 'The graph can have several MSTs', 'The third-lightest edge is always in the MST'], a: 0, why: 'Cut property. The heaviest edge can be a bridge, and distinct weights force a unique MST.'),
    (topic: 'cs-complexity', q: 'T(n) = 2T(n − 1) + 2ⁿ, T(0) = 1. Then T(n) is', o: ['Θ(n·2ⁿ)', 'Θ(2ⁿ)', 'Θ(n²·2ⁿ)', 'Θ(4ⁿ)'], a: 0, why: 'Divide by 2ⁿ: S(n) = S(n − 1) + 1, so S(n) ≈ n and T(n) = Θ(n·2ⁿ).'),
  ],
  'cs-toc': [
    (topic: 'cs-regular', q: 'Minimum number of states in a DFA over {0, 1} accepting strings with no two consecutive 1s?', o: ['3', '2', '4', '5'], a: 0, why: 'States: last symbol not 1, last symbol 1, and a dead state after seeing 11.'),
    (topic: 'cs-cfg', q: 'Which language is NOT context-free?', o: ['{aⁿbⁿ}', '{aᵐbⁿcᵐ⁺ⁿ}', '{wwᴿ}', '{aⁿbⁿcⁿ}'], a: 3, why: 'aⁿbⁿcⁿ needs two independent comparisons; the pumping lemma for CFLs rules it out.'),
    (topic: 'cs-turing', q: 'Which problem is undecidable?', o: ['Is L(M) regular, for a Turing machine M?', 'Is L(D) empty, for a DFA D?', 'Does a CFG generate any string?', 'Does M run more than 100 steps on the empty input?'], a: 0, why: 'Regularity of a TM’s language is a non-trivial semantic property (Rice’s theorem). The others can be checked mechanically.'),
    (topic: 'cs-pumping', q: 'Which statement is FALSE?', o: ['Regular ∩ regular is regular', 'CFL ∩ CFL is always a CFL', 'Recursive ∩ recursive is recursive', 'RE ∩ RE is RE'], a: 1, why: '{aⁿbⁿcᵐ} ∩ {aᵐbⁿcⁿ} = {aⁿbⁿcⁿ}, which is not context-free.'),
    (topic: 'cs-regular', q: 'L is accepted by an NFA with n states. Which is always true?', o: ['Its minimal DFA has exactly 2ⁿ states', 'Its minimal DFA has more than n states', 'Some DFA with at most 2ⁿ states accepts L', 'No DFA for L has fewer than n states'], a: 2, why: 'Subset construction gives at most 2ⁿ states. The minimal DFA can be much smaller.'),
    (topic: 'cs-turing', q: 'L and its complement are both recursively enumerable. Then L is', o: ['recursive', 'context-free', 'regular', 'not decidable'], a: 0, why: 'Run both recognisers in parallel; one must halt, so L is decidable.'),
  ],
  'cs-compiler': [
    (topic: 'cs-lexparse', q: 'Which of these is a bottom-up parser?', o: ['LL(1)', 'Recursive descent', 'Predictive parser', 'LR(1)'], a: 3, why: 'LR parsers shift and reduce from the leaves up; the rest are top-down.'),
    (topic: 'cs-lexparse', q: 'Which statement is TRUE?', o: ['LL(1) parsers backtrack', 'An LL(1) grammar has no left recursion', 'LL(1) is more powerful than LALR(1)', 'Every unambiguous grammar is LL(1)'], a: 1, why: 'Left recursion makes a predictive parser loop forever, so LL(1) grammars cannot have it.'),
    (topic: 'cs-optimize', q: 'Which optimisation relies on live-variable analysis?', o: ['Register allocation', 'Constant folding', 'Strength reduction', 'Loop unrolling'], a: 0, why: 'Two variables never live at the same time can share a register.'),
    (topic: 'cs-sdt', q: 'An S-attributed definition uses', o: ['only inherited attributes', 'both kinds freely', 'only synthesized attributes', 'no attributes'], a: 2, why: 'S-attributed = every attribute is synthesized, so it evaluates bottom-up during LR parsing.'),
    (topic: 'cs-icg', q: 'Which instruction is NOT a leader of a basic block?', o: ['The first instruction', 'The target of a jump', 'The instruction right after a jump', 'The instruction right before a conditional jump'], a: 3, why: 'Leaders: first instruction, any jump target, and any instruction following a jump.'),
    (topic: 'cs-lexparse', q: 'char *s = "Hello;   (the string is never closed). Which phase reports the error?', o: ['Lexical analysis', 'Syntax analysis', 'Semantic analysis', 'Run time'], a: 0, why: 'The lexer cannot form a string-literal token without the closing quote.'),
  ],
  'cs-os': [
    (topic: 'cs-sync', q: 'X = 10. Five threads run X = X + 1 and three run X = X − 1, each inside wait(s)/signal(s) with s a binary semaphore set to 1. Final X?', o: ['12', '7', '15', '8'], a: 0, why: 'The semaphore gives mutual exclusion, so no update is lost: 10 + 5 − 3 = 12.'),
    (topic: 'cs-deadlock', q: '4 processes each need at most 3 instances of a resource. Minimum instances that guarantee no deadlock?', o: ['8', '9', '12', '10'], a: 1, why: 'Worst case each holds 2 (= 8) waiting for one more; one extra instance lets someone finish: 4·2 + 1 = 9.'),
    (topic: 'cs-vm', q: '3 frames, LRU, reference string 1 2 3 4 1 2 5 1 2 3 4 5. How many page faults?', o: ['10', '9', '8', '12'], a: 0, why: 'Faults on 1 2 3 4 1 2 5, hits on 1 2, then faults on 3 4 5: 10.'),
    (topic: 'cs-vm', q: '48-bit virtual addresses, 4 KB pages, 8-byte page-table entries, each table fits in one page. How many levels?', o: ['4', '3', '5', '6'], a: 0, why: '512 entries per page → 9 bits per level. 48 − 12 offset = 36 bits; 36 / 9 = 4.'),
    (topic: 'cs-process', q: 'A program calls fork() three times in a row, then printf("hi") once. How many times is "hi" printed?', o: ['8', '3', '7', '6'], a: 0, why: 'Each fork doubles the processes: 2³ = 8, each prints once.'),
    (topic: 'cs-sched', q: 'Which scheduling algorithm can starve a process?', o: ['FCFS', 'Round robin', 'Shortest job first', 'None of these'], a: 2, why: 'A long job can wait forever while shorter ones keep arriving.'),
    (topic: 'cs-process', q: 'On a switch between two threads of the SAME process, which need NOT be saved?', o: ['Page table base register', 'Program counter', 'Stack pointer', 'General-purpose registers'], a: 0, why: 'Threads share the address space, so the page table stays the same.'),
  ],
  'cs-db': [
    (topic: 'cs-integrity', q: 'R(A, B, C, D, E) with AB → C, BC → D, C → E. How many superkeys?', o: ['8', '4', '16', '7'], a: 0, why: 'A and B never appear on a right side, and AB⁺ is everything, so AB is the only key. Any superset: 2³ = 8.'),
    (topic: 'cs-integrity', q: 'Which statement is always TRUE?', o: ['BCNF decomposition preserves all dependencies', 'A relation with only two attributes is in BCNF', 'Every relation has a non-prime attribute', 'If all attributes are prime, the relation is in BCNF'], a: 1, why: 'With two attributes every non-trivial FD has a key on its left. The others have counterexamples.'),
    (topic: 'cs-ra', q: 'Student(gender, marks) has rows (F,70), (F,80), (M,82), (F,65), (M,62). How many rows does SELECT * … WHERE gender = \'F\' AND marks > 65 return?', o: ['2', '3', '4', '1'], a: 0, why: 'Only (F,70) and (F,80); 65 is not greater than 65.'),
    (topic: 'cs-index', q: 'In a B+ tree, the at-least-half-full rule is relaxed for', o: ['only the root', 'all leaves', 'all internal nodes', 'only the leftmost leaf'], a: 0, why: 'The root may hold as few as one key (two children).'),
    (topic: 'cs-txn', q: 'Schedule: R1(X) W1(Y) R2(Y) R3(X), then T1 aborts. Which transactions must also roll back?', o: ['None', 'Only T2', 'Only T3', 'T2 and T3'], a: 1, why: 'T2 read Y written by uncommitted T1 (a dirty read); T3 read only X, which T1 never wrote.'),
    (topic: 'cs-integrity', q: 'R(A, B, C, D) has exactly two candidate keys, {A, B} and {A, C}. How many superkeys?', o: ['6', '8', '4', '7'], a: 0, why: 'Supersets of AB: 4, of AC: 4, of both (ABC…): 2. 4 + 4 − 2 = 6.'),
  ],
  'cs-cn': [
    (topic: 'cs-ip', q: 'Routes: 10.1.0.0/16 → if1, 10.1.64.0/19 → if2, 10.1.68.0/24 → if3, 10.1.68.64/27 → if4. Packet for 10.1.68.100 goes to', o: ['if1', 'if2', 'if3', 'if4'], a: 2, why: '/27 covers .64–.95 only. The longest prefix that matches .100 is the /24.'),
    (topic: 'cs-transport', q: 'In TCP’s three-way handshake, the second segment has', o: ['SYN = 1, ACK = 0', 'SYN = 1, ACK = 1', 'SYN = 0, ACK = 1', 'FIN = 1, ACK = 1'], a: 1, why: 'The server both acknowledges the client’s SYN and sends its own SYN.'),
    (topic: 'cs-app', q: 'Iterative DNS lookup of www.exam.org.in with every cache empty. How many query–response pairs?', o: ['4', '3', '5', '2'], a: 0, why: 'Root → .in → org.in → exam.org.in, which returns the address of www.'),
    (topic: 'cs-transport', q: 'Stop-and-wait link utilisation is LOWEST with', o: ['a long link and a low data rate', 'a long link and a high data rate', 'a short link and a low data rate', 'a short link and a high data rate'], a: 1, why: 'Utilisation = Tt / (Tt + 2Tp). A high rate shrinks Tt and a long link grows Tp.'),
    (topic: 'cs-ip', q: 'A 1420-byte IP datagram (20-byte header) crosses a link with MTU 620 bytes. How many fragments?', o: ['3', '2', '4', '5'], a: 0, why: 'Payload per fragment ≤ 600 and a multiple of 8 → 600. 1400 bytes = 600 + 600 + 200.'),
    (topic: 'cs-transport', q: 'Minimum TCP sequence-number bits so numbers do not wrap within a 60 s MSL on a 1 Gbps link?', o: ['32', '33', '34', '31'], a: 1, why: '60 s × 125 MB/s = 7.5 × 10⁹ bytes. 2³² ≈ 4.3 × 10⁹ is too small; 2³³ ≈ 8.6 × 10⁹ is enough.'),
    (topic: 'cs-layers', q: 'Which OSI layer is responsible for routing packets between networks?', o: ['Network', 'Transport', 'Data link', 'Application'], a: 0, why: 'The network layer (IP) picks paths across networks; data link handles framing on one hop.'),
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
