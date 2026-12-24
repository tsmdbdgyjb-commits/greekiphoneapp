import SwiftUI

// MARK: KI-Anbindung (raw HTTP): ChatGPT über die OpenAI Chat Completions API, Claude über die Anthropic Messages API
struct ChatMsg: Identifiable { let id = UUID(); let role: String; let text: String; var hidden = false }

enum TutorError: LocalizedError {
    case api(Int, String), refusal, empty, noKey
    var errorDescription: String? {
        switch self {
        case .api(401, _): "Der API-Schlüssel wurde abgelehnt. Prüfe ihn unter Gespräche → Konto (Personen-Symbol oben rechts)."
        case .api(429, let msg): "Zu viele Anfragen oder kein Guthaben auf deinem KI-Konto. Warte einen Moment oder prüfe dein Guthaben. (\(msg))"
        case .api(404, let msg): "Das Modell wurde nicht gefunden. Prüfe den Modellnamen unter Gespräche → Konto. (\(msg))"
        case .api(0, let msg): "Keine Verbindung: \(msg)"
        case .api(let code, let msg): "Fehler \(code): \(msg)"
        case .refusal: "Auf diese Nachricht kann Eleni nicht antworten. Formuliere sie bitte anders."
        case .empty: "Die Antwort war leer. Sende die Nachricht bitte erneut."
        case .noKey: "Kein API-Schlüssel hinterlegt. Melde dich unter Gespräche → Konto an."
        }
    }
}

enum TutorAPI {
    /// Antwort von der aktuell gewählten KI (Anbieter, Schlüssel und Modell aus dem Konto).
    static func reply(history: [ChatMsg], system: String) async throws -> String {
        let provider = Account.provider
        guard let key = Keychain.get(provider) else { throw TutorError.noKey }
        switch provider {
        case .openai: return try await openAI(history: history, system: system, key: key)
        case .claude: return try await claude(history: history, system: system, key: key)
        }
    }

    /// Prüft bei der Anmeldung, ob der Schlüssel gültig ist (listet nur die Modelle auf, kostet nichts).
    static func verify(provider: AIProvider, key: String) async throws {
        var req: URLRequest
        switch provider {
        case .openai:
            req = URLRequest(url: URL(string: "https://api.openai.com/v1/models")!)
            req.setValue("Bearer \(key)", forHTTPHeaderField: "authorization")
        case .claude:
            req = URLRequest(url: URL(string: "https://api.anthropic.com/v1/models")!)
            req.setValue(key, forHTTPHeaderField: "x-api-key")
            req.setValue("2026-10-21", forHTTPHeaderField: "anthropic-version")
        }
        req.timeoutInterval = 30
        _ = try await send(req)
    }

    private static func openAI(history: [ChatMsg], system: String, key: String) async throws -> String {
        var req = URLRequest(url: URL(string: "https://api.openai.com/v1/chat/completions")!)
        req.httpMethod = "POST"
        req.timeoutInterval = 120
        req.setValue("application/json", forHTTPHeaderField: "content-type")
        req.setValue("Bearer \(key)", forHTTPHeaderField: "authorization")
        let body: [String: Any] = [
            "model": Account.openAIModel,
            "messages": [["role": "system", "content": system]] + history.map { ["role": $0.role, "content": $0.text] },
        ]
        req.httpBody = try JSONSerialization.data(withJSONObject: body)
        let json = try await send(req)
        let message = ((json["choices"] as? [[String: Any]])?.first?["message"]) as? [String: Any] ?? [:]
        if let refusal = message["refusal"] as? String, !refusal.isEmpty { throw TutorError.refusal }
        let text = (message["content"] as? String ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        if text.isEmpty { throw TutorError.empty }
        return text
    }

    private static func claude(history: [ChatMsg], system: String, key: String) async throws -> String {
        var req = URLRequest(url: URL(string: "https://api.anthropic.com/v1/messages")!)
        req.httpMethod = "POST"
        req.timeoutInterval = 120
        req.setValue("application/json", forHTTPHeaderField: "content-type")
        req.setValue(key, forHTTPHeaderField: "x-api-key")
        req.setValue("2026-10-21", forHTTPHeaderField: "anthropic-version")
        req.setValue("server-side-fallback-2026-07-01", forHTTPHeaderField: "anthropic-beta")
        let body: [String: Any] = [
            "model": "claude-opus-5-5",
            "max_tokens": 16000,
            "system": system,
            "output_config": ["effort": "low"],
            "fallbacks": "default",
            "messages": history.map { ["role": $0.role, "content": $0.text] },
        ]
        req.httpBody = try JSONSerialization.data(withJSONObject: body)
        let json = try await send(req)
        if json["stop_reason"] as? String == "refusal" { throw TutorError.refusal }
        let blocks = json["content"] as? [[String: Any]] ?? []
        let text = blocks.filter { $0["type"] as? String == "text" }.compactMap { $0["text"] as? String }
            .joined(separator: "\n").trimmingCharacters(in: .whitespacesAndNewlines)
        if text.isEmpty { throw TutorError.empty }
        return text
    }

    /// Schickt die Anfrage ab und liefert das JSON. Beide Anbieter melden Fehler als {"error": {"message": …}}.
    private static func send(_ req: URLRequest) async throws -> [String: Any] {
        let data: Data, resp: URLResponse
        do { (data, resp) = try await URLSession.shared.data(for: req) }
        catch { throw TutorError.api(0, error.localizedDescription) }
        let json = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any] ?? [:]
        let status = (resp as? HTTPURLResponse)?.statusCode ?? 0
        guard status == 200 else {
            let msg = (json["error"] as? [String: Any])?["message"] as? String ?? "Unbekannter Fehler"
            throw TutorError.api(status, msg)
        }
        return json
    }

