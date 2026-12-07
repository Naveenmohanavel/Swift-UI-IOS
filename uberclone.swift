swift program for uber  clone app:


import SwiftUI

// MARK: - RIDE MODEL

struct Ride: Identifiable {
    let id = UUID()
    let type: String
    let emoji: String
    let price: Double
    let time: String
}

// MARK: - BOOKING MODEL

struct Booking: Identifiable {
    let id = UUID()
    let pickup: String
    let destination: String
    let rideType: String
    let amount: Double
}

// MARK: - MAIN APPLICATION

struct ContentView: View {

    @State private var username = ""
    @State private var isLoggedIn = false

    @State private var pickup = "Current Location"
    @State private var destination = ""

    @State private var selectedRide = "Car"
    @State private var bookings: [Booking] = []

    @State private var showConfirmation = false
    @State private var selectedTab = 0

    let rides = [
        Ride(type: "Bike", emoji: "🏍️", price: 40, time: "3 min"),
        Ride(type: "Auto", emoji: "🛺", price: 70, time: "5 min"),
        Ride(type: "Car", emoji: "🚗", price: 120, time: "7 min")
    ]

    var selectedRideDetails: Ride {
        rides.first(where: { $0.type == selectedRide }) ?? rides[2]
    }

    var body: some View {

        Group {
            if isLoggedIn {
                mainScreen
            } else {
                loginScreen
            }
        }
        .preferredColorScheme(.light)
        .alert("Ride Confirmed!", isPresented: $showConfirmation) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Your \(selectedRide) ride has been booked successfully.")
        }
    }

    // MARK: LOGIN SCREEN

    var loginScreen: some View {

        VStack(spacing: 25) {

            Spacer()

            Text("🚕")
                .font(.system(size: 80))

            Text("Uber")
                .font(.system(size: 45, weight: .bold))

            Text("Go anywhere, anytime.")
                .foregroundColor(.gray)

            TextField("Enter your name", text: $username)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal, 25)

            Button {
                if !username.trimmingCharacters(in: .whitespaces).isEmpty {
                    isLoggedIn = true
                }
            } label: {
                Text("Continue")
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.black)
                    .cornerRadius(12)
            }
            .padding(.horizontal, 25)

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

            historyScreen
                .tabItem {
                    Label("Trips", systemImage: "car.fill")
                }
                .tag(1)

            profileScreen
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
                .tag(2)
        }
        .tint(.black)
    }

    // MARK: HOME SCREEN

    var homeScreen: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    Text("Hello, \(username) 👋")
                        .font(.title2)
                        .bold()

                    Text("Where are you going?")
                        .font(.title)
                        .bold()

                    // MAP SIMULATION

                    ZStack {

                        Color.green.opacity(0.15)

                        VStack(spacing: 12) {

                            Image(systemName: "map.fill")
                                .font(.system(size: 65))
                                .foregroundColor(.green)

                            Text("Your Ride Map")
                                .font(.title3)
                                .bold()

                            Text("Select your pickup and destination")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                    .frame(height: 190)
                    .cornerRadius(15)

                    // PICKUP LOCATION

                    VStack(alignment: .leading, spacing: 10) {

                        Text("Pickup Location")
                            .fontWeight(.semibold)

                        HStack {
                            Image(systemName: "circle.fill")
                                .foregroundColor(.green)

                            TextField("Enter pickup location", text: $pickup)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)

                        Text("Destination")
                            .fontWeight(.semibold)

                        HStack {
                            Image(systemName: "mappin.and.ellipse")
                                .foregroundColor(.red)

                            TextField("Where to?", text: $destination)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                    }

                    // SELECT RIDE

                    Text("Choose your ride")
                        .font(.title2)
                        .bold()

                    ForEach(rides) { ride in

                        Button {
                            selectedRide = ride.type
                        } label: {

                            HStack(spacing: 15) {

                                Text(ride.emoji)
                                    .font(.system(size: 40))

                                VStack(alignment: .leading, spacing: 5) {

                                    Text(ride.type)
                                        .fontWeight(.bold)
                                        .foregroundColor(.black)

                                    Text("Arrives in \(ride.time)")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }

                                Spacer()

                                Text("₹\(Int(ride.price))")
                                    .fontWeight(.bold)
                                    .foregroundColor(.black)

                                if selectedRide == ride.type {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.green)
                                }
                            }
                            .padding()
                            .background(
                                selectedRide == ride.type
                                ? Color.green.opacity(0.15)
                                : Color.gray.opacity(0.08)
                            )
                            .cornerRadius(12)
                        }
                    }

                    // BOOK RIDE

                    VStack(alignment: .leading, spacing: 10) {

                        Text("Estimated Fare")
                            .foregroundColor(.gray)

                        Text("₹\(Int(selectedRideDetails.price))")
                            .font(.largeTitle)
                            .bold()

                        Button {
                            bookRide()
                        } label: {

                            Text("Confirm Ride")
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(.black)
                                .cornerRadius(12)
                        }
                        .disabled(
                            destination.trimmingCharacters(in: .whitespaces).isEmpty ||
                            pickup.trimmingCharacters(in: .whitespaces).isEmpty
                        )
                        .opacity(
                            destination.trimmingCharacters(in: .whitespaces).isEmpty
                            ? 0.5 : 1
                        )
                    }
                }
                .padding()
            }
            .background(Color.white)
            .navigationTitle("Uber")
        }
    }

    // MARK: BOOK RIDE FUNCTION

    func bookRide() {

        let booking = Booking(
            pickup: pickup,
            destination: destination,
            rideType: selectedRide,
            amount: selectedRideDetails.price
        )

        bookings.insert(booking, at: 0)

        destination = ""

        showConfirmation = true
    }

    // MARK: TRIP HISTORY

    var historyScreen: some View {

        NavigationStack {

            List {

                if bookings.isEmpty {

                    Text("No trips booked yet.")
                        .foregroundColor(.gray)

                } else {

                    ForEach(bookings) { booking in

                        VStack(alignment: .leading, spacing: 10) {

                            HStack {
                                Text(booking.rideType == "Bike" ? "🏍️" :
                                     booking.rideType == "Auto" ? "🛺" : "🚗")
                                    .font(.largeTitle)

                                VStack(alignment: .leading) {

                                    Text(booking.rideType + " Ride")
                                        .fontWeight(.bold)

                                    Text("₹\(Int(booking.amount))")
                                        .foregroundColor(.green)
                                }

                                Spacer()
                            }

                            Label(booking.pickup, systemImage: "circle.fill")

                            Label(booking.destination, systemImage: "mappin.circle.fill")
                        }
                        .padding(.vertical, 8)
                    }
                }
            }
            .navigationTitle("My Trips")
        }
    }

    // MARK: PROFILE SCREEN

    var profileScreen: some View {

        NavigationStack {

            VStack(spacing: 20) {

                Image(systemName: "person.circle.fill")
                    .font(.system(size: 90))
                    .foregroundColor(.black)

                Text(username)
                    .font(.title)
                    .bold()

                Text("Uber Demo Account")
                    .foregroundColor(.gray)

                Divider()

                Text("Total Trips: \(bookings.count)")
                    .font(.headline)

                Button("Logout") {
                    isLoggedIn = false
                    username = ""
                    destination = ""
                }
                .foregroundColor(.red)

                Spacer()
            }
            .padding()
            .navigationTitle("My Profile")
        }
    }
}

// MARK: PREVIEW

#Preview {
    ContentView()
}
