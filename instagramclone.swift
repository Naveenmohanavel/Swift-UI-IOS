swift program for Instagram clone app:


import SwiftUI

// MARK: - POST MODEL

struct Post: Identifiable {
    let id = UUID()
    let username: String
    let caption: String
    let emoji: String
    var likes: Int
    var isLiked: Bool = false
    var comments: [String] = []
}

// MARK: - MAIN APPLICATION

struct ContentView: View {

    @State private var username = ""
    @State private var isLoggedIn = false
    @State private var selectedTab = 0

    @State private var posts = [
        Post(username: "alex", caption: "Enjoying my day! 🌞", emoji: "🏖️", likes: 120),
        Post(username: "john", caption: "Beautiful nature ❤️", emoji: "🌳", likes: 250),
        Post(username: "sarah", caption: "Travel memories ✈️", emoji: "🏔️", likes: 180),
        Post(username: "david", caption: "Coffee time ☕", emoji: "☕", likes: 90)
    ]

    @State private var searchText = ""
    @State private var newCaption = ""
    @State private var newEmoji = "📸"
    @State private var commentText = ""
    @State private var selectedPostID: UUID?

    var body: some View {

        Group {
            if isLoggedIn {
                mainScreen
            } else {
                loginScreen
            }
        }
        .preferredColorScheme(.light)
    }

    // MARK: LOGIN SCREEN

    var loginScreen: some View {
        VStack(spacing: 25) {

            Spacer()

            Text("Instagram")
                .font(.system(size: 42, weight: .bold))
                .foregroundColor(.pink)

            Text("Share your moments with the world")
                .foregroundColor(.gray)

            TextField("Enter your username", text: $username)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal, 30)
                .textInputAutocapitalization(.never)

            Button {
                if !username.trimmingCharacters(in: .whitespaces).isEmpty {
                    isLoggedIn = true
                }
            } label: {
                Text("Log In")
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            .padding(.horizontal, 30)

            Spacer()
        }
        .padding()
    }

    // MARK: MAIN SCREEN

