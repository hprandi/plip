import SwiftUI

struct AddFriendScreen: View {
    @State private var viewModel = AddFriendViewModel()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Form {
            TextField("Name", text: Binding(
                get: { viewModel.state.name },
                set: { viewModel.onEvent(.nameChanged($0)) }
            ))
        }
        .navigationTitle("Add Friend")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { viewModel.onEvent(.cancelTapped) }
            }
            ToolbarItem(placement: .confirmationAction) {
                Group {
                    if viewModel.state.isSaving {
                        ProgressView()
                    } else {
                        Button("Add") { viewModel.onEvent(.addTapped) }
                            .disabled(!viewModel.state.canAdd)
                    }
                }
                .animation(.default, value: viewModel.state.isSaving)
            }
        }
        .task {
            for await effect in viewModel.effects {
                switch effect {
                case .dismiss:
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        AddFriendScreen()
    }
}
