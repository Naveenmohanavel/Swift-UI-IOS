swift program for spotify clone app



import SwiftUI

// MARK: - SONG MODEL

struct Song: Identifiable, Hashable {
    let id: String
    let title: String
    let artist: String
    let emoji: String
    let duration: String
}

// MARK: - MAIN APP

struct ContentView: View {

    @State private var userName = ""
    @State private var isLoggedIn = false
    @State private var selectedSong: Song?
    @State private var favourites: Set<String> = []
    @State private var searchText = ""

    let songs = [
        Song(id: "1", title: "Shape of You", artist: "Ed Sheeran", emoji: "🎸", duration: "3:53"),
        Song(id: "2", title: "Perfect", artist: "Ed Sheeran", emoji: "❤️", duration: "4:23"),
        Song(id: "3", title: "Blinding Lights", artist: "The Weeknd", emoji: "🌃", duration: "3:20"),
        Song(id: "4", title: "Levitating", artist: "Dua Lipa", emoji: "✨", duration: "3:23"),
        Song(id: "5", title: "Believer", artist: "Imagine Dragons", emoji: "🔥", duration: "3:24"),
        Song(id: "6", title: "Kesariya", artist: "Arijit Singh", emoji: "🎵", duration: "4:28"),
        Song(id: "7", title: "Why This Kolaveri Di", artist: "Dhanush", emoji: "🎤", duration: "4:09"),
        Song(id: "8", title: "Vaseegara", artist: "Bombay Jayashri", emoji: "🌹", duration: "4:59")
    ]

    var body: some View {
        Group {
            if isLoggedIn {
                mainScreen
            } else {
                loginScreen
            }
        }
        .preferredColorScheme(.dark)
        .tint(.green)
        .sheet(item: $selectedSong) { song in
            PlayerView(songs: songs, initialSong: song)
        }
    }

    // MARK: LOGIN SCREEN

