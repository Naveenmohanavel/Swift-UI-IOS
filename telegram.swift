swift program for telegram login page:


import SwiftUI

// MARK: - Message Model

struct Message: Identifiable {
    let id = UUID()
    var text: String
    var isSentByMe: Bool
    var time: String
}

// MARK: - Chat Model

struct Chat: Identifiable {
    let id = UUID()
    var name: String
    var initials: String
    var color: Color
    var lastMessage: String
    var time: String
    var unreadCount: Int
    var messages: [Message]
}

// MARK: - Main Screen

struct ContentView: View {

    @State private var isLoggedIn = false
    @State private var userName = ""
    @State private var phoneNumber = ""

    @State private var selectedTab = 0

    @State private var chats = [
        Chat(
            name: "Alex Johnson",
            initials: "AJ",
            color: .blue,
            lastMessage: "See you tomorrow!",
            time: "9:30 AM",
            unreadCount: 2,
            messages: [
                Message(text: "Hi! How are you?", isSentByMe: false, time: "9:20 AM"),
                Message(text: "I'm doing great!", isSentByMe: true, time: "9:22 AM"),
                Message(text: "Are we meeting tomorrow?", isSentByMe: false, time: "9:25 AM"),
                Message(text: "Yes, definitely.", isSentByMe: true, time: "9:28 AM"),
                Message(text: "See you tomorrow!", isSentByMe: false, time: "9:30 AM")
            ]
        ),
        Chat(
            name: "Sarah Williams",
            initials: "SW",
            color: .pink,
            lastMessage: "Thank you!",
            time: "Yesterday",
            unreadCount: 0,
            messages: [
                Message(text: "Did you finish the project?", isSentByMe: false, time: "Yesterday"),
                Message(text: "Yes, I completed it.", isSentByMe: true, time: "Yesterday"),
                Message(text: "Thank you!", isSentByMe: false, time: "Yesterday")
            ]
        ),
        Chat(
            name: "College Friends",
            initials: "CF",
            color: .orange,
            lastMessage: "Let's plan a trip.",
            time: "Yesterday",
            unreadCount: 5,
            messages: [
                Message(text: "Hello everyone!", isSentByMe: false, time: "Yesterday"),
                Message(text: "Let's plan a trip.", isSentByMe: false, time: "Yesterday")
            ]
        ),
        Chat(
            name: "David Smith",
            initials: "DS",
            color: .green,
            lastMessage: "Okay, understood.",
            time: "Monday",
            unreadCount: 0,
            messages: [
                Message(text: "Please send the notes.", isSentByMe: false, time: "Monday"),
                Message(text: "I will send them.", isSentByMe: true, time: "Monday"),
                Message(text: "Okay, understood.", isSentByMe: false, time: "Monday")
            ]
        )
    ]

    var body: some View {

        Group {
            if isLoggedIn {
                mainTabView
            } else {
                LoginView(
                    userName: $userName,
                    phoneNumber: $phoneNumber,
                    isLoggedIn: $isLoggedIn
                )
            }
        }
        .tint(Color.blue)
    }

    // MARK: - Main Tab Navigation

    var mainTabView: some View {

        TabView(selection: $selectedTab) {

            NavigationStack {
                ChatsView(chats: $chats)
            }
            .tabItem {
                Image(systemName: "bubble.left.and.bubble.right.fill")
                Text("Chats")
            }
            .tag(0)

            NavigationStack {
                ContactsView(chats: $chats)
            }
            .tabItem {
                Image(systemName: "person.2.fill")
                Text("Contacts")
            }
            .tag(1)

            NavigationStack {
                CallsView()
            }
            .tabItem {
                Image(systemName: "phone.fill")
                Text("Calls")
            }
            .tag(2)

            NavigationStack {
                SettingsView(
                    userName: userName,
                    phoneNumber: phoneNumber,
                    isLoggedIn: $isLoggedIn
                )
            }
            .tabItem {
                Image(systemName: "gearshape.fill")
                Text("Settings")
            }
            .tag(3)
        }
    }
}

