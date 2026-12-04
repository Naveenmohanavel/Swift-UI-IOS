swift program for BookMyShow login page:


import SwiftUI

// MARK: - Movie Model

struct Movie: Identifiable {
    let id: Int
    let title: String
    let genre: String
    let language: String
    let rating: String
    let duration: String
    let description: String
    let symbol: String
    let colors: [Color]
}

// MARK: - Sample Movies

let sampleMovies: [Movie] = [

    Movie(
        id: 1,
        title: "The Dark Knight",
        genre: "Action / Crime",
        language: "English",
        rating: "9.0/10",
        duration: "2h 32m",
        description: "A superhero faces a dangerous criminal who challenges the city and its people.",
        symbol: "bat.fill",
        colors: [.black, .gray]
    ),

    Movie(
        id: 2,
        title: "Avengers",
        genre: "Action / Adventure",
        language: "English",
        rating: "8.5/10",
        duration: "2h 23m",
        description: "A team of heroes comes together to protect the world from a powerful threat.",
        symbol: "shield.fill",
        colors: [.red, .orange]
    ),

    Movie(
        id: 3,
        title: "Leo",
        genre: "Action / Thriller",
        language: "Tamil",
        rating: "7.5/10",
        duration: "2h 44m",
        description: "An ordinary man is pulled into a dangerous world connected to his past.",
        symbol: "flame.fill",
        colors: [.orange, .red]
    ),

    Movie(
        id: 4,
        title: "Interstellar",
        genre: "Sci-Fi / Drama",
        language: "English",
        rating: "8.7/10",
        duration: "2h 49m",
        description: "A group of explorers travels beyond Earth in search of a future for humanity.",
        symbol: "sparkles",
        colors: [.indigo, .black]
    ),

    Movie(
        id: 5,
        title: "Jawan",
        genre: "Action / Drama",
        language: "Hindi",
        rating: "7.0/10",
        duration: "2h 49m",
        description: "A man takes on a mission to bring attention to important social issues.",
        symbol: "star.fill",
        colors: [.blue, .purple]
    ),

    Movie(
        id: 6,
        title: "Inception",
        genre: "Sci-Fi / Thriller",
        language: "English",
        rating: "8.8/10",
        duration: "2h 28m",
        description: "A skilled team enters dreams to perform a complex and unusual mission.",
        symbol: "brain.head.profile",
        colors: [.teal, .blue]
    )
]

// MARK: - Main Content View

struct ContentView: View {

    @State private var isLoggedIn = false
    @State private var userName = ""
    @State private var mobileNumber = ""

    var body: some View {

        Group {

            if isLoggedIn {

                MainTabView(
                    userName: userName,
                    mobileNumber: mobileNumber,
                    isLoggedIn: $isLoggedIn
                )

            } else {

                LoginView(
                    userName: $userName,
                    mobileNumber: $mobileNumber,
                    isLoggedIn: $isLoggedIn
                )
            }
        }
        .tint(.red)
    }
}

// MARK: - Login Screen

struct LoginView: View {

    @Binding var userName: String
    @Binding var mobileNumber: String
    @Binding var isLoggedIn: Bool

    @State private var errorMessage = ""

    var body: some View {

        VStack(spacing: 25) {

            Spacer()

            Image(systemName: "ticket.fill")
                .font(.system(size: 80))
                .foregroundColor(.red)

            Text("BookMyShow")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.red)

            Text("Your entertainment destination")
                .foregroundColor(.secondary)

            VStack(spacing: 15) {

                TextField("Enter your name", text: $userName)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.words)

                TextField("Enter mobile number", text: $mobileNumber)
                    .keyboardType(.phonePad)
                    .textFieldStyle(.roundedBorder)
            }
            .padding(.horizontal, 30)

            Button {

                if userName.trimmingCharacters(in: .whitespaces).isEmpty ||
                    mobileNumber.trimmingCharacters(in: .whitespaces).isEmpty {

                    errorMessage = "Please enter your details."

                } else {

                    isLoggedIn = true
                }

            } label: {

                Text("Continue")
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(12)
            }
            .padding(.horizontal, 30)

            Text(errorMessage)
                .foregroundColor(.red)
                .font(.caption)

