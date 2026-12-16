import SwiftUI

struct FriendListScreen: View {
    var body: some View {
        ContentUnavailableView(
            "No friends yet",
            systemImage: "person.2",
            description: Text("Add the friends you split expenses with.")
        )
        .navigationTitle("Friends")
    }
}

#Preview {
    NavigationStack {
        FriendListScreen()
    }
}
