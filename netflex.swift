swift program netflex login page:

swift program:


import SwiftUI

// MARK: 1. Movie Model

struct Movie: Identifiable {
    let id: Int
    let title: String
    let description: String
    let imageURL: String
    let category: String
    let year: String
}

// MARK: 2. Sample Movie Data

let sampleMovies: [Movie] = [

    Movie(
        id: 1,
        title: "Stranger Things",
        description: "A group of young friends discovers mysterious supernatural events in their town.",
        imageURL: "https://image.tmdb.org/t/p/w500/x2LSRK2Cm7MZhjluni1msVJ3wDF.jpg",
        category: "Series",
        year: "2025"
    ),

    Movie(
        id: 2,
        title: "Wednesday",
        description: "Wednesday Addams investigates mysterious events at her school.",
        imageURL: "https://image.tmdb.org/t/p/w500/9PFonBhy4cQy7Jz20NpMygczOkv.jpg",
        category: "Series",
        year: "2025"
    ),

    Movie(
        id: 3,
        title: "The Witcher",
        description: "A monster hunter travels through a dangerous fantasy world.",
        imageURL: "https://image.tmdb.org/t/p/w500/7vjaCdMw15FEbXyLQTVa04URsPm.jpg",
        category: "Fantasy",
        year: "2025"
    ),

    Movie(
        id: 4,
        title: "Extraction",
        description: "A skilled mercenary takes on a dangerous rescue mission.",
        imageURL: "https://image.tmdb.org/t/p/w500/nygOUcBKPHFTbxsYRFZVePqgPK6.jpg",
        category: "Action",
        year: "2020"
    ),

    Movie(
        id: 5,
        title: "Enola Holmes",
        description: "A young detective searches for her missing mother.",
        imageURL: "https://image.tmdb.org/t/p/w500/riYInlsq2kf1AWoGm80JQW5dLKp.jpg",
        category: "Mystery",
        year: "2020"
    ),

    Movie(
        id: 6,
        title: "Red Notice",
        description: "An FBI agent works with an art thief on an international adventure.",
        imageURL: "https://image.tmdb.org/t/p/w500/lAXONuqg41NwUMuzMiFvicDET9Y.jpg",
        category: "Action",
        year: "2021"
    )
]

// MARK: 3. Main Application

struct ContentView: View {

    @State private var isLoggedIn = false

    var body: some View {

        if isLoggedIn {

            MainTabView(isLoggedIn: $isLoggedIn)

        } else {

            LoginView(isLoggedIn: $isLoggedIn)
        }
    }
}

// MARK: 4. Login Screen

struct LoginView: View {

    @Binding var isLoggedIn: Bool

    @State private var email = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var errorMessage = ""

    var body: some View {

        NavigationStack {

            ZStack {

                Color.black.ignoresSafeArea()

                VStack(spacing: 22) {

                    Spacer()

                    Text("NETFLIX")
                        .font(.system(size: 42, weight: .heavy))
                        .foregroundColor(.red)

                    Text("Unlimited movies and TV shows")
                        .foregroundColor(.white)
                        .font(.title3)

                    TextField("Email address", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding()
                        .background(Color.gray.opacity(0.25))
                        .foregroundColor(.white)
                        .cornerRadius(8)

                    HStack {

                        Group {
                            if showPassword {
                                TextField("Password", text: $password)
                            } else {
                                SecureField("Password", text: $password)
                            }
                        }
                        .foregroundColor(.white)

                        Button {
                            showPassword.toggle()
                        } label: {
                            Image(systemName: showPassword ? "eye.slash" : "eye")
                                .foregroundColor(.white)
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.25))
                    .cornerRadius(8)

                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.caption)
                    }

                    Button {

                        if email.isEmpty || password.isEmpty {
                            errorMessage = "Please enter email and password"
                        } else {
                            errorMessage = ""
                            isLoggedIn = true
                        }

                    } label: {

                        Text("Sign In")
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(8)
                    }

                    NavigationLink {
                        RegisterView()
                    } label: {
                        Text("New to Netflix? Sign up now.")
                            .foregroundColor(.white)
                    }

                    Spacer()
                }
                .padding(25)
            }
            .toolbar(.hidden, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }
}

// MARK: 5. Register Screen

struct RegisterView: View {

    @State private var name = ""
    @State private var email = ""
    @State private var password = ""

    var body: some View {

        ZStack {

            Color.black.ignoresSafeArea()

            VStack(spacing: 20) {

                Text("Create Account")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                TextField("Full Name", text: $name)
                    .textFieldStyle(.roundedBorder)

                TextField("Email Address", text: $email)
                    .keyboardType(.emailAddress)
                    .textFieldStyle(.roundedBorder)

                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)

                Button("Create Account") {
                    print("Registration demonstration")
                }
                .fontWeight(.bold)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.red)
                .cornerRadius(8)

                Spacer()
            }
            .padding()
        }
        .preferredColorScheme(.dark)
    }
}

// MARK: 6. Main Tab Navigation

struct MainTabView: View {

    @Binding var isLoggedIn: Bool

    @State private var myList: Set<Int> = []

