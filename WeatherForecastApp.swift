Weather Forecast App:


import SwiftUI

// MARK: - Weather Model

struct WeatherDay: Identifiable {
    let id = UUID()
    let day: String
    let icon: String
    let temperature: Double
}

struct HourlyWeather: Identifiable {
    let id = UUID()
    let time: String
    let icon: String
    let temperature: Double
}

// MARK: - Main Content View

struct ContentView: View {

    @State private var city = "Chennai"
    @State private var searchText = ""
    @State private var isCelsius = true

    @State private var temperature = 32.0
    @State private var condition = "Partly Cloudy"
    @State private var humidity = 65
    @State private var windSpeed = 12
    @State private var visibility = 10

    let cities = [
        "Chennai",
        "Coimbatore",
        "Bangalore",
        "Mumbai",
        "Delhi",
        "Hyderabad",
        "Kochi",
        "Pune"
    ]

    let hourlyForecast = [
        HourlyWeather(time: "Now", icon: "cloud.sun.fill", temperature: 32),
        HourlyWeather(time: "11 AM", icon: "sun.max.fill", temperature: 33),
        HourlyWeather(time: "12 PM", icon: "sun.max.fill", temperature: 35),
        HourlyWeather(time: "1 PM", icon: "cloud.sun.fill", temperature: 34),
        HourlyWeather(time: "2 PM", icon: "cloud.fill", temperature: 31)
    ]

    let weeklyForecast = [
        WeatherDay(day: "Monday", icon: "sun.max.fill", temperature: 33),
        WeatherDay(day: "Tuesday", icon: "cloud.sun.fill", temperature: 31),
        WeatherDay(day: "Wednesday", icon: "cloud.rain.fill", temperature: 29),
        WeatherDay(day: "Thursday", icon: "cloud.fill", temperature: 30),
        WeatherDay(day: "Friday", icon: "sun.max.fill", temperature: 34),
        WeatherDay(day: "Saturday", icon: "cloud.sun.fill", temperature: 32),
        WeatherDay(day: "Sunday", icon: "sun.max.fill", temperature: 35)
    ]

    // MARK: - Temperature Conversion

    func displayTemperature(_ value: Double) -> String {

        if isCelsius {
            return "\(Int(value))°"
        } else {
            let fahrenheit = (value * 9 / 5) + 32
            return "\(Int(fahrenheit))°"
        }
    }

