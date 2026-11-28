import 'package:flutter/painting.dart';

/// GATE syllabi as journeys: each stream (DA, CS) has sections in study order, each with its subtopics.
/// Questions for a subtopic are aptitude-style cards tagged `gate:<subtopic id>`. Subtopic ids are unique
/// across streams, except General Aptitude, which both streams share (and so share its progress).

typedef GateTopic = ({String id, String name});

class GateSection {
  const GateSection(this.id, this.name, this.color, this.topics);
  final String id;
  final String name;
  final Color color;
  final List<GateTopic> topics;
}

class GateStream {
  const GateStream(this.id, this.short, this.name, this.blurb, this.sections);
  final String id;
  final String short; // DA, CS
  final String name;
  final String blurb;
  final List<GateSection> sections;

  List<GateTopic> get topics => [for (final s in sections) ...s.topics];
}

const _ga = GateSection('ga', 'General Aptitude', Color(0xFF64748B), [
  (id: 'ga-verbal', name: 'Verbal ability'),
  (id: 'ga-quant', name: 'Quantitative aptitude'),
  (id: 'ga-reasoning', name: 'Analytical reasoning'),
  (id: 'ga-spatial', name: 'Spatial aptitude'),
]);

const gateDa = [
  GateSection('prob', 'Probability & Statistics', Color(0xFF6C4EF5), [
    (id: 'prob-count', name: 'Counting: permutations & combinations'),
    (id: 'prob-axioms', name: 'Axioms, sample space, events'),
    (id: 'prob-cond', name: 'Conditional & joint probability, Bayes'),
    (id: 'prob-desc', name: 'Mean, median, mode, std dev, correlation'),
    (id: 'prob-rv', name: 'Random variables, expectation, variance'),
    (id: 'prob-discrete', name: 'Discrete distributions: uniform, Bernoulli, binomial'),
    (id: 'prob-continuous', name: 'Continuous: exponential, Poisson, normal, t, chi²'),
    (id: 'prob-clt', name: 'CDF, conditional PDF, central limit theorem'),
    (id: 'prob-tests', name: 'Confidence intervals, z, t, chi² tests'),
  ]),
  GateSection('linalg', 'Linear Algebra', Color(0xFF0EA5E9), [
    (id: 'la-spaces', name: 'Vector spaces, subspaces, independence'),
    (id: 'la-matrices', name: 'Projection, orthogonal, idempotent matrices'),
    (id: 'la-quadratic', name: 'Partition matrices, quadratic forms'),
    (id: 'la-systems', name: 'Linear systems, Gaussian elimination'),
    (id: 'la-eigen', name: 'Eigenvalues & eigenvectors'),
    (id: 'la-rank', name: 'Determinant, rank, nullity, projections'),
    (id: 'la-decomp', name: 'LU decomposition, SVD'),
  ]),
  GateSection('calc', 'Calculus & Optimization', Color(0xFF10B981), [
    (id: 'calc-limits', name: 'Limits, continuity, differentiability'),
    (id: 'calc-taylor', name: 'Taylor series'),
    (id: 'calc-extrema', name: 'Maxima & minima'),
    (id: 'calc-opt', name: 'Single-variable optimization'),
  ]),
  GateSection('prog', 'Programming, DS & Algorithms', Color(0xFFF59E0B), [
    (id: 'pg-python', name: 'Programming in Python'),
    (id: 'pg-ds', name: 'Stacks, queues, linked lists, trees, hash tables'),
    (id: 'pg-search', name: 'Linear & binary search'),
    (id: 'pg-sort', name: 'Selection, bubble, insertion sort'),
    (id: 'pg-dc', name: 'Divide & conquer: mergesort, quicksort'),
    (id: 'pg-graphs', name: 'Graph theory, traversals, shortest paths'),
  ]),
  GateSection('db', 'Databases & Warehousing', Color(0xFFEC4899), [
    (id: 'db-er', name: 'ER model, relational model'),
    (id: 'db-algebra', name: 'Relational algebra, tuple calculus'),
    (id: 'db-sql', name: 'SQL, integrity constraints'),
    (id: 'db-normal', name: 'Normal forms'),
    (id: 'db-files', name: 'File organization, indexing'),
    (id: 'db-transform', name: 'Data types, normalization, discretization, sampling, compression'),
    (id: 'db-warehouse', name: 'Warehouse schemas, concept hierarchies, measures'),
  ]),
  GateSection('ml', 'Machine Learning', Color(0xFFEF4444), [
    (id: 'ml-regression', name: 'Linear, multiple & ridge regression'),
    (id: 'ml-logistic', name: 'Logistic regression, kNN, naive Bayes'),
    (id: 'ml-lda-svm', name: 'LDA, support vector machines'),
    (id: 'ml-trees', name: 'Decision trees'),
    (id: 'ml-bias', name: 'Bias-variance, cross-validation (LOO, k-fold)'),
    (id: 'ml-nn', name: 'MLP, feed-forward neural networks'),
    (id: 'ml-cluster', name: 'k-means, k-medoid, hierarchical clustering'),
    (id: 'ml-pca', name: 'Dimensionality reduction, PCA'),
  ]),
  GateSection('ai', 'Artificial Intelligence', Color(0xFF8B5CF6), [
    (id: 'ai-search', name: 'Search: uninformed, informed, adversarial'),
    (id: 'ai-logic', name: 'Propositional & predicate logic'),
    (id: 'ai-uncertainty', name: 'Conditional independence, variable elimination'),
    (id: 'ai-sampling', name: 'Approximate inference by sampling'),
  ]),
  _ga,
];