    var body: some View {

        TabView {

            HomeView(myList: $myList)
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }

            MoviesView(myList: $myList)
                .tabItem {
                    Image(systemName: "film")
                    Text("Movies")
                }

            SearchView(myList: $myList)
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Search")
                }

            MyListView(myList: $myList)
                .tabItem {
                    Image(systemName: "bookmark")
                    Text("My List")
                }

            ProfileView(isLoggedIn: $isLoggedIn)
                .tabItem {
                    Image(systemName: "person.circle")
                    Text("Profile")
                }
        }
        .tint(.red)
        .preferredColorScheme(.dark)
    }
}

// MARK: 7. Home Screen

struct HomeView: View {

    @Binding var myList: Set<Int>

    @State private var selectedMovie: Movie? = nil

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 22) {

                    // Header

                    HStack {

                        Text("NETFLIX")
                            .font(.title)
                            .fontWeight(.heavy)
                            .foregroundColor(.red)

                        Spacer()

                        Image(systemName: "bell")
                            .font(.title2)
                    }
                    .padding(.horizontal)

                    // Featured Movie

                    Button {
                        selectedMovie = sampleMovies[0]
                    } label: {

                        ZStack(alignment: .bottomLeading) {

                            AsyncImage(
                                url: URL(string: sampleMovies[0].imageURL)
                            ) { image in

                                image
                                    .resizable()
                                    .scaledToFill()

                            } placeholder: {

                                Rectangle()
                                    .fill(Color.gray.opacity(0.3))
                            }
                            .frame(height: 360)
                            .clipped()

                            LinearGradient(
                                colors: [.clear, .black],
                                startPoint: .center,
                                endPoint: .bottom
                            )

                            VStack(alignment: .leading, spacing: 10) {

                                Text("FEATURED")
                                    .font(.caption)
                                    .fontWeight(.bold)

                                Text(sampleMovies[0].title)
                                    .font(.largeTitle)
                                    .fontWeight(.heavy)

                                Text("Watch the latest entertainment")
                                    .font(.subheadline)

                                Text("▶ Play")
                                    .fontWeight(.bold)
                                    .padding(.horizontal, 25)
                                    .padding(.vertical, 10)
                                    .background(Color.white)
                                    .foregroundColor(.black)
                                    .cornerRadius(5)
                            }
                            .padding()
                            .foregroundColor(.white)
                        }
                        .cornerRadius(12)
                        .padding(.horizontal)
                    }
                    .buttonStyle(.plain)

                    // Movie Sections

                    MovieSection(
                        title: "Popular on Netflix",
                        movies: sampleMovies,
                        myList: $myList
                    )

                    MovieSection(
                        title: "Action Movies",
                        movies: sampleMovies.filter {
                            $0.category == "Action"
                        },
                        myList: $myList
                    )

                    MovieSection(
                        title: "TV Series",
                        movies: sampleMovies.filter {
                            $0.category == "Series"
                        },
                        myList: $myList
                    )
                }
                .padding(.vertical)
            }
            .background(Color.black)
            .toolbar(.hidden, for: .navigationBar)
            .sheet(item: $selectedMovie) { movie in
                MovieDetailView(
                    movie: movie,
                    myList: $myList
                )
            }
        }
    }
}

// MARK: 8. Movie Section

struct MovieSection: View {

    let title: String
    let movies: [Movie]

    @Binding var myList: Set<Int>

    @State private var selectedMovie: Movie? = nil