    var body: some View {

        NavigationView {

            ZStack {

                LinearGradient(
                    colors: [
                        Color.blue,
                        Color.cyan,
                        Color.white
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                ScrollView {

                    VStack(spacing: 25) {

                        // MARK: Search City

                        HStack {

                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.white)

                            TextField(
                                "Search city",
                                text: $searchText
                            )
                            .foregroundColor(.white)
                            .autocorrectionDisabled()

                            Button("Search") {
                                searchCity()
                            }
                            .foregroundColor(.white)
                            .fontWeight(.bold)
                        }
                        .padding()
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(15)

                        // MARK: City Name

                        VStack(spacing: 8) {

                            Text(city)
                                .font(.largeTitle)
                                .fontWeight(.bold)

                            Text(condition)
                                .font(.title3)

                            Image(systemName: "cloud.sun.fill")
                                .font(.system(size: 90))
                                .foregroundColor(.yellow)
                                .padding()

                            Text(displayTemperature(temperature))
                                .font(.system(size: 65))
                                .fontWeight(.light)

                            Text("Feels like \(displayTemperature(temperature + 2))")
                                .font(.headline)
                        }
                        .foregroundColor(.white)

                        // MARK: Temperature Unit

                        HStack {

                            Text("Temperature Unit")
                                .fontWeight(.semibold)

                            Spacer()

                            Button("°C") {
                                isCelsius = true
                            }
                            .padding(10)
                            .background(
                                isCelsius
                                ? Color.blue
                                : Color.white.opacity(0.2)
                            )
                            .cornerRadius(8)

                            Button("°F") {
                                isCelsius = false
                            }
                            .padding(10)
                            .background(
                                !isCelsius
                                ? Color.blue
                                : Color.white.opacity(0.2)
                            )
                            .cornerRadius(8)
                        }
                        .foregroundColor(.white)

                        // MARK: Weather Details

                        VStack(alignment: .leading, spacing: 15) {

                            Text("Today's Weather")
                                .font(.title2)
                                .fontWeight(.bold)

                            HStack {

                                weatherDetail(
                                    icon: "humidity.fill",
                                    title: "Humidity",
                                    value: "\(humidity)%"
                                )

                                weatherDetail(
                                    icon: "wind",
                                    title: "Wind Speed",
                                    value: "\(windSpeed) km/h"
                                )
                            }

                            HStack {

                                weatherDetail(
                                    icon: "eye.fill",
                                    title: "Visibility",
                                    value: "\(visibility) km"
                                )

                                weatherDetail(
                                    icon: "sunrise.fill",
                                    title: "Sunrise",
                                    value: "06:05 AM"
                                )
                            }

                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)

                        // MARK: Hourly Forecast

                        VStack(alignment: .leading, spacing: 15) {

                            Text("Hourly Forecast")
                                .font(.title2)
                                .fontWeight(.bold)

                            ScrollView(.horizontal, showsIndicators: false) {

                                HStack(spacing: 20) {

                                    ForEach(hourlyForecast) { item in

                                        VStack(spacing: 12) {

                                            Text(item.time)
                                                .font(.caption)

                                            Image(systemName: item.icon)
                                                .font(.title)
                                                .foregroundColor(.orange)

                                            Text(displayTemperature(item.temperature))
                                                .fontWeight(.bold)
                                        }
                                        .frame(width: 65)
                                    }
                                }
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)

                        // MARK: Weekly Forecast

                        VStack(alignment: .leading, spacing: 15) {

                            Text("7-Day Forecast")
                                .font(.title2)
                                .fontWeight(.bold)

                            ForEach(weeklyForecast) { day in

                                HStack {

                                    Text(day.day)
                                        .frame(width: 105, alignment: .leading)

                                    Image(systemName: day.icon)
                                        .font(.title3)
                                        .foregroundColor(.orange)

                                    Spacer()

                                    Text(displayTemperature(day.temperature))
                                        .fontWeight(.bold)
                                }
                                .padding(.vertical, 8)
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)

                    }
                    .padding()
                }
            }
            .navigationTitle("Weather App")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    // MARK: - Weather Details Component

    func weatherDetail(
        icon: String,
        title: String,
        value: String
    ) -> some View {

        HStack(spacing: 10) {

            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)

            VStack(alignment: .leading, spacing: 5) {

                Text(title)
                    .font(.caption)
                    .foregroundColor(.gray)

                Text(value)
                    .font(.headline)
                    .foregroundColor(.black)
            }

            Spacer()
        }
        .frame(maxWidth: .infinity)
        .padding(8)
    }

    // MARK: - Search City Function

    func searchCity() {

        let enteredCity = searchText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        if let matchedCity = cities.first(where: {
            $0.localizedCaseInsensitiveCompare(enteredCity) == .orderedSame
        }) {

            city = matchedCity
            searchText = ""

            // Sample weather values for demonstration

            switch matchedCity {

            case "Chennai":
                temperature = 32
                condition = "Partly Cloudy"
                humidity = 65
                windSpeed = 12

            case "Coimbatore":
                temperature = 28
                condition = "Sunny"
                humidity = 55
                windSpeed = 10

            case "Bangalore":
                temperature = 26
                condition = "Cloudy"
                humidity = 60
                windSpeed = 15

            case "Mumbai":
                temperature = 30
                condition = "Humid"
                humidity = 75
                windSpeed = 18

            case "Delhi":
                temperature = 25
                condition = "Clear Sky"
                humidity = 40
                windSpeed = 8

            case "Hyderabad":
                temperature = 31
                condition = "Sunny"
                humidity = 50
                windSpeed = 11

            case "Kochi":
                temperature = 29
                condition = "Rainy"
                humidity = 80
                windSpeed = 14

            default:
                temperature = 27
                condition = "Partly Cloudy"
                humidity = 55
                windSpeed = 10
            }

        } else {

            searchText = ""
        }
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
