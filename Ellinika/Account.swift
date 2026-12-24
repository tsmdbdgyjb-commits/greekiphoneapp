import SwiftUI
import Security

// MARK: KI-Anbieter
enum AIProvider: String, CaseIterable, Identifiable {
    case openai, claude
    var id: Self { self }
    var title: String { self == .openai ? "ChatGPT" : "Claude" }
    var company: String { self == .openai ? "OpenAI" : "Anthropic" }
    var keyPlaceholder: String { self == .openai ? "sk-…" : "sk-ant-…" }
    var keyHelp: String {
        self == .openai
            ? "Den Schlüssel erstellst du unter platform.openai.com → API keys. Die Nutzung wird über dein OpenAI-Konto abgerechnet, ein ChatGPT-Abo (Plus/Pro) gilt dafür nicht."
            : "Den Schlüssel erstellst du unter console.anthropic.com → API Keys. Die Nutzung wird über dein Anthropic-Konto abgerechnet."
    }
    // Der Claude-Dienstname bleibt wie in früheren Versionen, damit gespeicherte Schlüssel weiter gelten.
    var keychainService: String { self == .openai ? "app.ellinika.openai-key" : "app.ellinika.anthropic-key" }
    static let defaultOpenAIModel = "gpt-6.3-astra"
}

// MARK: Konto (in UserDefaults, der Schlüssel liegt im Schlüsselbund)
enum Account {
    static let nameKey = "userName", providerKey = "aiProvider", modelKey = "openaiModel", onboardedKey = "onboarded"
    static var provider: AIProvider {
        AIProvider(rawValue: UserDefaults.standard.string(forKey: providerKey) ?? "") ?? .openai
    }
    static var openAIModel: String {
        let m = UserDefaults.standard.string(forKey: modelKey)?.trimmingCharacters(in: .whitespaces) ?? ""
        return m.isEmpty ? AIProvider.defaultOpenAIModel : m
    }
    static var name: String { UserDefaults.standard.string(forKey: nameKey) ?? "" }
    /// Wer schon vor der Anmeldeseite einen Claude-Schlüssel hinterlegt hat, gilt als angemeldet.
    static func migrateIfNeeded() {
        let d = UserDefaults.standard
        guard !d.bool(forKey: onboardedKey), d.string(forKey: providerKey) == nil, Keychain.get(.claude) != nil else { return }
        d.set(AIProvider.claude.rawValue, forKey: providerKey)
        d.set(true, forKey: onboardedKey)
    }
    static func signOut() {
        AIProvider.allCases.forEach { Keychain.set(nil, for: $0) }
        UserDefaults.standard.removeObject(forKey: nameKey)
        UserDefaults.standard.set(false, forKey: onboardedKey)
    }
}

// MARK: API-Schlüssel im Schlüsselbund
enum Keychain {
    static func get(_ p: AIProvider) -> String? {
        let q: [String: Any] = [kSecClass as String: kSecClassGenericPassword, kSecAttrService as String: p.keychainService,
                                kSecReturnData as String: true, kSecMatchLimit as String: kSecMatchLimitOne]
        var out: AnyObject?
        guard SecItemCopyMatching(q as CFDictionary, &out) == errSecSuccess, let d = out as? Data else { return nil }
        return String(data: d, encoding: .utf8)
    }
    static func set(_ value: String?, for p: AIProvider) {
        let base: [String: Any] = [kSecClass as String: kSecClassGenericPassword, kSecAttrService as String: p.keychainService]
        SecItemDelete(base as CFDictionary)
        guard let value, !value.isEmpty else { return }
        var add = base
        add[kSecValueData as String] = Data(value.utf8)
        add[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
        SecItemAdd(add as CFDictionary, nil)
    }
}

// MARK: Formular für Anbieter + Schlüssel (Anmeldung und Konto teilen es sich)
struct KeyForm: View {
    @Binding var provider: AIProvider
    @Binding var key: String
    var body: some View {
        Section {
            Picker("KI-Gesprächspartnerin", selection: $provider) {
                ForEach(AIProvider.allCases) { Text($0.title).tag($0) }
            }
            .pickerStyle(.segmented)
            SecureField("API-Schlüssel (\(provider.keyPlaceholder))", text: $key)
                .textInputAutocapitalization(.never).autocorrectionDisabled().textContentType(.password)
        } header: { Text("KI für Gespräche") } footer: { Text(provider.keyHelp) }
    }
}

// MARK: Anmeldung beim ersten Start
struct LoginView: View {
    @AppStorage(Account.nameKey) private var savedName = ""
    @AppStorage(Account.providerKey) private var savedProvider = AIProvider.openai.rawValue
    @AppStorage(Account.onboardedKey) private var onboarded = false
    @State private var name = ""
    @State private var provider = AIProvider.openai
    @State private var key = ""
    @State private var checking = false
    @State private var error: String?

