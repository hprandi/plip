import FactoryKit
import SwiftUI

struct FriendListScreen: View {
    @State private var viewModel = FriendListViewModel()

    var body: some View {
        Group {
            if viewModel.state.items.isEmpty {
                ContentUnavailableView(
                    "No friends yet",
                    systemImage: "person.2",
                    description: Text("Add the friends you split expenses with.")
                )
            } else {
                List(viewModel.state.items) { item in
                    Text(item.name)
                }
            }
        }
        .navigationTitle("Friends")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Add Friend", systemImage: "plus") {
                    viewModel.onEvent(.addTapped)
                }
            }
        }
        .sheet(isPresented: Binding(
            get: { viewModel.state.isAddFriendPresented },
            set: { isPresented in
                if !isPresented { viewModel.onEvent(.addFriendDismissed) }
            }
        )) {
            NavigationStack {
                AddFriendScreen()
            }
        }
        .task { await viewModel.run() }
    }
}

#Preview("Empty") {
    NavigationStack {
        FriendListScreen()
    }
}

#Preview("With friends") {
    Container.shared.personRepository.register {
        InMemoryPersonRepository(people: [Person(name: "Ana"), Person(name: "Bruno")])
    }
    return NavigationStack {
        FriendListScreen()
    }
}
