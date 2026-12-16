import SwiftUI

struct AddFriendScreen: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Form {
        }
        .navigationTitle("Add Friend")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
            }
        }
    }
}

#Preview {
    NavigationStack {
        AddFriendScreen()
    }
}
