import SwiftUI

@main
struct EllinikaApp: App {
    @State private var store = Store()
    init() { Account.migrateIfNeeded() }
    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(store)
                .tint(Theme.olive)
        }
    }
}

struct RootView: View {
    @AppStorage(Account.onboardedKey) private var onboarded = false
    var body: some View {
        if onboarded { tabs } else { LoginView() }
    }
    private var tabs: some View {
        TabView {
            VocabView()
                .tabItem { Label("Vokabeln", systemImage: "rectangle.stack") }
            GrammarListView()
                .tabItem { Label("Grammatik", systemImage: "text.book.closed") }
            ReadingListView()
                .tabItem { Label("Lesen", systemImage: "book") }
            ConversationsView()
                .tabItem { Label("Gespräche", systemImage: "bubble.left.and.bubble.right") }
            AlphabetView()
                .tabItem { Label("Alphabet", systemImage: "textformat.abc") }
        }
    }
}