    static func systemPrompt(level: String, topic: String) -> String {
        """
        Du bist Eleni, eine freundliche Griechischlehrerin aus Thessaloniki. Du führst mit einer deutschsprachigen Person ein Gespräch auf Neugriechisch, damit sie Sprechen und Schreiben übt.
        Niveau der Person: \(level). Thema des Gesprächs: \(topic).
        \(Account.name.isEmpty ? "" : "Die Person heißt \(Account.name). Sprich sie mit Vornamen und mit du an.")

        So antwortest du:
        - Schreib auf Griechisch, kurz (ein bis drei Sätze), und ende meist mit einer Frage, damit das Gespräch weitergeht.
        - Passe Wortschatz und Grammatik an das Niveau an. Bei A1 nur sehr einfache Sätze im Präsens.
        - Darunter eine eigene Zeile, die mit „DE:“ beginnt, mit der deutschen Übersetzung deiner Antwort.
        - Enthält die letzte Nachricht der Person Fehler, füge eine Zeile hinzu, die mit „Korrektur:“ beginnt: die korrigierte griechische Fassung und eine sehr kurze Erklärung auf Deutsch. Ohne Fehler lässt du diese Zeile weg. Fehlende Akzente erwähnst du nur nebenbei.
        - Schreibt die Person auf Deutsch, zeig ihr in der Korrektur-Zeile, wie man das auf Griechisch sagt, und mach dann auf Griechisch weiter.
        - Verwende kein Markdown, keine Aufzählungen und keine Emojis.
        """
    }
}

// MARK: Einrichtung
struct TutorSetupView: View {
    static let levels = ["A1 – Anfänger", "A2 – Grundkenntnisse", "B1 – Mittelstufe"]
    static let topics = ["Sich vorstellen", "Im Café bestellen", "Urlaub in Griechenland", "Familie und Freunde", "Mein Alltag", "Freies Thema"]
    @AppStorage("tutorLevel") private var level = levels[0]
    @AppStorage("tutorTopic") private var topic = topics[0]
    @AppStorage(Account.providerKey) private var providerRaw = AIProvider.openai.rawValue
    @State private var showAccount = false
    @State private var refresh = 0

    private var provider: AIProvider { AIProvider(rawValue: providerRaw) ?? .openai }

    var body: some View {
        Form {
            Section("Dein Niveau") {
                Picker("Niveau", selection: $level) { ForEach(Self.levels, id: \.self) { Text($0) } }.pickerStyle(.inline).labelsHidden()
            }
            Section("Thema") {
                Picker("Thema", selection: $topic) { ForEach(Self.topics, id: \.self) { Text($0) } }.pickerStyle(.inline).labelsHidden()
            }
            Section {
                if Keychain.get(provider) != nil {
                    NavigationLink { TutorChatView(level: level, topic: topic) } label: {
                        Label("Gespräch beginnen", systemImage: "bubble.left.and.text.bubble.right").font(.headline)
                    }
                    Button { showAccount = true } label: { Label("KI: \(provider.title) · ändern", systemImage: "person.crop.circle") }
                } else {
                    Button { showAccount = true } label: { Label("Anmelden mit \(provider.title)-Schlüssel", systemImage: "key") }
                }
            } footer: {
                Text("Eleni nutzt \(provider.title) von \(provider.company) mit deinem eigenen API-Schlüssel. Er liegt nur im Schlüsselbund dieses iPhones. Jede Nachricht verursacht geringe Kosten auf deinem \(provider.company)-Konto.")
            }
            .id(refresh)
        }
        .navigationTitle("Gespräch mit Eleni")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showAccount, onDismiss: { refresh += 1 }) { AccountView() }
    }
}

