import UIKit
import SwiftUI

/// Main keyboard extension view controller. Hosts the SwiftUI keyboard UI
/// and bridges native text input (UITextDocumentProxy) with key taps.
final class KeyboardViewController: UIInputViewController {

    // MARK: - State
    private var currentLanguage: KeyboardLanguage = AppGroup.currentLanguage {
        didSet { rebuildKeyboard() }
    }
    private var isShifted = false
    private var isCapsLocked = false
    private var currentWord = ""
    private var currentAmharicBase: Character? = nil {
        didSet { rebuildKeyboard() }
    }

    // UI hosts
    private var hostingController: UIHostingController<AnyView>?
    private var suggestionHosting: UIHostingController<SuggestionBar>?

    // Layout containers
    private let container = UIView()
    private let fidelBarContainer = UIView()
    private let keyboardContainer = UIView()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupAppearance()
        buildLayout()
        observeSettings()
        currentLanguage = AppGroup.currentLanguage
    }

    private func setupAppearance() {
        view.backgroundColor = .systemBackground
        container.backgroundColor = .systemBackground
        applyTheme()
    }

    private func observeSettings() {
        NotificationCenter.default.addObserver(
            self, selector: #selector(themeDidChange),
            name: NSNotification.Name("FidelKeyboardThemeDidChange"), object: nil)
        NotificationCenter.default.addObserver(
            self, selector: #selector(languageDidChange),
            name: NSNotification.Name("FidelKeyboardLanguageDidChange"), object: nil)
    }

    @objc private func themeDidChange() { applyTheme() }
    @objc private func languageDidChange() {
        currentLanguage = AppGroup.currentLanguage
    }

    private func applyTheme() {
        switch KeyboardThemeManager.shared.theme {
        case .system: view.overrideUserInterfaceStyle = .unspecified
        case .light: view.overrideUserInterfaceStyle = .light
        case .dark: view.overrideUserInterfaceStyle = .dark
        }
        hostingController?.rootView = makeKeyboardRoot()
    }

    // MARK: - Layout
    private func buildLayout() {
        container.translatesAutoresizingMaskIntoConstraints = false
        fidelBarContainer.translatesAutoresizingMaskIntoConstraints = false
        keyboardContainer.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(container)
        container.addSubview(fidelBarContainer)
        container.addSubview(keyboardContainer)

        NSLayoutConstraint.activate([
            container.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            container.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            container.topAnchor.constraint(equalTo: view.topAnchor),
            container.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            fidelBarContainer.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            fidelBarContainer.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            fidelBarContainer.topAnchor.constraint(equalTo: container.topAnchor, constant: 8),

            keyboardContainer.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            keyboardContainer.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            keyboardContainer.topAnchor.constraint(equalTo: fidelBarContainer.bottomAnchor, constant: 8),
            keyboardContainer.bottomAnchor.constraint(equalTo: container.bottomAnchor),
        ])
        fidelBarContainer.heightAnchor.constraint(equalToConstant: 70).isActive = true

        rebuildKeyboard()
    }

    private func rebuildKeyboard() {
        hostingController?.view.removeFromSuperview()
        suggestionHosting?.view.removeFromSuperview()

        let hosting = UIHostingController(rootView: makeKeyboardRoot())
        hosting.view.translatesAutoresizingMaskIntoConstraints = false
        hosting.view.backgroundColor = .clear
        hostingController = hosting

        addChild(hosting)
        keyboardContainer.addSubview(hosting.view)
        hosting.didMove(toParent: self)

        NSLayoutConstraint.activate([
            hosting.view.leadingAnchor.constraint(equalTo: keyboardContainer.leadingAnchor),
            hosting.view.trailingAnchor.constraint(equalTo: keyboardContainer.trailingAnchor),
            hosting.view.topAnchor.constraint(equalTo: keyboardContainer.topAnchor),
            hosting.view.bottomAnchor.constraint(equalTo: keyboardContainer.bottomAnchor),
        ])

        buildSuggestionBar()
    }

    private func buildSuggestionBar() {
        let bar = SuggestionBar(onSuggestionSelected: { [weak self] word in
            self?.insertSuggestion(word)
        })
        let host = UIHostingController(rootView: bar)
        host.view.translatesAutoresizingMaskIntoConstraints = false
        host.view.backgroundColor = .clear
        suggestionHosting = host

        addChild(host)
        fidelBarContainer.addSubview(host.view)
        host.didMove(toParent: self)

        NSLayoutConstraint.activate([
            host.view.leadingAnchor.constraint(equalTo: fidelBarContainer.leadingAnchor),
            host.view.trailingAnchor.constraint(equalTo: fidelBarContainer.trailingAnchor),
            host.view.topAnchor.constraint(equalTo: fidelBarContainer.topAnchor),
            host.view.bottomAnchor.constraint(equalTo: fidelBarContainer.bottomAnchor),
        ])
    }

    @MainActor
    private func makeKeyboardRoot() -> AnyView {
        switch currentLanguage {
        case .amharic:
            return AnyView(AmharicKeyboardView(
                onKeyTap: { [weak self] key in self?.handleAmharicKey(key) },
                onLanguageToggle: { [weak self] in self?.toggleLanguage() },
                onModeChange: { [weak self] in self?.cycleMode() },
                isShifted: isShifted,
                currentBase: currentAmharicBase,
                onFidelSelect: { [weak self] char in self?.selectFidelCharacter(char) }
            ))
        case .english:
            return AnyView(EnglishKeyboardView(
                onKeyTap: { [weak self] key in self?.handleEnglishKey(key) },
                onLanguageToggle: { [weak self] in self?.toggleLanguage() },
                onModeChange: { [weak self] in self?.cycleMode() },
                isShifted: isShifted
            ))
        }
    }

    // MARK: - Actions
    private func toggleLanguage() {
        LanguageManager.shared.toggle()
        currentLanguage = LanguageManager.shared.current
        isShifted = false
    }

    private func cycleMode() {
        // Placeholder for future numbers/symbols/emoji mode cycling.
    }

    // MARK: - Amharic handling
    private func handleAmharicKey(_ key: KeyType) {
        switch key {
        case .character(let ch):
            handleAmharicCharacter(ch)
        case .backspace:
            textDocumentProxy.deleteBackward()
            currentAmharicBase = nil
            currentWord = ""
        case .space:
            insertTextSafe(" ")
            currentAmharicBase = nil
        case .returnKey:
            insertTextSafe("\n")
            currentAmharicBase = nil
        case .shift:
            toggleShift()
        default:
            break
        }
    }

    private func handleAmharicCharacter(_ ch: String) {
        guard let scalar = ch.unicodeScalars.first else { return }
        let base = Character(scalar)

        if let family = FidelDatabase.family(forBase: base) {
            currentAmharicBase = base
            insertTextSafe(family.forms.first?.character ?? ch)
            return
        }

        if let family = FidelDatabase.family(containing: base) {
            currentAmharicBase = family.baseGlyph
            insertTextSafe(ch)
            return
        }

        currentAmharicBase = nil
        insertTextSafe(ch)
    }

    /// Called when the user picks a character from the Fidel family selector.
    func selectFidelCharacter(_ character: Character) {
        insertTextSafe(String(character))
        if let base = currentAmharicBase {
            currentAmharicBase = base
        }
    }

    private func toggleShift() {
        isShifted.toggle()
        rebuildKeyboard()
    }

    // MARK: - English handling
    private func handleEnglishKey(_ key: KeyType) {
        switch key {
        case .character(let ch):
            handleEnglishCharacter(ch)
        case .backspace:
            textDocumentProxy.deleteBackward()
            currentAmharicBase = nil
            currentWord = ""
        case .space:
            insertTextSafe(" ")
            currentAmharicBase = nil
        case .returnKey:
            insertTextSafe("\n")
            currentAmharicBase = nil
        case .shift:
            toggleShift()
        default:
            break
        }
    }

    private func handleEnglishCharacter(_ ch: String) {
        let finalChar = (isShifted || isCapsLocked) ? ch.uppercased() : ch.lowercased()
        if isShifted { isShifted = false }
        isCapsLocked = false
        insertTextSafe(finalChar)
        rebuildKeyboard()
        currentAmharicBase = nil
    }

    // MARK: - Text proxy helpers
    private func insertTextSafe(_ text: String) {
        guard !text.isEmpty else { return }
        textDocumentProxy.insertText(text)
        // Accumulate characters into the current word; record at word boundaries.
        let scalars = text.unicodeScalars
        let isSeparator = scalars.allSatisfy { CharacterSet.whitespacesAndNewlines.contains($0) }
        if isSeparator {
            recordCurrentWord()
            currentWord = ""
        } else {
            currentWord += text
        }
    }

    private func recordCurrentWord() {
        let w = currentWord.trimmingCharacters(in: .whitespacesAndNewlines)
        guard w.count > 1 else { return } // ignore single characters
        SuggestionEngine.shared.record(w)
    }

    private func insertSuggestion(_ word: String) {
        let currentWord = currentWordBeforeCursor()
        if !currentWord.isEmpty {
            for _ in currentWord { textDocumentProxy.deleteBackward() }
        }
        insertTextSafe(word + " ")
        SuggestionEngine.shared.record(word)
    }

    private func currentWordBeforeCursor() -> String {
        guard let context = textDocumentProxy.documentContextBeforeInput else { return "" }
        let parts = context.components(separatedBy: CharacterSet.whitespacesAndNewlines)
        return parts.last ?? ""
    }
}
