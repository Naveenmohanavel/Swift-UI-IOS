swift program for doctor appointment app:


import SwiftUI

// MARK: - Doctor Model

struct Doctor: Identifiable {
    let id = UUID()
    let name: String
    let speciality: String
    let experience: String
    let fee: Int
    let rating: String
    let image: String
}

// MARK: - Main Content View

struct ContentView: View {

    @State private var selectedTab = 0

    @State private var doctors = [
        Doctor(
            name: "Dr. Arjun Kumar",
            speciality: "Cardiologist",
            experience: "10 Years Experience",
            fee: 500,
            rating: "4.9",
            image: "heart.fill"
        ),
        Doctor(
            name: "Dr. Priya Sharma",
            speciality: "Dermatologist",
            experience: "8 Years Experience",
            fee: 400,
            rating: "4.8",
            image: "cross.case.fill"
        ),
        Doctor(
            name: "Dr. Rahul Verma",
            speciality: "Dentist",
            experience: "6 Years Experience",
            fee: 300,
            rating: "4.7",
            image: "mouth.fill"
        ),
        Doctor(
            name: "Dr. Sneha Reddy",
            speciality: "Neurologist",
            experience: "12 Years Experience",
            fee: 600,
            rating: "4.9",
            image: "brain.head.profile"
        )
    ]

    @State private var appointments: [String] = []

    var body: some View {

        TabView(selection: $selectedTab) {

            HomeView(
                doctors: doctors,
                appointments: $appointments
            )
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }
            .tag(0)

            MyAppointmentsView(
                appointments: appointments
            )
            .tabItem {
                Image(systemName: "calendar")
                Text("Appointments")
            }
            .tag(1)

            ProfileView()
            .tabItem {
                Image(systemName: "person.fill")
                Text("Profile")
            }
            .tag(2)
        }
        .tint(.blue)
    }
}

// MARK: - Home Screen

struct HomeView: View {

    let doctors: [Doctor]

    @Binding var appointments: [String]

    @State private var searchText = ""