    var body: some View {

        VStack(alignment: .leading, spacing: 12) {

            Text(title)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {

                HStack(spacing: 12) {

                    ForEach(movies) { movie in

                        Button {
                            selectedMovie = movie
                        } label: {

                            MoviePosterView(movie: movie)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }
        }
        .sheet(item: $selectedMovie) { movie in
            MovieDetailView(
                movie: movie,
                myList: $myList
            )
        }
    }
}

// MARK: 9. Movie Poster

struct MoviePosterView: View {

    let movie: Movie

    var body: some View {

        VStack(alignment: .leading, spacing: 6) {

            AsyncImage(url: URL(string: movie.imageURL)) { image in

                image
                    .resizable()
                    .scaledToFill()

            } placeholder: {

                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .overlay {
                        ProgressView()
                    }
            }
            .frame(width: 125, height: 180)
            .clipped()
            .cornerRadius(8)

            Text(movie.title)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.white)
                .frame(width: 125, alignment: .leading)
                .lineLimit(2)
        }
    }
}

// MARK: 10. Movies Screen

struct MoviesView: View {

    @Binding var myList: Set<Int>

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    Text("Movies & Series")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.horizontal)

                    LazyVGrid(
                        columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ],
                        spacing: 20
                    ) {

                        ForEach(sampleMovies) { movie in

                            NavigationLink {
                                MovieDetailView(
                                    movie: movie,
                                    myList: $myList
                                )
                            } label: {

                                VStack(alignment: .leading, spacing: 8) {

                                    MoviePosterView(movie: movie)

                                    Text(movie.category)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .background(Color.black)
            .navigationTitle("Browse")
        }
    }
}

// MARK: 11. Search Screen

struct SearchView: View {

    @Binding var myList: Set<Int>

    @State private var searchText = ""

    var filteredMovies: [Movie] {

        if searchText.isEmpty {
            return sampleMovies
        }

        return sampleMovies.filter {
            $0.title.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {

        NavigationStack {

            VStack {

                TextField("Search movies and series", text: $searchText)
                    .padding()
                    .background(Color.gray.opacity(0.25))
                    .cornerRadius(8)
                    .padding()

                List(filteredMovies) { movie in

                    NavigationLink {
                        MovieDetailView(
                            movie: movie,
                            myList: $myList
                        )
                    } label: {

                        HStack(spacing: 12) {

                            AsyncImage(
                                url: URL(string: movie.imageURL)
                            ) { image in

                                image
                                    .resizable()
                                    .scaledToFill()

                            } placeholder: {

                                Rectangle()
                                    .fill(Color.gray)
                            }
                            .frame(width: 80, height: 90)
                            .clipped()

                            VStack(alignment: .leading, spacing: 6) {

                                Text(movie.title)
                                    .fontWeight(.bold)

                                Text(movie.category)
                                    .font(.caption)
                                    .foregroundColor(.gray)

                                Text(movie.year)
                                    .font(.caption)
                            }
                        }
                    }
                    .listRowBackground(Color.black)
                }
                .scrollContentBackground(.hidden)
            }
            .background(Color.black)
            .navigationTitle("Search")
        }
    }
}

// MARK: 12. My List Screen

struct MyListView: View {

    @Binding var myList: Set<Int>

    var savedMovies: [Movie] {

        sampleMovies.filter {
            myList.contains($0.id)
        }
    }

    var body: some View {

        NavigationStack {

            ScrollView {

                if savedMovies.isEmpty {

                    VStack(spacing: 15) {

                        Image(systemName: "bookmark")
                            .font(.system(size: 60))

                        Text("Your list is empty")
                            .font(.title2)

                        Text("Add movies to your list to watch later.")
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 100)

                } else {

                    LazyVGrid(
                        columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ],
                        spacing: 20
                    ) {

                        ForEach(savedMovies) { movie in

                            VStack(alignment: .leading) {

                                MoviePosterView(movie: movie)

                                Button("Remove") {
                                    myList.remove(movie.id)
                                }
                                .foregroundColor(.red)
                                .font(.caption)
                            }
                        }
                    }
                    .padding()
                }
            }
            .background(Color.black)
            .navigationTitle("My List")
        }
    }
}

// MARK: 13. Movie Detail Screen

struct MovieDetailView: View {

    let movie: Movie

    @Binding var myList: Set<Int>

    @State private var showPlayMessage = false

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 18) {

                    AsyncImage(url: URL(string: movie.imageURL)) { image in

                        image
                            .resizable()
                            .scaledToFill()

                    } placeholder: {

                        Rectangle()
                            .fill(Color.gray)
                    }
                    .frame(height: 300)
                    .frame(maxWidth: .infinity)
                    .clipped()

                    Text(movie.title)
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    HStack(spacing: 15) {

                        Text(movie.year)

                        Text(movie.category)

                        Text("HD")
                            .fontWeight(.bold)
                    }
                    .foregroundColor(.gray)

                    Text(movie.description)
                        .font(.body)

                    Button {
                        showPlayMessage = true
                    } label: {

                        Label("Play", systemImage: "play.fill")
                            .fontWeight(.bold)
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(8)
                    }

                    Button {

                        if myList.contains(movie.id) {
                            myList.remove(movie.id)
                        } else {
                            myList.insert(movie.id)
                        }

                    } label: {

                        Label(
                            myList.contains(movie.id)
                                ? "Remove from My List"
                                : "Add to My List",
                            systemImage: myList.contains(movie.id)
                                ? "checkmark"
                                : "plus"
                        )
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.gray.opacity(0.4))
                        .cornerRadius(8)
                    }
                }
                .padding()
            }
            .background(Color.black)
            .navigationTitle("Details")
            .navigationBarTitleDisplayMode(.inline)
            .alert("Demo Player", isPresented: $showPlayMessage) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Video playback will be added in a future version.")
            }
        }
    }
}

// MARK: 14. Profile Screen

struct ProfileView: View {

    @Binding var isLoggedIn: Bool

    var body: some View {

        NavigationStack {

            VStack(spacing: 20) {

                Image(systemName: "person.circle.fill")
                    .font(.system(size: 90))
                    .foregroundColor(.red)

                Text("Welcome, User!")
                    .font(.title2)
                    .fontWeight(.bold)

                Text("Your Netflix-style profile")
                    .foregroundColor(.gray)

                Divider()

                Label("Account Settings", systemImage: "gear")
                Label("Help Center", systemImage: "questionmark.circle")
                Label("App Information", systemImage: "info.circle")

                Button {

                    isLoggedIn = false

                } label: {

                    Text("Sign Out")
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(8)
                }
                .padding(.top, 20)

                Spacer()
            }
            .padding()
            .background(Color.black)
            .navigationTitle("Profile")
        }
    }
}

// MARK: 15. Preview

#Preview {
    ContentView()
}