    var mainScreen: some View {

        TabView(selection: $selectedTab) {

            homeScreen
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)

            searchScreen
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
                .tag(1)

            createPostScreen
                .tabItem {
                    Label("Create", systemImage: "plus.app")
                }
                .tag(2)

            profileScreen
                .tabItem {
                    Label("Profile", systemImage: "person.circle")
                }
                .tag(3)
        }
        .tint(.pink)
        .sheet(item: selectedPostBinding) { post in
            commentScreen(post: post)
        }
    }

    // MARK: HOME SCREEN

    var homeScreen: some View {

        NavigationStack {
            ScrollView {

                VStack(alignment: .leading, spacing: 15) {

                    HStack {
                        Text("Instagram")
                            .font(.system(size: 28, weight: .bold))

                        Spacer()

                        Image(systemName: "heart")
                            .font(.title2)

                        Image(systemName: "paperplane")
                            .font(.title2)
                    }

                    // STORIES

                    Text("Stories")
                        .font(.headline)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 18) {

                            storyView(name: "Your Story", emoji: "😊")

                            storyView(name: "Alex", emoji: "😎")

                            storyView(name: "John", emoji: "👨")

                            storyView(name: "Sarah", emoji: "👩")

                            storyView(name: "David", emoji: "🧑")
                        }
                    }

                    Divider()

                    // POSTS

                    ForEach(posts) { post in
                        postCard(post)
                    }
                }
                .padding()
            }
            .navigationBarHidden(true)
        }
    }

    // MARK: STORY VIEW

    func storyView(name: String, emoji: String) -> some View {

        VStack {
            Text(emoji)
                .font(.system(size: 35))
                .frame(width: 65, height: 65)
                .background(Color.pink.opacity(0.2))
                .clipShape(Circle())
                .overlay {
                    Circle()
                        .stroke(Color.pink, lineWidth: 3)
                }

            Text(name)
                .font(.caption)
        }
    }

    // MARK: POST CARD

    func postCard(_ post: Post) -> some View {

        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Image(systemName: "person.circle.fill")
                    .font(.title)

                Text(post.username)
                    .fontWeight(.bold)

                Spacer()

                Image(systemName: "ellipsis")
            }

            Text(post.emoji)
                .font(.system(size: 100))
                .frame(maxWidth: .infinity)
                .frame(height: 220)
                .background(Color.gray.opacity(0.15))
                .cornerRadius(10)

            HStack(spacing: 18) {

                Button {
                    toggleLike(post)
                } label: {
                    Image(systemName: post.isLiked ? "heart.fill" : "heart")
                        .foregroundColor(post.isLiked ? .red : .black)
                        .font(.title2)
                }

                Button {
                    selectedPostID = post.id
                } label: {
                    Image(systemName: "bubble.right")
                        .foregroundColor(.black)
                        .font(.title2)
                }

                Image(systemName: "paperplane")
                    .font(.title2)

                Spacer()

                Image(systemName: "bookmark")
                    .font(.title2)
            }

            Text("\(post.likes) likes")
                .fontWeight(.bold)

            HStack {
                Text(post.username)
                    .fontWeight(.bold)

                Text(post.caption)
            }

            Button("View comments (\(post.comments.count))") {
                selectedPostID = post.id
            }
            .font(.caption)
            .foregroundColor(.gray)
        }
        .padding(.vertical, 12)
    }

    // MARK: LIKE FUNCTION

    func toggleLike(_ post: Post) {

        guard let index = posts.firstIndex(where: {
            $0.id == post.id
        }) else {
            return
        }

        posts[index].isLiked.toggle()

        if posts[index].isLiked {
            posts[index].likes += 1
        } else {
            posts[index].likes -= 1
        }
    }

    // MARK: SEARCH SCREEN

    var searchScreen: some View {

        NavigationStack {
            VStack {

                TextField("Search users or captions", text: $searchText)
                    .textFieldStyle(.roundedBorder)
                    .padding()

                List {
                    ForEach(
                        posts.filter {
                            searchText.isEmpty ||
                            $0.username.localizedCaseInsensitiveContains(searchText) ||
                            $0.caption.localizedCaseInsensitiveContains(searchText)
                        }
                    ) { post in

                        HStack {
                            Text(post.emoji)
                                .font(.largeTitle)

                            VStack(alignment: .leading) {
                                Text(post.username)
                                    .fontWeight(.bold)

                                Text(post.caption)
                                    .font(.caption)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Explore")
        }
    }

    // MARK: CREATE POST SCREEN

    var createPostScreen: some View {

        NavigationStack {

            VStack(spacing: 25) {

                Text("Create New Post")
                    .font(.title)
                    .bold()

                Text(newEmoji)
                    .font(.system(size: 100))
                    .frame(height: 150)

                TextField("Enter an emoji, e.g. 🌄", text: $newEmoji)
                    .textFieldStyle(.roundedBorder)

                TextField("Write a caption...", text: $newCaption)
                    .textFieldStyle(.roundedBorder)

                Button {
                    addPost()
                } label: {
                    Text("Share Post")
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("New Post")
        }
    }

    // MARK: ADD POST FUNCTION

    func addPost() {

        if !newCaption.trimmingCharacters(in: .whitespaces).isEmpty {

            let newPost = Post(
                username: username,
                caption: newCaption,
                emoji: newEmoji.isEmpty ? "📸" : newEmoji,
                likes: 0
            )

            posts.insert(newPost, at: 0)

            newCaption = ""
            newEmoji = "📸"

            selectedTab = 0
        }
    }

    // MARK: COMMENT SCREEN

    var selectedPostBinding: Binding<Post?> {
        Binding(
            get: {
                posts.first(where: { $0.id == selectedPostID })
            },
            set: { newValue in
                selectedPostID = newValue?.id
            }
        )
    }

    func commentScreen(post: Post) -> some View {

        NavigationStack {

            VStack {

                Text(post.username)
                    .font(.headline)
                    .padding()

                List {
                    ForEach(post.comments, id: \.self) { comment in
                        Text(comment)
                    }
                }

                HStack {

                    TextField("Add a comment...", text: $commentText)
                        .textFieldStyle(.roundedBorder)

                    Button("Send") {
                        addComment(post)
                    }
                    .disabled(commentText.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                .padding()
            }
            .navigationTitle("Comments")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    func addComment(_ post: Post) {

        guard let index = posts.firstIndex(where: {
            $0.id == post.id
        }) else {
            return
        }

        let comment = commentText.trimmingCharacters(in: .whitespaces)

        if !comment.isEmpty {
            posts[index].comments.append("\(username): \(comment)")
            commentText = ""
        }
    }

    // MARK: PROFILE SCREEN

    var profileScreen: some View {

        NavigationStack {

            VStack(spacing: 20) {

                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 90))
                    .foregroundColor(.pink)

                Text(username)
                    .font(.title)
                    .bold()

                HStack(spacing: 45) {

                    profileCount(value: "\(posts.filter {
                        $0.username == username
                    }.count)", title: "Posts")

                    profileCount(value: "120", title: "Followers")

                    profileCount(value: "150", title: "Following")
                }

                Divider()

                Text("Welcome to your Instagram profile!")
                    .foregroundColor(.gray)

                Button("Logout") {
                    isLoggedIn = false
                    username = ""
                }
                .foregroundColor(.red)

                Spacer()
            }
            .padding()
            .navigationTitle("Profile")
        }
    }

    func profileCount(value: String, title: String) -> some View {

        VStack {
            Text(value)
                .font(.title2)
                .bold()

            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
        }
    }
}

// MARK: PREVIEW

#Preview {
    ContentView()
}