    var filteredDoctors: [Doctor] {
        if searchText.isEmpty {
            return doctors
        }

        return doctors.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            $0.speciality.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {

        NavigationView {

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    // Welcome Section

                    VStack(alignment: .leading, spacing: 8) {

                        Text("Hello, Welcome!")
                            .font(.title2)
                            .fontWeight(.bold)

                        Text("Find your doctor and book an appointment")
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()

                    // Search Bar

                    HStack {

                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)

                        TextField("Search doctors or speciality", text: $searchText)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    .padding(.horizontal)

                    // Specialities

                    Text("Medical Specialities")
                        .font(.title3)
                        .fontWeight(.bold)
                        .padding(.horizontal)

                    HStack(spacing: 15) {

                        specialityItem("Heart", icon: "heart.fill", color: .red)

                        specialityItem("Skin", icon: "cross.case.fill", color: .orange)

                        specialityItem("Dental", icon: "mouth.fill", color: .blue)

                        specialityItem("Brain", icon: "brain.head.profile", color: .purple)
                    }
                    .padding(.horizontal)

                    // Doctor List

                    Text("Available Doctors")
                        .font(.title3)
                        .fontWeight(.bold)
                        .padding(.horizontal)

                    ForEach(filteredDoctors) { doctor in

                        NavigationLink(
                            destination: DoctorDetailsView(
                                doctor: doctor,
                                appointments: $appointments
                            )
                        ) {

                            DoctorCard(doctor: doctor)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.bottom)
            }
            .navigationTitle("HealthCare")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    func specialityItem(
        _ title: String,
        icon: String,
        color: Color
    ) -> some View {

        VStack(spacing: 8) {

            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
                .frame(width: 55, height: 55)
                .background(color.opacity(0.12))
                .cornerRadius(15)

            Text(title)
                .font(.caption)
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Doctor Card

struct DoctorCard: View {

    let doctor: Doctor

    var body: some View {

        HStack(spacing: 15) {

            Image(systemName: doctor.image)
                .font(.largeTitle)
                .foregroundColor(.blue)
                .frame(width: 70, height: 70)
                .background(Color.blue.opacity(0.1))
                .cornerRadius(15)

            VStack(alignment: .leading, spacing: 6) {

                Text(doctor.name)
                    .font(.headline)
                    .foregroundColor(.primary)

                Text(doctor.speciality)
                    .font(.subheadline)
                    .foregroundColor(.gray)

                Text(doctor.experience)
                    .font(.caption)
                    .foregroundColor(.gray)

                HStack {

                    Image(systemName: "star.fill")
                        .foregroundColor(.orange)

                    Text(doctor.rating)
                        .foregroundColor(.primary)

                    Spacer()

                    Text("₹\(doctor.fee)")
                        .fontWeight(.bold)
                        .foregroundColor(.green)
                }
                .font(.caption)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(15)
        .padding(.horizontal)
    }
}

// MARK: - Doctor Details

struct DoctorDetailsView: View {

    let doctor: Doctor

    @Binding var appointments: [String]

    @State private var appointmentDate = Date()

    @State private var selectedTime = "10:00 AM"

    @State private var showAlert = false

    let timeSlots = [
        "09:00 AM",
        "10:00 AM",
        "11:00 AM",
        "12:00 PM",
        "02:00 PM",
        "03:00 PM",
        "04:00 PM",
        "05:00 PM"
    ]

    var body: some View {

        ScrollView {

            VStack(spacing: 20) {

                // Doctor Information

                Image(systemName: doctor.image)
                    .font(.system(size: 65))
                    .foregroundColor(.blue)
                    .frame(width: 120, height: 120)
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(25)

                Text(doctor.name)
                    .font(.title2)
                    .fontWeight(.bold)

                Text(doctor.speciality)
                    .foregroundColor(.gray)

                HStack {

                    Label(doctor.rating, systemImage: "star.fill")

                    Text(doctor.experience)

                }
                .font(.subheadline)
                .foregroundColor(.orange)

                Text("Consultation Fee: ₹\(doctor.fee)")
                    .font(.headline)
                    .foregroundColor(.green)

                Divider()

                // Date Selection

                Text("Select Appointment Date")
                    .font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)

                DatePicker(
                    "Appointment Date",
                    selection: $appointmentDate,
                    in: Date()...,
                    displayedComponents: .date
                )
                .datePickerStyle(.graphical)

                Divider()

                // Time Selection

                Text("Select Appointment Time")
                    .font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)

                LazyVGrid(
                    columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ],
                    spacing: 12
                ) {

                    ForEach(timeSlots, id: \.self) { time in

                        Button {

                            selectedTime = time

                        } label: {

                            Text(time)
                                .fontWeight(.medium)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    selectedTime == time
                                    ? Color.blue
                                    : Color(.systemGray6)
                                )
                                .foregroundColor(
                                    selectedTime == time
                                    ? .white
                                    : .primary
                                )
                                .cornerRadius(10)
                        }
                    }
                }

                // Book Button

                Button {

                    let formatter = DateFormatter()
                    formatter.dateStyle = .medium

                    let date = formatter.string(from: appointmentDate)

                    let booking = "\(doctor.name) | \(doctor.speciality) | \(date) | \(selectedTime) | ₹\(doctor.fee)"

                    appointments.append(booking)

                    showAlert = true

                } label: {

                    Text("Book Appointment")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                }
                .padding(.top)

            }
            .padding()
        }
        .navigationTitle("Doctor Details")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Appointment Booked!", isPresented: $showAlert) {

            Button("OK", role: .cancel) { }

        } message: {

            Text("Your appointment has been added successfully.")
        }
    }
}

// MARK: - My Appointments

struct MyAppointmentsView: View {

    let appointments: [String]

    var body: some View {

        NavigationView {

            Group {

                if appointments.isEmpty {

                    VStack(spacing: 15) {

                        Image(systemName: "calendar.badge.clock")
                            .font(.system(size: 55))
                            .foregroundColor(.gray)

                        Text("No Appointments Yet")
                            .font(.headline)

                        Text("Your booked appointments will appear here.")
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    .padding()

                } else {

                    List {

                        ForEach(
                            Array(appointments.enumerated()),
                            id: \.offset
                        ) { index, appointment in

                            VStack(alignment: .leading, spacing: 8) {

                                Text("Appointment \(index + 1)")
                                    .font(.headline)

                                Text(appointment)
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            .padding(.vertical, 8)
                        }
                    }
                }
            }
            .navigationTitle("My Appointments")
        }
    }
}

// MARK: - Profile Screen

struct ProfileView: View {

    var body: some View {

        NavigationView {

            VStack(spacing: 20) {

                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 100))
                    .foregroundColor(.blue)

                Text("Patient Profile")
                    .font(.title2)
                    .fontWeight(.bold)

                Text("Welcome to HealthCare App")
                    .foregroundColor(.gray)

                Divider()

                profileItem("Personal Information", icon: "person")

                profileItem("Notifications", icon: "bell")

                profileItem("Help & Support", icon: "questionmark.circle")

                profileItem("About Application", icon: "info.circle")

                Spacer()
            }
            .padding()
            .navigationTitle("My Profile")
        }
    }

    func profileItem(_ title: String, icon: String) -> some View {

        HStack {

            Image(systemName: icon)
                .foregroundColor(.blue)

            Text(title)

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(10)
    }
}

// MARK: - App Entry Point

#Preview {
    ContentView()
}