// MARK: - Login Screen

struct LoginView: View {

    @Binding var userName: String
    @Binding var phoneNumber: String
    @Binding var isLoggedIn: Bool

    var body: some View {

        VStack(spacing: 25) {

            Spacer()

            Image(systemName: "paperplane.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 110, height: 110)
                .foregroundColor(.blue)

            Text("Telegram")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Connect with your friends anywhere.")
                .foregroundColor(.secondary)

            VStack(spacing: 15) {

                TextField("Enter your name", text: $userName)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.words)

                TextField("Enter phone number", text: $phoneNumber)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.phonePad)
            }
            .padding(.horizontal, 30)

            Button {
                if !userName.trimmingCharacters(in: .whitespaces).isEmpty &&
                    !phoneNumber.trimmingCharacters(in: .whitespaces).isEmpty {
                    isLoggedIn = true
                }
            } label: {
                Text("Continue")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(12)
            }
            .padding(.horizontal, 30)

            Text("Demo login: no verification code is sent.")
                .font(.caption)
                .foregroundColor(.secondary)

            Spacer()
        }
        .padding()
    }
}

// MARK: - Chats Screen

struct ChatsView: View {

    @Binding var chats: [Chat]
    @State private var searchText = ""

    var filteredChats: [Chat] {
        if searchText.isEmpty {
            return chats
        } else {
            return chats.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    var body: some View {

        VStack {

            HStack {
                Text("Telegram")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Spacer()

                Image(systemName: "square.and.pencil")
                    .font(.title2)
                    .foregroundColor(.blue)
            }
            .padding(.horizontal)

            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)

                TextField("Search", text: $searchText)
            }
            .padding(10)
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .padding(.horizontal)

            List {

                ForEach($chats) { $chat in

                    NavigationLink {
                        ChatDetailView(chat: $chat)
                    } label: {

                        HStack(spacing: 12) {

                            AvatarView(
                                initials: chat.initials,
                                color: chat.color
                            )

                            VStack(alignment: .leading, spacing: 5) {

                                Text(chat.name)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.primary)

                                Text(chat.lastMessage)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                    .lineLimit(1)
                            }

                            Spacer()

                            VStack(alignment: .trailing, spacing: 7) {

                                Text(chat.time)
                                    .font(.caption)
                                    .foregroundColor(.secondary)

                                if chat.unreadCount > 0 {
                                    Text("\(chat.unreadCount)")
                                        .font(.caption)
                                        .foregroundColor(.white)
                                        .padding(6)
                                        .background(Color.blue)
                                        .clipShape(Circle())
                                }
                            }
                        }
                        .padding(.vertical, 5)
                    }
                }
            }
            .listStyle(.plain)
        }
        .navigationBarHidden(true)
    }
}

// MARK: - Avatar

struct AvatarView: View {

    var initials: String
    var color: Color

    var body: some View {

        Text(initials)
            .font(.headline)
            .foregroundColor(.white)
            .frame(width: 52, height: 52)
            .background(color)
            .clipShape(Circle())
    }
}

// MARK: - Conversation Screen

struct ChatDetailView: View {

    @Binding var chat: Chat
    @State private var messageText = ""

