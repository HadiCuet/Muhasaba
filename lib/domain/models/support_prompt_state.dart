/// Where the one-time support prompt stands. Persisted by name in `settings_kv`.
enum SupportPromptState {
  pending,
  snoozed,

  /// The user tapped "Don't ask again": no prompt and no Today card.
  never,
  done,

  /// The prompt has used all its asks; the Today card still shows.
  allAsked;

  static SupportPromptState parse(String? v) {
    for (final s in values) {
      if (s.name == v) return s;
    }
    return SupportPromptState.pending;
  }
}