// MARK: Chat
struct TutorChatView: View {
    let level: String
    let topic: String
    @Environment(Store.self) private var store
    @State private var messages: [ChatMsg] = []
    @State private var input = ""
    @State private var loading = false
    @State private var error: String?
    @FocusState private var focused: Bool

    var body: some View {
        VStack(spacing: 0) {
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(messages.filter { !$0.hidden }) { m in
                            if m.role == "assistant" { TutorBubble(text: m.text) } else { UserBubble(text: m.text) }
                        }
                        if loading {
                            HStack { ProgressView(); Text("Eleni schreibt …").font(.subheadline).foregroundStyle(.secondary); Spacer() }
                        }
                        if let error {
                            VStack(alignment: .leading, spacing: 8) {
                                Text(error).font(.subheadline).foregroundStyle(.red)
                                Button("Erneut senden") { Task { await send() } }.buttonStyle(.bordered)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        Color.clear.frame(height: 1).id("end")
                    }
                    .padding()
                }
                .scrollDismissesKeyboard(.interactively)
                .onChange(of: messages.count) { withAnimation { proxy.scrollTo("end") } }
                .onChange(of: loading) { withAnimation { proxy.scrollTo("end") } }
            }
            Divider()
            HStack(alignment: .bottom, spacing: 10) {
                TextField("Schreib auf Griechisch …", text: $input, axis: .vertical)
                    .lineLimit(1...4)
                    .focused($focused)
                    .padding(10)
                    .background(Theme.surface, in: RoundedRectangle(cornerRadius: 18))
                    .overlay(RoundedRectangle(cornerRadius: 18).stroke(Theme.line))
                Button {
                    let t = input.trimmingCharacters(in: .whitespacesAndNewlines)
                    guard !t.isEmpty else { return }
                    messages.append(ChatMsg(role: "user", text: t))
                    input = ""
                    Task { await send() }
                } label: {
                    Image(systemName: "arrow.up.circle.fill").font(.system(size: 34))
                }
                .disabled(loading || input.trimmingCharacters(in: .whitespaces).isEmpty)
            }
            .padding(.horizontal).padding(.vertical, 8)
            .background(Theme.bg)
        }
        .background(Theme.bg)
        .navigationTitle("Eleni · \(topic)")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            guard messages.isEmpty else { return }
            messages.append(ChatMsg(role: "user", text: "Beginne bitte das Gespräch zum Thema „\(topic)“ mit einer Begrüßung und einer ersten Frage.", hidden: true))
            await send()
        }
    }

    private func send() async {
        loading = true; error = nil
        defer { loading = false }
        do {
            let text = try await TutorAPI.reply(history: messages, system: TutorAPI.systemPrompt(level: level, topic: topic))
            messages.append(ChatMsg(role: "assistant", text: text))
            store.touchStreak()
        } catch {
            self.error = error.localizedDescription
        }
    }
}

struct UserBubble: View {
    let text: String
    var body: some View {
        HStack {
            Spacer(minLength: 50)
            Text(text).font(Theme.greek(18))
                .padding(12)
                .background(Theme.oliveSoft, in: RoundedRectangle(cornerRadius: 16))
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(Theme.olive.opacity(0.5)))
        }
    }
}

struct TutorBubble: View {
    let text: String
    private var parts: (greek: String, german: String?, correction: String?) {
        var g: [String] = [], d: String?, c: String?
        for line in text.components(separatedBy: "\n") {
            let t = line.trimmingCharacters(in: .whitespaces)
            if t.isEmpty { continue }
            if t.hasPrefix("DE:") { d = String(t.dropFirst(3)).trimmingCharacters(in: .whitespaces) }
            else if t.hasPrefix("Korrektur:") { c = String(t.dropFirst(10)).trimmingCharacters(in: .whitespaces) }
            else { g.append(t) }
        }
        return (g.joined(separator: "\n"), d, c)
    }
    var body: some View {
        let p = parts
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                if let c = p.correction {
                    Label { Text(c).font(.subheadline) } icon: { Image(systemName: "pencil.line").foregroundStyle(.orange) }
                        .padding(10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.orange.opacity(0.13), in: RoundedRectangle(cornerRadius: 10))
                }
                HStack(alignment: .top, spacing: 8) {
                    Text(p.greek).font(Theme.greek(19)).textSelection(.enabled)
                    Spacer(minLength: 0)
                    SpeakButton(text: p.greek).scaleEffect(0.8)
                }
                if let d = p.german { Text(d).font(.footnote).foregroundStyle(.secondary) }
            }
            .padding(12)
            .background(Theme.surface, in: RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(Theme.line))
            Spacer(minLength: 30)
        }
    }
}
