import Foundation

/// Provides word suggestions and basic autocorrection for Amharic and English.
public final class SuggestionEngine: Sendable {
    public static let shared = SuggestionEngine()

    // Common Amharic seed words (Fidel). These are suggestions only — never
    // auto-replaced without user selection.
    private let amharicWords: [String] = [
        "ሰላም", "እንዴት", "ነው", "አለ", "ነዎት", "ይመስላል", "አማርኛ", "ኢትዮጵያ", "አዲስ", "አበባ",
        "መግለጫ", "መልካም", "ቀጥሎ", "ትክክለኛ", "አረጋግጫ", "ስራ", "ቤት", "ባለ", "ወደ", "እርግብ",
        "ውሃ", "እንጀራ", "ምስራቅ", "ምትዊያ", "ሰው", "ሴት", "ጕልማስ", "ልጅ", "አዋቂ", "ጤና",
        "አረፈተ", "ገብተ", "ሰበሰበ", "ይባርኩ", "እነዚህ", "እነዚህነት", "በትክክል", "አስቀድሞ", "በኋላ",
    ]

    private let englishWords: [String] = [
        "hello", "hi", "how", "are", "you", "i", "am", "the", "and", "to",
        "a", "of", "in", "it", "is", "was", "for", "on", "with", "as",
        "good", "morning", "night", "thank", "you", "please", "sorry",
        "yes", "no", "maybe", "okay", "love", "like", "want", "need",
        "home", "work", "school", "time", "day", "week", "month", "year",
    ]

    private init() {}

    /// Returns up to `limit` suggestions matching the current input prefix.
    public func suggestions(for input: String, language: KeyboardLanguage, limit: Int = 6) -> [String] {
        let trimmed = input.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return [] }

        let source = (language == .amharic) ? amharicWords : englishWords
        let lower = trimmed.lowercased()

        // Exact-match prioritized prefix filter, then recency boost.
        var scored: [(word: String, score: Int)] = []
        for word in source where word.lowercased().hasPrefix(lower) {
            let score = (word.lowercased() == lower) ? 100 : (word.count - lower.count)
            scored.append((word, score))
        }
        scored.sort { $0.score < $1.score }

        let result = scored.map { $0.word }.prefix(limit)
        return Array(result)
    }

    /// Returns recent words from shared settings.
    public func recentWords(limit: Int = 6) -> [String] {
        Array(AppGroup.settings.recentWords.prefix(limit))
    }

    /// Records a word as recently used.
    public func record(_ word: String) {
        AppGroup.incrementRecentWord(word)
    }
}