/// GATE Computer Science & IT (CS) syllabus.
const gateCs = [
  GateSection('cs-math', 'Engineering Mathematics', Color(0xFF6C4EF5), [
    (id: 'cs-logic', name: 'Propositional & first-order logic'),
    (id: 'cs-sets', name: 'Sets, relations, functions, partial orders, lattices'),
    (id: 'cs-groups', name: 'Monoids, groups'),
    (id: 'cs-graphs', name: 'Graphs: connectivity, matching, colouring'),
    (id: 'cs-comb', name: 'Combinatorics: counting, recurrences, generating functions'),
    (id: 'cs-linalg', name: 'Matrices, determinants, linear systems, eigenvalues, LU'),
    (id: 'cs-calc', name: 'Limits, continuity, maxima & minima, mean value theorem, integration'),
    (id: 'cs-prob', name: 'Probability, random variables, distributions, Bayes'),
  ]),
  GateSection('cs-digital', 'Digital Logic', Color(0xFF0EA5E9), [
    (id: 'cs-boolean', name: 'Boolean algebra, minimization'),
    (id: 'cs-circuits', name: 'Combinational & sequential circuits'),
    (id: 'cs-numbers', name: 'Number representation, fixed & floating point'),
  ]),
  GateSection('cs-coa', 'Computer Organization & Architecture', Color(0xFF10B981), [
    (id: 'cs-isa', name: 'Machine instructions, addressing modes'),
    (id: 'cs-alu', name: 'ALU, data path, control unit'),
    (id: 'cs-pipeline', name: 'Instruction pipelining, hazards'),
    (id: 'cs-memory', name: 'Memory hierarchy: cache, main memory, secondary storage'),
    (id: 'cs-io', name: 'I/O interface: interrupt & DMA'),
  ]),
  GateSection('cs-prog', 'Programming & Data Structures', Color(0xFFF59E0B), [
    (id: 'cs-c', name: 'Programming in C, recursion'),
    (id: 'cs-ds', name: 'Arrays, stacks, queues, linked lists'),
    (id: 'cs-trees', name: 'Trees, binary search trees, binary heaps'),
    (id: 'cs-graphds', name: 'Graphs'),
  ]),
  GateSection('cs-algo', 'Algorithms', Color(0xFFEC4899), [
    (id: 'cs-complexity', name: 'Searching, sorting, hashing, asymptotic complexity'),
    (id: 'cs-design', name: 'Greedy, dynamic programming, divide & conquer'),
    (id: 'cs-graphalgo', name: 'Graph traversals, spanning trees, shortest paths'),
  ]),
  GateSection('cs-toc', 'Theory of Computation', Color(0xFFEF4444), [
    (id: 'cs-regular', name: 'Regular expressions, finite automata'),
    (id: 'cs-cfg', name: 'Context-free grammars, push-down automata'),
    (id: 'cs-pumping', name: 'Regular & context-free languages, pumping lemma'),
    (id: 'cs-turing', name: 'Turing machines, undecidability'),
  ]),
  GateSection('cs-compiler', 'Compiler Design', Color(0xFF8B5CF6), [
    (id: 'cs-lexparse', name: 'Lexical analysis, parsing'),
    (id: 'cs-sdt', name: 'Syntax-directed translation, runtime environments'),
    (id: 'cs-icg', name: 'Intermediate code generation'),
    (id: 'cs-optimize', name: 'Local optimization, data flow analyses'),
  ]),
  GateSection('cs-os', 'Operating System', Color(0xFF14B8A6), [
    (id: 'cs-process', name: 'System calls, processes, threads, IPC'),
    (id: 'cs-sync', name: 'Concurrency & synchronization'),
    (id: 'cs-deadlock', name: 'Deadlock'),
    (id: 'cs-sched', name: 'CPU & I/O scheduling'),
    (id: 'cs-vm', name: 'Memory management, virtual memory'),
    (id: 'cs-fs', name: 'File systems'),
  ]),
  GateSection('cs-db', 'Databases', Color(0xFFF97316), [
    (id: 'cs-er', name: 'ER model, relational model'),
    (id: 'cs-ra', name: 'Relational algebra, tuple calculus, SQL'),
    (id: 'cs-integrity', name: 'Integrity constraints, normal forms'),
    (id: 'cs-index', name: 'File organization, indexing (B, B+ trees)'),
    (id: 'cs-txn', name: 'Transactions & concurrency control'),
  ]),
  GateSection('cs-cn', 'Computer Networks', Color(0xFF3B82F6), [
    (id: 'cs-layers', name: 'OSI & TCP/IP layering, switching'),
    (id: 'cs-datalink', name: 'Data link layer: framing, error detection, MAC, Ethernet'),
    (id: 'cs-routing', name: 'Routing: shortest path, flooding, distance vector, link state'),
    (id: 'cs-ip', name: 'IPv4, CIDR, fragmentation, ARP, DHCP, ICMP, NAT'),
    (id: 'cs-transport', name: 'Transport: flow control, congestion control, UDP, TCP, sockets'),
    (id: 'cs-app', name: 'Application layer: DNS, SMTP, HTTP, FTP, email'),
  ]),
  _ga,
];