    var loginScreen: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 25) {

                Spacer()

                Image(systemName: "music.note")
                    .font(.system(size: 75))
                    .foregroundColor(.green)

                Text("Spotify")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(.green)

                Text("Millions of songs. One place.")
                    .foregroundColor(.white)

                TextField("Enter your name", text: $userName)
                    .padding()
                    .background(Color.white)
                    .foregroundColor(.black)
                    .cornerRadius(10)

                Button {
                    if !userName.trimmingCharacters(in: .whitespaces).isEmpty {
                        isLoggedIn = true
                    }
                } label: {
                    Text("Continue")
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(30)
                }

                Spacer()
            }
            .padding(30)
        }
    }

    // MARK: MAIN SCREEN

    var mainScreen: some View {
        TabView {

            homeScreen
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            searchScreen
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }

            favouriteScreen
                .tabItem {
                    Label("Liked", systemImage: "heart.fill")
                }

            profileScreen
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
        }
        .background(Color.black)
    }

    // MARK: HOME SCREEN

    var homeScreen: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    Text("Good day, \(userName) 👋")
                        .font(.title2)
                        .bold()

                    Text("Your favourite music")
                        .font(.title)
                        .bold()

                    Text("Recently played")
                        .font(.title2)
                        .bold()

                    ForEach(songs) { song in
                        songRow(song)
                    }

                    Text("Made for you")
                        .font(.title2)
                        .bold()
                        .padding(.top)

                    HStack(spacing: 15) {
                        playlistCard("Daily Mix", emoji: "🎧")
                        playlistCard("Chill Hits", emoji: "🌙")
                    }

                    HStack(spacing: 15) {
                        playlistCard("Tamil Hits", emoji: "🎤")
                        playlistCard("Top Songs", emoji: "🔥")
                    }
                }
                .padding()
            }
            .background(Color.black)
            .navigationTitle("Spotify")
        }
    }

    // MARK: SONG ROW

    func songRow(_ song: Song) -> some View {
        HStack(spacing: 15) {

            Text(song.emoji)
                .font(.system(size: 35))
                .frame(width: 55, height: 55)
                .background(Color.gray.opacity(0.3))
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 5) {
                Text(song.title)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)

                Text(song.artist)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            Button {
                toggleFavourite(song)
            } label: {
                Image(systemName: favourites.contains(song.id)
                      ? "heart.fill" : "heart")
                    .foregroundColor(.green)
            }

            Button {
                selectedSong = song
            } label: {
                Image(systemName: "play.circle.fill")
                    .font(.title2)
                    .foregroundColor(.white)
            }
        }
        .padding(.vertical, 5)
    }

    // MARK: PLAYLIST CARD

    func playlistCard(_ name: String, emoji: String) -> some View {
        Button {
            selectedSong = songs[0]
        } label: {
            VStack {
                Text(emoji)
                    .font(.system(size: 40))

                Text(name)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.gray.opacity(0.25))
            .cornerRadius(12)
        }
    }

    // MARK: SEARCH SCREEN

    var searchScreen: some View {
        NavigationStack {
            List {
                ForEach(
                    songs.filter {
                        searchText.isEmpty ||
                        $0.title.localizedCaseInsensitiveContains(searchText) ||
                        $0.artist.localizedCaseInsensitiveContains(searchText)
                    }
                ) { song in
                    Button {
                        selectedSong = song
                    } label: {
                        songRow(song)
                    }
                    .listRowBackground(Color.black)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.black)
            .searchable(text: $searchText, prompt: "Songs or artists")
            .navigationTitle("Search")
        }
    }

    // MARK: FAVOURITE SCREEN

    var favouriteScreen: some View {
        NavigationStack {
            List {
                ForEach(songs.filter {
                    favourites.contains($0.id)
                }) { song in
                    Button {
                        selectedSong = song
                    } label: {
                        songRow(song)
                    }
                    .listRowBackground(Color.black)
                }

                if favourites.isEmpty {
                    Text("No favourite songs yet.")
                        .foregroundColor(.gray)
                        .listRowBackground(Color.black)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.black)
            .navigationTitle("Liked Songs")
        }
    }

    // MARK: PROFILE SCREEN

    var profileScreen: some View {
        NavigationStack {
            VStack(spacing: 25) {

                Image(systemName: "person.circle.fill")
                    .font(.system(size: 90))
                    .foregroundColor(.green)

                Text(userName)
                    .font(.title)
                    .bold()

                Text("Spotify Demo User")
                    .foregroundColor(.gray)

                Button("Logout") {
                    isLoggedIn = false
                    userName = ""
                    favourites.removeAll()
                }
                .foregroundColor(.green)

                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.black)
            .navigationTitle("Profile")
        }
    }

    // MARK: FAVOURITE FUNCTION

    func toggleFavourite(_ song: Song) {
        if favourites.contains(song.id) {
            favourites.remove(song.id)
        } else {
            favourites.insert(song.id)
        }
    }
}

// MARK: - MUSIC PLAYER

struct PlayerView: View {

    let songs: [Song]

    @State private var currentSong: Song
    @State private var isPlaying = false
    @State private var progress: Double = 0

    init(songs: [Song], initialSong: Song) {
        self.songs = songs
        _currentSong = State(initialValue: initialSong)
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 30) {

                Text("NOW PLAYING")
                    .font(.caption)
                    .foregroundColor(.gray)

                Spacer()

                Text(currentSong.emoji)
                    .font(.system(size: 130))
                    .frame(width: 250, height: 250)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(20)

                VStack(spacing: 8) {
                    Text(currentSong.title)
                        .font(.title)
                        .bold()

                    Text(currentSong.artist)
                        .foregroundColor(.gray)
                }

                VStack {
                    Slider(value: $progress, in: 0...100)
                        .tint(.green)

                    HStack {
                        Text("0:00")
                        Spacer()
                        Text(currentSong.duration)
                    }
                    .font(.caption)
                    .foregroundColor(.gray)
                }

                HStack(spacing: 45) {

                    Button {
                        changeSong(direction: -1)
                    } label: {
                        Image(systemName: "backward.end.fill")
                            .font(.title)
                            .foregroundColor(.white)
                    }

                    Button {
                        isPlaying.toggle()
                    } label: {
                        Image(systemName: isPlaying
                              ? "pause.circle.fill" : "play.circle.fill")
                            .font(.system(size: 65))
                            .foregroundColor(.green)
                    }

                    Button {
                        changeSong(direction: 1)
                    } label: {
                        Image(systemName: "forward.end.fill")
                            .font(.title)
                            .foregroundColor(.white)
                    }
                }

                Spacer()
            }
            .padding(30)
        }
    }

    func changeSong(direction: Int) {
        guard let index = songs.firstIndex(of: currentSong) else {
            return
        }

        let newIndex = (index + direction + songs.count) % songs.count
        currentSong = songs[newIndex]
        progress = 0
        isPlaying = false
    }
}

// MARK: - PREVIEW

#Preview {
    ContentView()
}
