import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            Tab("Expenses", systemImage: "list.bullet") {
                NavigationStack {
                    ExpenseListScreen()
                }
            }
            Tab("Friends", systemImage: "person.2") {
                NavigationStack {
                    FriendListScreen()
                }
            }
        }
    }
}
