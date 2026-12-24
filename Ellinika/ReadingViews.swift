import SwiftUI

// MARK: Neue Lesetexte von der KI (ChatGPT oder Claude, je nach Konto)
enum ReadingError: LocalizedError {
    case badFormat
    var errorDescription: String? { "Die KI hat keinen brauchbaren Text geliefert. Versuch es bitte noch einmal." }
}

extension TutorAPI {
    static func generateReading(level: String, topic: String) async throws -> ReadingText {
        let length = level.hasPrefix("A1") ? "50 bis 80 Wörter, kurze Sätze, nur Präsens" : level.hasPrefix("A2") ? "80 bis 120 Wörter, auch Vergangenheit" : "120 bis 170 Wörter"
        let system = """
        Du schreibst Lesetexte für Deutschsprachige, die Neugriechisch lernen, und prüfst mit Fragen, ob sie den Text verstanden haben.
        Niveau: \(level). Thema: \(topic). Länge: \(length).
        Antworte ausschließlich mit einem einzigen JSON-Objekt, ohne Markdown und ohne Text davor oder danach, in genau dieser Form:
        {"title": "griechischer Titel", "subtitle": "deutscher Titel", "text": "der griechische Text", "translation": "die deutsche Übersetzung", "questions": [{"question": "Frage auf Deutsch", "options": ["richtige Antwort", "falsche Antwort", "falsche Antwort"]}]}
        Regeln:
        - Natürliches, korrektes Neugriechisch mit allen Akzenten, passend zum Niveau. Eine kleine Geschichte, ein Dialog, eine Nachricht oder eine Beschreibung.
        - Genau 5 Fragen auf Deutsch, jede mit genau 3 Antworten auf Deutsch. Die erste Antwort ist immer die richtige.
        - Jede Frage lässt sich nur mit dem Text beantworten. Die falschen Antworten sind plausibel, aber laut Text eindeutig falsch.
        - Verwende innerhalb der Texte keine doppelten Anführungszeichen, sondern «so».
        """
        let answer = try await Self.reply(history: [ChatMsg(role: "user", text: "Schreib bitte einen neuen Lesetext mit Verständnisfragen.")], system: system)
        guard let start = answer.firstIndex(of: "{"), let end = answer.lastIndex(of: "}"),
              let data = String(answer[start...end]).data(using: .utf8),
              let json = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any],
              let title = json["title"] as? String, let text = json["text"] as? String,
              let translation = json["translation"] as? String,
              let rawQs = json["questions"] as? [[String: Any]] else { throw ReadingError.badFormat }
        let questions = rawQs.compactMap { q -> RQuestion? in
            guard let question = q["question"] as? String, let options = q["options"] as? [String], options.count >= 2 else { return nil }
            return RQuestion(question: question, options: options)
        }
        guard !text.isEmpty, questions.count >= 3 else { throw ReadingError.badFormat }
        return ReadingText(id: UUID().uuidString, level: String(level.prefix(2)), title: title,
                           subtitle: json["subtitle"] as? String ?? topic, gr: text, de: translation,
                           questions: questions, generated: true)
    }
}

// MARK: Übersicht
struct ReadingListView: View {
    static let topics = ["Urlaub am Meer", "Im Restaurant", "Unterwegs in einer griechischen Stadt", "Familie und Freunde", "Alltag", "Griechische Kultur und Feste", "Überrasch mich"]
    @Environment(Store.self) private var store
    @AppStorage(Account.providerKey) private var providerRaw = AIProvider.openai.rawValue
    @AppStorage("readingLevel") private var level = TutorSetupView.levels[0]
    @AppStorage("readingTopic") private var topic = topics[0]
    @State private var path = NavigationPath()
    @State private var generated: [ReadingText] = []
    @State private var loading = false
    @State private var error: String?

    private var provider: AIProvider { AIProvider(rawValue: providerRaw) ?? .openai }

    var body: some View {
        NavigationStack(path: $path) {
            List {
                Section {
                    if Keychain.get(provider) != nil {
                        Picker("Niveau", selection: $level) { ForEach(TutorSetupView.levels, id: \.self) { Text($0) } }
                        Picker("Thema", selection: $topic) { ForEach(Self.topics, id: \.self) { Text($0) } }
                        Button { Task { await generate() } } label: {
                            HStack {
                                Label(loading ? "Eleni schreibt …" : "Neuen Text erstellen", systemImage: "sparkles")
                                Spacer()
                                if loading { ProgressView() }
                            }
                        }
                        .disabled(loading)
                        if let error { Text(error).font(.subheadline).foregroundStyle(.red) }
                    } else {
                        Text("Melde dich unter Gespräche → Konto an, dann schreibt dir Eleni beliebig viele neue Texte passend zu deinem Niveau.")
                            .font(.subheadline).foregroundStyle(.secondary)
                    }
                } header: { Text("Neuer Text von Eleni (\(provider.title))") } footer: {
                    Text("Die KI schreibt einen neuen Text mit Verständnisfragen. KI-Texte können kleine Fehler enthalten und werden nicht dauerhaft gespeichert.")
                }
                if !generated.isEmpty {
                    Section("Deine neuen Texte") { ForEach(generated) { row($0) } }
                }
                ForEach(["A1", "A2", "B1"], id: \.self) { lvl in
                    Section("Niveau \(lvl)") { ForEach(readingTexts.filter { $0.level == lvl }) { row($0) } }
                }
            }
            .navigationTitle("Lesen")
            .navigationDestination(for: ReadingText.self) { ReadingView(text: $0) }
        }
    }