const gateStreams = [
  GateStream('da', 'DA', 'Data Science & Artificial Intelligence', 'Probability, linear algebra, ML, AI, databases', gateDa),
  GateStream('cs', 'CS', 'Computer Science & IT', 'Maths, algorithms, OS, networks, DBMS, TOC, compilers', gateCs),
];

GateStream? gateStreamById(String? id) => gateStreams.where((s) => s.id == id).firstOrNull;

const _prefix = 'gate:';

/// The card topic for a GATE subtopic, and back.
String gateTag(String topicId) => '$_prefix$topicId';
String? gateTopicOf(String cardTopic) => cardTopic.startsWith(_prefix) ? cardTopic.substring(_prefix.length) : null;
bool isGateCard(String cardTopic) => cardTopic.startsWith(_prefix);

final _byId = {
  for (final st in gateStreams)
    for (final s in st.sections)
      for (final t in s.topics) t.id: (section: s, topic: t),
};

({GateSection section, GateTopic topic})? gateLookup(String topicId) => _byId[topicId];

/// Share of [section]'s subtopics in [covered], 0..1.
double sectionProgress(GateSection section, Set<String> covered) =>
    section.topics.where((t) => covered.contains(t.id)).length / section.topics.length;

/// The subtopic of [stream] to study next: the first uncovered one in syllabus order, or null when all are covered.
GateTopic? nextGateTopic(GateStream stream, Set<String> covered) => stream.topics.where((t) => !covered.contains(t.id)).firstOrNull;
