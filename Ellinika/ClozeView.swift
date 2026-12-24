import SwiftUI

// MARK: Lückentext: ein Wort des griechischen Ausdrucks fehlt und wird eingetippt
struct Cloze {
    let word: Word
    let before: String
    let answer: String
    let after: String

    /// Häufige Kleinwörter werden nur ausgelassen, wenn der Ausdruck sonst kein Wort hat.
    private static let minor: Set<String> = ["ο", "η", "το", "οι", "τα", "τον", "την", "τη", "της", "του", "των", "τους", "τις",
                                             "στο", "στη", "στην", "στον", "στα", "σε", "σ", "να", "θα", "και", "κι", "με", "για",
                                             "δεν", "μην", "μου", "σου", "μας", "σας", "ή", "ένα", "μια", "μία", "πιο", "πολύ"]
    private static let punctuation = CharacterSet(charactersIn: ",.;!?…·'’()«»")

    static func make(_ w: Word) -> Cloze? {
        let tokens = w.gr.split(separator: " ").map(String.init)
        // Kandidaten: Tokens mit mindestens zwei griechischen Buchstaben, Satzzeichen bleiben außerhalb der Lücke.
        var candidates: [(index: Int, core: String)] = []
        for (i, t) in tokens.enumerated() {
            let core = t.trimmingCharacters(in: punctuation)
            if core.unicodeScalars.filter({ isGreek($0) }).count >= 2 { candidates.append((i, core)) }
        }
        guard !candidates.isEmpty else { return nil }
        let content = candidates.filter { !minor.contains($0.core.lowercased()) }
        // Besteht der Ausdruck nur aus Kleinwörtern (z. B. „το Wi-Fi“), taugt er nicht als Lückentext.
        let pool = content.isEmpty ? (tokens.count == 1 ? candidates : []) : content
        let longest = pool.map(\.core.count).max() ?? 0
        guard let pick = pool.filter({ $0.core.count >= min(longest, 4) }).randomElement() else { return nil }

        let token = tokens[pick.index]
        let range = token.range(of: pick.core)!
        let lead = String(token[..<range.lowerBound]), trail = String(token[range.upperBound...])
        let head = tokens[..<pick.index].joined(separator: " "), tail = tokens[(pick.index + 1)...].joined(separator: " ")
        return Cloze(word: w, before: (head.isEmpty ? "" : head + " ") + lead,
                     answer: pick.core, after: trail + (tail.isEmpty ? "" : " " + tail))
    }

    private static func isGreek(_ u: Unicode.Scalar) -> Bool {
        (0x0370...0x03FF).contains(u.value) || (0x1F00...0x1FFF).contains(u.value)
    }

    enum Result { case right, accent, wrong }
    /// Groß-/Kleinschreibung und ς/σ zählen nie, fehlende oder falsche Akzente gelten als fast richtig.
    func check(_ input: String) -> Result {
        func norm(_ s: String) -> String {
            s.trimmingCharacters(in: .whitespacesAndNewlines.union(Cloze.punctuation)).lowercased().replacingOccurrences(of: "ς", with: "σ")
        }
        let a = norm(answer), b = norm(input)
        if a == b { return .right }
        let fold: (String) -> String = { $0.folding(options: [.diacriticInsensitive, .caseInsensitive], locale: nil) }
        return fold(a) == fold(b) ? .accent : .wrong
    }

    var hint: String {
        "Beginnt mit „\(answer.prefix(1))“, \(answer.count) Buchstaben"
    }
}

struct ClozeView: View {
    @Environment(Store.self) private var store
    @State private var items: [Cloze] = []
    @State private var i = 0
    @State private var score = 0
    @State private var input = ""
    @State private var result: Cloze.Result?
    @State private var showHint = false
    @FocusState private var focused: Bool

    var body: some View {
        @Bindable var store = store
        ScrollView {
            VStack(spacing: 16) {
                CategoryChips(selection: $store.category)
                if items.isEmpty {
                    Text("In dieser Kategorie gibt es keine Wörter für den Lückentext.").foregroundStyle(.secondary).padding()
                } else if i >= items.count {
                    finished
                } else {
                    task(items[i])
                }
                Text("Tipp: Füge unter Einstellungen → Allgemein → Tastatur → Tastaturen die griechische Tastatur hinzu und wechsle mit der Weltkugel-Taste. Akzente bekommst du mit der Taste ΄ vor dem Vokal.")
                    .font(.footnote).foregroundStyle(.secondary).padding(.horizontal)
            }
            .padding(.vertical, 8)
        }
        .scrollDismissesKeyboard(.interactively)
        .onAppear { if items.isEmpty { newRound() } }
        .onChange(of: store.category) { newRound() }
    }

    /// Bevorzugt Wörter, die schon in den Karteikarten vorkamen. Ganz neue Wörter füllen auf.
    private func newRound() {
        let pool = store.pool.shuffled()
        let seen = pool.filter { store.saved.cards[$0.id] != nil }
        let fresh = pool.filter { store.saved.cards[$0.id] == nil }
        items = Array((seen + fresh).lazy.compactMap(Cloze.make).prefix(10))
        i = 0; score = 0
        reset()
    }