    private func row(_ t: ReadingText) -> some View {
        NavigationLink(value: t) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(t.title).font(Theme.greek(20))
                    Text(t.subtitle).font(.subheadline).foregroundStyle(.secondary)
                }
                Spacer()
                if let best = store.saved.readingBest?[t.id] {
                    Text("\(best)/\(t.questions.count)")
                        .font(.caption.weight(.semibold).monospacedDigit())
                        .padding(.horizontal, 8).padding(.vertical, 4)
                        .background(best == t.questions.count ? Color.green.opacity(0.18) : Theme.oliveSoft, in: Capsule())
                }
            }
            .padding(.vertical, 4)
        }
    }

    private func generate() async {
        loading = true; error = nil
        defer { loading = false }
        do {
            let t = try await TutorAPI.generateReading(level: level, topic: topic)
            generated.insert(t, at: 0)
            path.append(t)
        } catch {
            self.error = error.localizedDescription
        }
    }
}

// MARK: Lesetext mit Verständnisfragen
struct ReadingView: View {
    let text: ReadingText
    @Environment(Store.self) private var store
    @State private var showTranslation = false
    @State private var quizzing = false
    @State private var options: [[String]] = []
    @State private var i = 0
    @State private var picked: String?
    @State private var score = 0

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    HStack(spacing: 8) {
                        Text(text.level).font(.caption.weight(.bold)).padding(.horizontal, 8).padding(.vertical, 4)
                            .background(Theme.oliveSoft, in: Capsule())
                        if text.generated { Label("KI-Text", systemImage: "sparkles").font(.caption).foregroundStyle(.secondary) }
                        Spacer()
                        SpeakButton(text: text.gr)
                    }
                    .id("top")
                    VStack(alignment: .leading, spacing: 2) {
                        Text(text.title).font(Theme.greek(28))
                        Text(text.subtitle).font(.subheadline).foregroundStyle(.secondary)
                    }
                    Text(text.gr)
                        .font(Theme.greek(20)).lineSpacing(6)
                        .textSelection(.enabled)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(18)
                        .background(Theme.surface, in: RoundedRectangle(cornerRadius: 18))
                        .overlay(RoundedRectangle(cornerRadius: 18).stroke(Theme.line))
                    DisclosureGroup("Deutsche Übersetzung", isExpanded: $showTranslation) {
                        Text(text.de).foregroundStyle(.secondary).padding(.top, 6).frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .tint(Theme.olive)
                    if quizzing {
                        quiz.id("quiz")
                    } else {
                        Button { start(); withAnimation { proxy.scrollTo("quiz", anchor: .top) } } label: {
                            Label("\(text.questions.count) Verständnisfragen beantworten", systemImage: "checklist").frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent).controlSize(.large)
                        Text("Lies den Text zuerst ohne Übersetzung. Du kannst ihn dir auch vorlesen lassen. Während der Fragen bleibt er oben sichtbar.")
                            .font(.footnote).foregroundStyle(.secondary)
                    }
                    Color.clear.frame(height: 1).id("end")
                }
                .padding()
            }
            .onChange(of: i) { withAnimation { proxy.scrollTo("end") } }
            .onChange(of: quizzing) { if !quizzing { withAnimation { proxy.scrollTo("top") } } }
        }
        .background(Theme.bg)
        .navigationTitle(text.subtitle)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func start() {
        options = text.questions.map { $0.options.shuffled() }
        i = 0; score = 0; picked = nil
        quizzing = true
    }

    @ViewBuilder private var quiz: some View {
        if i >= text.questions.count {
            result
        } else {
            let q = text.questions[i]
            VStack(spacing: 14) {
                HStack {
                    Text("Frage \(i + 1) von \(text.questions.count)").font(.caption.weight(.semibold)).textCase(.uppercase).foregroundStyle(.secondary)
                    Spacer()
                    Text("\(score) richtig").font(.caption.monospacedDigit()).foregroundStyle(.secondary)
                }
                ProgressView(value: Double(i), total: Double(text.questions.count))
                Panel {
                    Text(q.question).font(.headline).multilineTextAlignment(.center).frame(minHeight: 50)
                }
                ForEach(options[i], id: \.self) { o in
                    OptionButton(text: o, state: state(o, q)) {
                        guard picked == nil else { return }
                        picked = o
                        if o == q.options[0] { score += 1 }
                    }
                }
                if picked != nil {
                    Button {
                        i += 1; picked = nil
                        if i >= text.questions.count, !text.generated { store.recordReading(text.id, score: score) }
                        else if i >= text.questions.count { store.touchStreak() }
                    } label: {
                        Text(i + 1 < text.questions.count ? "Weiter" : "Ergebnis ansehen").frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent).controlSize(.large)
                }
            }
        }
    }

    private func state(_ o: String, _ q: RQuestion) -> OptionButton.State {
        guard let p = picked else { return .idle }
        if o == q.options[0] { return .right }
        return o == p ? .wrong : .dimmed
    }

    private var result: some View {
        Panel {
            VStack(spacing: 10) {
                Text("TEXTVERSTÄNDNIS").font(.caption.weight(.semibold)).tracking(1).foregroundStyle(.secondary)
                Text("\(score) / \(text.questions.count)").font(Theme.greek(52))
                Text(score == text.questions.count ? "Τέλεια! Du hast alles verstanden." : score * 2 >= text.questions.count ? "Πολύ καλά! Lies die Übersetzung für die Stellen, die unklar waren." : "Σιγά σιγά – lies den Text mit Übersetzung und versuch es noch einmal.")
                    .font(.headline).multilineTextAlignment(.center)
                HStack {
                    Button("Text nochmal lesen") { quizzing = false; showTranslation = true }.buttonStyle(.bordered)
                    Button("Nochmal versuchen") { start() }.buttonStyle(.borderedProminent)
                }
                .padding(.top, 4)
            }
        }
    }
}