    private var trimmedName: String { name.trimmingCharacters(in: .whitespaces) }
    private var trimmedKey: String { key.trimmingCharacters(in: .whitespacesAndNewlines) }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    VStack(spacing: 6) {
                        Text("Καλώς ήρθες!").font(Theme.greek(34))
                        Text("Willkommen bei Ellinika").font(.headline)
                        Text("Melde dich an, um mit Eleni frei auf Griechisch zu sprechen. Vokabeln, Grammatik und Übungsdialoge funktionieren auch ohne Anmeldung.")
                            .font(.subheadline).foregroundStyle(.secondary).multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity).padding(.vertical, 8)
                    .listRowBackground(Color.clear)
                }
                Section("Wie heißt du?") {
                    TextField("Vorname", text: $name).textContentType(.givenName)
                }
                KeyForm(provider: $provider, key: $key)
                if let error {
                    Section { Text(error).font(.subheadline).foregroundStyle(.red) }
                }
                Section {
                    Button {
                        Task { await signIn() }
                    } label: {
                        HStack { Spacer(); if checking { ProgressView() } else { Text("Anmelden").font(.headline) }; Spacer() }
                    }
                    .disabled(trimmedName.isEmpty || trimmedKey.isEmpty || checking)
                    Button("Ohne KI fortfahren") {
                        savedName = trimmedName
                        onboarded = true
                    }
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.secondary)
                } footer: {
                    Text("Der Schlüssel wird nur im Schlüsselbund dieses iPhones gespeichert und direkt an \(provider.company) gesendet, an niemanden sonst.")
                }
            }
            .navigationTitle("Anmeldung")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func signIn() async {
        checking = true; error = nil
        defer { checking = false }
        do {
            try await TutorAPI.verify(provider: provider, key: trimmedKey)
            Keychain.set(trimmedKey, for: provider)
            savedName = trimmedName
            savedProvider = provider.rawValue
            onboarded = true
        } catch {
            self.error = error.localizedDescription
        }
    }
}

// MARK: Konto und Einstellungen
struct AccountView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage(Account.nameKey) private var name = ""
    @AppStorage(Account.providerKey) private var providerRaw = AIProvider.openai.rawValue
    @AppStorage(Account.modelKey) private var model = AIProvider.defaultOpenAIModel
    @AppStorage(Account.onboardedKey) private var onboarded = false
    @State private var provider = Account.provider
    @State private var key = ""
    @State private var checking = false
    @State private var message: (text: String, ok: Bool)?
    @State private var confirmSignOut = false
    @State private var refresh = 0

    var body: some View {
        NavigationStack {
            Form {
                Section("Profil") {
                    TextField("Vorname", text: $name)
                }
                KeyForm(provider: $provider, key: $key)
                Section {
                    LabeledContent("ChatGPT", value: Keychain.get(.openai) == nil ? "kein Schlüssel" : "Schlüssel gespeichert")
                    LabeledContent("Claude", value: Keychain.get(.claude) == nil ? "kein Schlüssel" : "Schlüssel gespeichert")
                    Button {
                        Task { await save() }
                    } label: {
                        HStack { Text(key.isEmpty ? "\(provider.title) verwenden" : "Schlüssel prüfen und speichern"); Spacer(); if checking { ProgressView() } }
                    }
                    .disabled(checking || (key.isEmpty && Keychain.get(provider) == nil))
                    if let message {
                        Text(message.text).font(.subheadline).foregroundStyle(message.ok ? .green : .red)
                    }
                } footer: {
                    Text("Aktiv für Gespräche: \(Account.provider.title)")
                }
                .id(refresh)
                if provider == .openai {
                    Section {
                        TextField("Modell", text: $model).textInputAutocapitalization(.never).autocorrectionDisabled()
                        Button("Standard wiederherstellen (\(AIProvider.defaultOpenAIModel))") { model = AIProvider.defaultOpenAIModel }
                    } header: { Text("ChatGPT-Modell") } footer: {
                        Text("Nur ändern, wenn OpenAI ein Modell umbenennt oder du ein günstigeres nutzen möchtest.")
                    }
                }
                Section {
                    Button("Abmelden", role: .destructive) { confirmSignOut = true }
                } footer: { Text("Beim Abmelden werden alle gespeicherten API-Schlüssel gelöscht. Dein Lernfortschritt bleibt erhalten.") }
            }
            .navigationTitle("Konto")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Fertig") { dismiss() } } }
            .confirmationDialog("Wirklich abmelden?", isPresented: $confirmSignOut, titleVisibility: .visible) {
                Button("Abmelden", role: .destructive) { Account.signOut(); name = ""; onboarded = false; dismiss() }
            }
        }
    }

    private func save() async {
        let k = key.trimmingCharacters(in: .whitespacesAndNewlines)
        if k.isEmpty {
            providerRaw = provider.rawValue
            message = ("Eleni nutzt jetzt \(provider.title).", true)
            refresh += 1
            return
        }
        checking = true; message = nil
        defer { checking = false }
        do {
            try await TutorAPI.verify(provider: provider, key: k)
            Keychain.set(k, for: provider)
            providerRaw = provider.rawValue
            key = ""
            message = ("Schlüssel gespeichert. Eleni nutzt jetzt \(provider.title).", true)
            refresh += 1
        } catch {
            message = (error.localizedDescription, false)
        }
    }
}