    private func reset() { input = ""; result = nil; showHint = false; focused = true }

    private func task(_ c: Cloze) -> some View {
        VStack(spacing: 14) {
            HStack {
                Text("Lücke \(i + 1) von \(items.count)").font(.caption.weight(.semibold)).textCase(.uppercase).foregroundStyle(.secondary)
                Spacer()
                Text("\(score) richtig").font(.caption.monospacedDigit()).foregroundStyle(.secondary)
            }
            ProgressView(value: Double(i), total: Double(items.count))
            Panel {
                VStack(spacing: 12) {
                    Text(c.word.de).font(.title3.weight(.semibold)).multilineTextAlignment(.center)
                    Text(c.word.cat.title.uppercased()).font(.caption2.weight(.semibold)).tracking(0.8).foregroundStyle(.secondary)
                    Divider()
                    sentence(c).font(Theme.greek(28)).multilineTextAlignment(.center).minimumScaleFactor(0.6)
                    if result != nil {
                        HStack(spacing: 10) {
                            Text(c.word.tr).italic().foregroundStyle(.secondary)
                            SpeakButton(text: c.word.gr)
                        }
                    }
                }
                .frame(minHeight: 150)
            }
            if result == nil {
                TextField("Fehlendes Wort auf Griechisch", text: $input)
                    .font(Theme.greek(22))
                    .textInputAutocapitalization(.never).autocorrectionDisabled()
                    .focused($focused)
                    .submitLabel(.done)
                    .onSubmit { check(c) }
                    .padding(14)
                    .background(Theme.surface, in: RoundedRectangle(cornerRadius: 12))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(focused ? Theme.olive : Theme.line))
                if showHint {
                    Text(c.hint).font(.subheadline).foregroundStyle(.secondary)
                }
                HStack(spacing: 12) {
                    Button { if showHint { reveal(c) } else { showHint = true } } label: {
                        Text(showHint ? "Auflösen" : "Tipp").frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    Button { check(c) } label: { Text("Prüfen").frame(maxWidth: .infinity) }
                        .buttonStyle(.borderedProminent)
                        .disabled(input.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                .controlSize(.large)
            } else {
                feedback(c)
                Button { i += 1; reset() } label: { Text(i + 1 < items.count ? "Weiter" : "Ergebnis ansehen").frame(maxWidth: .infinity) }
                    .buttonStyle(.borderedProminent).controlSize(.large)
            }
        }
        .padding(.horizontal)
    }

    /// Satz mit Lücke, nach dem Prüfen mit eingesetzter Lösung (grün oder rot markiert).
    private func sentence(_ c: Cloze) -> Text {
        let gap: Text
        switch result {
        case nil: gap = Text("＿＿＿").foregroundStyle(Theme.olive)
        case .right?, .accent?: gap = Text(c.answer).foregroundStyle(.green).bold()
        case .wrong?: gap = Text(c.answer).foregroundStyle(.red).bold()
        }
        return Text(c.before) + gap + Text(c.after)
    }

    @ViewBuilder private func feedback(_ c: Cloze) -> some View {
        switch result {
        case .right?:
            Label("Richtig!", systemImage: "checkmark.circle.fill").font(.headline).foregroundStyle(.green)
        case .accent?:
            Label("Fast richtig. Achte auf den Akzent: \(c.answer)", systemImage: "checkmark.circle").font(.headline).foregroundStyle(.orange)
        case .wrong?:
            VStack(spacing: 4) {
                Label("Leider falsch", systemImage: "xmark.circle.fill").font(.headline).foregroundStyle(.red)
                if !input.isEmpty { Text("Deine Antwort: \(input)").font(.subheadline).foregroundStyle(.secondary) }
            }
        case nil: EmptyView()
        }
    }

    private func check(_ c: Cloze) {
        guard result == nil, !input.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        let r = c.check(input)
        result = r
        if r != .wrong { score += 1 }
        store.grade(c.word, ok: r != .wrong)
        Speaker.say(c.word.gr)
    }

    private func reveal(_ c: Cloze) {
        input = ""
        result = .wrong
        store.grade(c.word, ok: false)
        Speaker.say(c.word.gr)
    }

    private var finished: some View {
        Panel {
            VStack(spacing: 10) {
                Text("ERGEBNIS").font(.caption.weight(.semibold)).tracking(1).foregroundStyle(.secondary)
                Text("\(score) / \(items.count)").font(Theme.greek(52))
                Text(score == items.count ? "Τέλεια! Alles richtig geschrieben." : score >= items.count / 2 ? "Πολύ καλά! Weiter so." : "Σιγά σιγά – Übung macht den Meister.")
                    .font(.headline).multilineTextAlignment(.center)
                Button("Neue Runde") { newRound() }.buttonStyle(.borderedProminent).padding(.top, 4)
            }
        }
        .padding(.horizontal)
    }
}