            Text("Demo login - no OTP verification")
                .font(.caption)
                .foregroundColor(.secondary)

            Spacer()
        }
        .padding()
    }
}

// MARK: - Main Tab Navigation

struct MainTabView: View {

    var userName: String
    var mobileNumber: String

    @Binding var isLoggedIn: Bool

    var body: some View {

        TabView {

            NavigationStack {
                HomeView()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }

            NavigationStack {
                SearchView()
            }
            .tabItem {
                Image(systemName: "magnifyingglass")
                Text("Search")
            }

            NavigationStack {
                MyBookingsView()
            }
            .tabItem {
                Image(systemName: "ticket.fill")
                Text("Bookings")
            }

            NavigationStack {
                ProfileView(
                    userName: userName,
                    mobileNumber: mobileNumber,
                    isLoggedIn: $isLoggedIn
                )
            }
            .tabItem {
                Image(systemName: "person.fill")
                Text("Profile")
            }
        }
    }
}

// MARK: - Movie Poster

struct MoviePoster: View {

    var movie: Movie

    var body: some View {

        ZStack {

            LinearGradient(
                colors: movie.colors,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: 12) {

                Image(systemName: movie.symbol)
                    .font(.system(size: 55))
                    .foregroundColor(.white)

                Text(movie.title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 5)
            }
        }
        .frame(width: 145, height: 205)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

// MARK: - Home Screen

struct HomeView: View {

    @State private var selectedCategory = "All"

    let categories = [
        "All", "Action", "Drama", "Comedy", "Thriller"
    ]

    var filteredMovies: [Movie] {

        if selectedCategory == "All" {
            return sampleMovies
        }

        return sampleMovies.filter {
            $0.genre.localizedCaseInsensitiveContains(selectedCategory)
        }
    }

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 22) {

                HStack {

                    VStack(alignment: .leading) {

                        Text("Hello!")
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        Text("Welcome to BookMyShow")
                            .font(.title2)
                            .fontWeight(.bold)
                    }

                    Spacer()

                    Image(systemName: "location.fill")
                        .foregroundColor(.red)

                    Text("Coimbatore")
                        .font(.caption)
                }

                // Promotional Banner

                ZStack {

                    LinearGradient(
                        colors: [.red, .orange],
                        startPoint: .leading,
                        endPoint: .trailing
                    )

                    VStack(alignment: .leading, spacing: 8) {

                        Text("MOVIE TIME!")
                            .font(.title)
                            .fontWeight(.black)

                        Text("Find your next favourite movie.")
                            .font(.subheadline)

                        Image(systemName: "film.fill")
                            .font(.largeTitle)
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                }
                .frame(height: 145)
                .cornerRadius(16)

                // Categories

                Text("Browse Categories")
                    .font(.title3)
                    .fontWeight(.bold)

                ScrollView(.horizontal, showsIndicators: false) {

                    HStack(spacing: 10) {

                        ForEach(categories, id: \.self) { category in

                            Button {
                                selectedCategory = category
                            } label: {

                                Text(category)
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                    .padding(.horizontal, 18)
                                    .padding(.vertical, 10)
                                    .background(
                                        selectedCategory == category
                                        ? Color.red
                                        : Color(.systemGray5)
                                    )
                                    .foregroundColor(
                                        selectedCategory == category
                                        ? .white
                                        : .primary
                                    )
                                    .cornerRadius(20)
                            }
                        }
                    }
                }

                // Movies

                Text("Recommended Movies")
                    .font(.title3)
                    .fontWeight(.bold)

                LazyVGrid(
                    columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ],
                    spacing: 20
                ) {

                    ForEach(filteredMovies) { movie in

                        NavigationLink {
                            MovieDetailView(movie: movie)
                        } label: {

                            VStack(alignment: .leading, spacing: 8) {

                                MoviePoster(movie: movie)

                                Text(movie.title)
                                    .font(.headline)
                                    .foregroundColor(.primary)
                                    .lineLimit(1)

                                Text(movie.genre)
                                    .font(.caption)
                                    .foregroundColor(.secondary)

                                Label(
                                    movie.rating,
                                    systemImage: "star.fill"
                                )
                                .font(.caption)
                                .foregroundColor(.orange)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("BookMyShow")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Search Screen

struct SearchView: View {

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

        List {

            ForEach(filteredMovies) { movie in

                NavigationLink {
                    MovieDetailView(movie: movie)
                } label: {

                    HStack(spacing: 15) {

                        MoviePoster(movie: movie)
                            .frame(width: 75, height: 100)
                            .clipped()

                        VStack(alignment: .leading, spacing: 7) {

                            Text(movie.title)
                                .font(.headline)

                            Text(movie.genre)
                                .font(.subheadline)
                                .foregroundColor(.secondary)

                            Text(movie.language)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
        }
        .searchable(text: $searchText, prompt: "Search movies")
        .navigationTitle("Search Movies")
    }
}

// MARK: - Movie Details

struct MovieDetailView: View {

    var movie: Movie

    let theatres = [
        "PVR Cinemas",
        "INOX Movies",
        "KG Cinemas",
        "Broadway Cinemas"
    ]

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 18) {

                MoviePoster(movie: movie)
                    .frame(maxWidth: .infinity)
                    .frame(height: 300)
                    .clipped()

                Text(movie.title)
                    .font(.largeTitle)
                    .fontWeight(.bold)

                HStack {

                    Label(movie.rating, systemImage: "star.fill")
                        .foregroundColor(.orange)

                    Text(movie.genre)

                    Text(movie.language)
                }
                .font(.subheadline)
                .foregroundColor(.secondary)

                Text("Duration: \(movie.duration)")
                    .font(.subheadline)

                Text("About the Movie")
                    .font(.title3)
                    .fontWeight(.bold)

                Text(movie.description)
                    .foregroundColor(.secondary)

                Divider()

                Text("Select a Theatre")
                    .font(.title3)
                    .fontWeight(.bold)

                ForEach(theatres, id: \.self) { theatre in

                    NavigationLink {
                        ShowTimeView(
                            movie: movie,
                            theatre: theatre
                        )
                    } label: {

                        HStack {

                            VStack(alignment: .leading, spacing: 5) {

                                Text(theatre)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.primary)

                                Text("Coimbatore")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }

                            Spacer()

                            Image(systemName: "chevron.right")
                                .foregroundColor(.red)
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Movie Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Show Time Selection

struct ShowTimeView: View {

    var movie: Movie
    var theatre: String

    let showTimes = [
        "10:00 AM",
        "1:30 PM",
        "4:30 PM",
        "7:30 PM",
        "10:00 PM"
    ]

    var body: some View {

        VStack(alignment: .leading, spacing: 20) {

            Text(movie.title)
                .font(.title2)
                .fontWeight(.bold)

            Text(theatre)
                .foregroundColor(.secondary)

            Text("Select Show Time")
                .font(.title3)
                .fontWeight(.bold)

            ForEach(showTimes, id: \.self) { time in

                NavigationLink {

                    SeatSelectionView(
                        movie: movie,
                        theatre: theatre,
                        showTime: time
                    )

                } label: {

                    HStack {

                        Text(time)
                            .fontWeight(.semibold)

                        Spacer()

                        Text("₹180 onwards")
                            .font(.caption)
                            .foregroundColor(.green)

                        Image(systemName: "chevron.right")
                            .foregroundColor(.red)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                }
                .foregroundColor(.primary)
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Show Timings")
    }
}

// MARK: - Seat Selection

struct SeatSelectionView: View {

    var movie: Movie
    var theatre: String
    var showTime: String

    @State private var selectedSeats: Set<Int> = []
    @State private var showConfirmation = false

    let rows = ["A", "B", "C", "D", "E"]
    let seatsPerRow = 8
    let ticketPrice = 180.0

    var totalPrice: Double {
        Double(selectedSeats.count) * ticketPrice
    }

    func seatName(_ number: Int) -> String {

        let row = rows[number / seatsPerRow]
        let seat = (number % seatsPerRow) + 1

        return "\(row)\(seat)"
    }

    func isBooked(_ number: Int) -> Bool {

        return number == 3 || number == 12 || number == 21
    }

    var body: some View {

        VStack(spacing: 20) {

            Text(movie.title)
                .font(.title2)
                .fontWeight(.bold)

            Text(theatre + " • " + showTime)
                .font(.subheadline)
                .foregroundColor(.secondary)

            Text("SCREEN THIS WAY")
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.secondary)

            RoundedRectangle(cornerRadius: 30)
                .fill(Color.gray.opacity(0.5))
                .frame(height: 6)
                .padding(.horizontal, 35)

            VStack(spacing: 12) {

                ForEach(0..<rows.count, id: \.self) { row in

                    HStack(spacing: 8) {

                        Text(rows[row])
                            .font(.caption)
                            .frame(width: 18)

                        ForEach(0..<seatsPerRow, id: \.self) { column in

                            let number = row * seatsPerRow + column

                            Button {

                                if !isBooked(number) {

                                    if selectedSeats.contains(number) {
                                        selectedSeats.remove(number)
                                    } else {
                                        selectedSeats.insert(number)
                                    }
                                }

                            } label: {

                                Text("\(column + 1)")
                                    .font(.caption2)
                                    .frame(width: 30, height: 30)
                                    .background(seatColor(number))
                                    .foregroundColor(
                                        isBooked(number) ||
                                        selectedSeats.contains(number)
                                        ? .white
                                        : .green
                                    )
                                    .cornerRadius(6)
                            }
                            .disabled(isBooked(number))
                        }
                    }
                }
            }

            HStack(spacing: 15) {

                legend(color: .green, title: "Available")
                legend(color: .red, title: "Booked")
                legend(color: .blue, title: "Selected")
            }
            .font(.caption)

            Spacer()

            Text("Selected Seats: \(selectedSeats.count)")
                .fontWeight(.semibold)

            Text("Total: ₹\(totalPrice, specifier: "%.0f")")
                .font(.title2)
                .fontWeight(.bold)

            Button {

                if !selectedSeats.isEmpty {
                    showConfirmation = true
                }

            } label: {

                Text("Confirm Booking")
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        selectedSeats.isEmpty ? Color.gray : Color.red
                    )
                    .cornerRadius(12)
            }
            .disabled(selectedSeats.isEmpty)
        }
        .padding()
        .navigationTitle("Select Seats")
        .alert("Booking Confirmed!", isPresented: $showConfirmation) {

            Button("Done", role: .cancel) { }

        } message: {

            Text(
                "\(movie.title)\nSeats: \(selectedSeats.map { seatName($0) }.sorted().joined(separator: ", "))\nTotal: ₹\(totalPrice, specifier: "%.0f")"
            )
        }
    }

    func seatColor(_ number: Int) -> Color {

        if isBooked(number) {
            return .red
        }

        if selectedSeats.contains(number) {
            return .blue
        }

        return .green.opacity(0.15)
    }

    func legend(color: Color, title: String) -> some View {

        HStack(spacing: 4) {

            Circle()
                .fill(color)
                .frame(width: 10, height: 10)

            Text(title)
        }
    }
}

// MARK: - My Bookings

struct MyBookingsView: View {

    var body: some View {

        VStack(spacing: 15) {

            Image(systemName: "ticket")
                .font(.system(size: 65))
                .foregroundColor(.red)

            Text("My Bookings")
                .font(.title)
                .fontWeight(.bold)

            Text("Your booking history will appear here.")
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            Text("Demo note: confirmed bookings are shown in the confirmation alert only.")
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
        .navigationTitle("My Bookings")
    }
}

// MARK: - Profile Screen

struct ProfileView: View {

    var userName: String
    var mobileNumber: String

    @Binding var isLoggedIn: Bool

    var body: some View {

        List {

            Section {

                HStack(spacing: 15) {

                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.red)

                    VStack(alignment: .leading, spacing: 5) {

                        Text(userName)
                            .font(.headline)

                        Text(mobileNumber)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.vertical, 10)
            }

            Section("Account") {

                Label("Personal Information", systemImage: "person")
                Label("Notifications", systemImage: "bell")
                Label("Help & Support", systemImage: "questionmark.circle")
                Label("Terms and Conditions", systemImage: "doc.text")
            }

            Section {

                Button(role: .destructive) {

                    isLoggedIn = false

                } label: {

                    Label(
                        "Logout",
                        systemImage: "rectangle.portrait.and.arrow.right"
                    )
                }
            }
        }
        .navigationTitle("Profile")
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