    var body: some View {

        VStack(spacing: 0) {

            ScrollViewReader { proxy in

                ScrollView {

                    VStack(spacing: 12) {

                        ForEach(chat.messages) { message in

                            HStack {

                                if message.isSentByMe {
                                    Spacer()
                                }

                                VStack(alignment: .trailing, spacing: 5) {

                                    Text(message.text)
                                        .padding(12)
                                        .foregroundColor(
                                            message.isSentByMe ? .white : .primary
                                        )
                                        .background(
                                            message.isSentByMe
                                            ? Color.blue
                                            : Color(.systemGray5)
                                        )
                                        .cornerRadius(15)

                                    Text(message.time)
                                        .font(.caption2)
                                        .foregroundColor(.secondary)
                                }

                                if !message.isSentByMe {
                                    Spacer()
                                }
                            }
                            .id(message.id)
                        }
                    }
                    .padding()
                }
                .onChange(of: chat.messages.count) { _ in
                    if let lastMessage = chat.messages.last {
                        withAnimation {
                            proxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
            }

            Divider()

            HStack(spacing: 10) {

                TextField("Message", text: $messageText, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
                    .lineLimit(1...4)

                Button {
                    sendMessage()
                } label: {
                    Image(systemName: "paperplane.fill")
                        .font(.title2)
                        .foregroundColor(.blue)
                }
                .disabled(messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .padding()
        }
        .navigationTitle(chat.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    func sendMessage() {

        let cleanedMessage = messageText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        if !cleanedMessage.isEmpty {

            let newMessage = Message(
                text: cleanedMessage,
                isSentByMe: true,
                time: Date().formatted(date: .omitted, time: .shortened)
            )

            chat.messages.append(newMessage)
            chat.lastMessage = cleanedMessage
            chat.time = "Now"

            messageText = ""
        }
    }
}

// MARK: - Contacts Screen

struct ContactsView: View {

    @Binding var chats: [Chat]

    let contacts = [
        ("Michael Brown", "MB", Color.purple),
        ("Emma Wilson", "EW", Color.pink),
        ("James Miller", "JM", Color.orange),
        ("Olivia Davis", "OD", Color.green),
        ("William Taylor", "WT", Color.blue)
    ]

    var body: some View {

        List {

            ForEach(contacts, id: \.0) { contact in

                let contactName = contact.0

                HStack {

                    AvatarView(
                        initials: contact.1,
                        color: contact.2
                    )

                    Text(contactName)
                        .fontWeight(.medium)

                    Spacer()

                    Button("Message") {
                        openChat(
                            name: contact.0,
                            initials: contact.1,
                            color: contact.2
                        )
                    }
                    .font(.subheadline)
                }
                .padding(.vertical, 5)
            }
        }
        .navigationTitle("Contacts")
    }

    func openChat(name: String, initials: String, color: Color) {

        if !chats.contains(where: { $0.name == name }) {

            let newChat = Chat(
                name: name,
                initials: initials,
                color: color,
                lastMessage: "Start a conversation",
                time: "Now",
                unreadCount: 0,
                messages: []
            )

            chats.insert(newChat, at: 0)
        }
    }
}

// MARK: - Calls Screen

struct CallsView: View {

    var body: some View {

        List {

            Label("Alex Johnson", systemImage: "phone.arrow.up.right")
            Label("Sarah Williams", systemImage: "phone.arrow.down.left")
            Label("David Smith", systemImage: "phone.arrow.up.right")
        }
        .navigationTitle("Recent Calls")
    }
}

// MARK: - Settings Screen

struct SettingsView: View {

    var userName: String
    var phoneNumber: String

    @Binding var isLoggedIn: Bool

    var body: some View {

        List {

            Section {

                HStack(spacing: 15) {

                    AvatarView(
                        initials: String(userName.prefix(1)).uppercased(),
                        color: .blue
                    )

                    VStack(alignment: .leading, spacing: 5) {

                        Text(userName)
                            .font(.headline)

                        Text(phoneNumber)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.vertical, 10)
            }

            Section("Settings") {

                Label("Notifications", systemImage: "bell")
                Label("Privacy and Security", systemImage: "lock")
                Label("Data and Storage", systemImage: "externaldrive")
                Label("Appearance", systemImage: "paintbrush")
            }

            Section {

                Button(role: .destructive) {
                    isLoggedIn = false
                } label: {
                    Label("Log Out", systemImage: "rectangle.portrait.and.arrow.right")
                }
            }
        }
        .navigationTitle("Settings")
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
