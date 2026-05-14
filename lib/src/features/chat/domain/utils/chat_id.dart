String buildDeterministicChatId(String uidA, String uidB) {
  final List<String> ids = <String>[uidA, uidB]..sort((String a, String b) => a.compareTo(b));
  return ids.join('_');
}
