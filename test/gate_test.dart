import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memory_stack/data/scan.dart';
import 'package:memory_stack/data/store.dart';
import 'package:memory_stack/logic/gate.dart';
import 'package:memory_stack/logic/gate_tests.dart';

void main() {
  test('built-in probability test: valid cards on real subtopics, stable ids, keeps your schedule', () {
    final cards = gateTest('prob', const []);
    expect(cards.length, gateTestSize('prob'));
    expect(cards.every((c) => c.isValid && gateLookup(gateTopicOf(c.topic)!)?.section.id == 'prob'), isTrue);
    expect(cards.map((c) => c.id).toSet().length, cards.length);
    final mine = cards.first.review(correct: true, on: DateTime(2026, 1, 1));
    expect(gateTest('prob', [mine]).firstWhere((c) => c.id == mine.id).stage, mine.stage);
    expect(gateTest('no-such-section', const []), isEmpty);
  });

  test('every built-in test: valid cards, answer in range, topics in their own section', () {
    for (final st in gateStreams) {
      for (final s in st.sections) {
        for (final c in gateTest(s.id, const [])) {
          expect(c.isValid, isTrue, reason: c.question);
          expect(c.answer, inInclusiveRange(0, c.options.length - 1), reason: c.question);
          expect(gateLookup(gateTopicOf(c.topic)!)?.section.id, s.id, reason: c.question);
        }
      }
    }
    expect(gateTestSize('cs-os'), greaterThan(5));
  });

  test('syllabus ids are unique and tags round-trip', () {
    final ids = [for (final st in gateStreams) ...st.topics.map((t) => t.id).where((id) => !id.startsWith('ga-'))];
    expect(ids.toSet().length, ids.length);
    expect(gateStreamById('cs')!.topics.first.id, 'cs-logic');
    expect(gateLookup('cs-deadlock')!.section.id, 'cs-os');
    expect(gateStreamById(null), isNull);
    expect(gateTopicOf(gateTag('la-eigen')), 'la-eigen');
    expect(isGateCard('Percentages'), isFalse);
    expect(gateLookup('la-eigen')!.section.id, 'linalg');
  });

  test('the next subtopic is the first uncovered one in order', () {
    expect(nextGateTopic(gateStreams.first, {})!.id, 'prob-count');
    expect(nextGateTopic(gateStreams.first, {'prob-count'})!.id, 'prob-axioms');
    expect(sectionProgress(gateDa[2], {'calc-limits', 'calc-taylor'}), 0.5);
  });

  test('covering a subtopic is saved and can be undone', () async {
    final store = Store('u', db: FakeFirebaseFirestore());
    await store.setGateCovered('ml-pca', covered: true);
    expect((await store.data().first).stats.gateCovered, {'ml-pca'});
    await store.setGateCovered('ml-pca', covered: false);
    expect((await store.data().first).stats.gateCovered, isEmpty);
  });

  test('the AI is told which subtopic ids it may use and its pick is read back', () {
    expect(gatePrompt([(id: 'la-eigen', name: 'Eigen')]), contains('la-eigen: Eigen'));
    final q = parseScan(
      '{"questions":[{"question":"q","options":["a","b"],"answer":1,"explanation":"e","topic":"t","subtopic":"la-eigen"}]}',
    );
    expect(q.single.subtopic, 'la-eigen');
  });
}
