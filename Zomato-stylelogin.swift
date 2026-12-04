swift program for Zomato-style login page:


import SwiftUI

struct Restaurant: Identifiable {
    let id = UUID()
    let name: String
    let cuisine: String
    let rating: String
    let price: String
    let emoji: String
}

struct Food: Identifiable {
    let id = UUID()
    let name: String
    let price: Int
    let emoji: String
}

struct ContentView: View {

    @State private var isLoggedIn = false
    @State private var userName = ""
    @State private var selectedTab = 0
    @State private var selectedRestaurant: Restaurant?
    @State private var cart: [String: Int] = [:]
    @State private var orders: [String] = []
    @State private var showCheckout = false

    let restaurants = [
        Restaurant(name: "Pizza Paradise", cuisine: "Pizza, Italian", rating: "4.5", price: "₹250 for two", emoji: "🍕"),
        Restaurant(name: "Burger House", cuisine: "Burgers, Fast Food", rating: "4.3", price: "₹200 for two", emoji: "🍔"),
        Restaurant(name: "South Indian Kitchen", cuisine: "Dosa, Idli", rating: "4.6", price: "₹150 for two", emoji: "🥞"),
        Restaurant(name: "Spicy Biryani", cuisine: "Biryani, Indian", rating: "4.7", price: "₹300 for two", emoji: "🍛")
    ]

    let foods = [
        Food(name: "Chicken Biryani", price: 180, emoji: "🍛"),
        Food(name: "Veg Fried Rice", price: 120, emoji: "🍚"),
        Food(name: "Paneer Pizza", price: 220, emoji: "🍕"),
        Food(name: "Cheese Burger", price: 150, emoji: "🍔"),
        Food(name: "Masala Dosa", price: 80, emoji: "🥞"),
        Food(name: "French Fries", price: 100, emoji: "🍟")
    ]

    var total: Int {
        foods.reduce(0) { result, food in
            result + food.price * (cart[food.name] ?? 0)
        }
    }

    var body: some View {
        Group {
            if !isLoggedIn {
                loginScreen
            } else {
                mainScreen
            }
        }
        .preferredColorScheme(.light)
    }

    // MARK: LOGIN

    var loginScreen: some View {
        VStack(spacing: 25) {
            Spacer()

            Text("🍽️")
                .font(.system(size: 75))

            Text("zomato")
                .font(.system(size: 42, weight: .bold))
                .foregroundColor(.red)

            Text("Discover the best food near you")
                .foregroundColor(.gray)

            TextField("Enter your name", text: $userName)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal, 25)

            Button {
                if !userName.trimmingCharacters(in: .whitespaces).isEmpty {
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
            .padding(.horizontal, 25)

            Spacer()
        }
    }

    // MARK: MAIN SCREEN

    var mainScreen: some View {
        TabView(selection: $selectedTab) {

            homeScreen
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(0)

            searchScreen
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
                .tag(1)

            cartScreen
                .tabItem {
                    Label("Cart", systemImage: "cart")
                }
                .tag(2)

            orderScreen
                .tabItem {
                    Label("Orders", systemImage: "bag")
                }
                .tag(3)

            profileScreen
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
                .tag(4)
        }
        .tint(.red)
        .sheet(item: $selectedRestaurant) { restaurant in
            restaurantMenu(restaurant)
        }
        .sheet(isPresented: $showCheckout) {
            checkoutScreen
        }
    }

    // MARK: HOME

    var homeScreen: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    Text("Hello, \(userName) 👋")
                        .font(.title2)
                        .bold()

                    Text("What would you like to eat?")
                        .font(.headline)

                    Text("Restaurants near you")
                        .font(.title2)
                        .bold()

                    ForEach(restaurants) { restaurant in
                        Button {
                            selectedRestaurant = restaurant
                        } label: {
                            restaurantCard(restaurant)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .navigationTitle("zomato")
        }
    }

    // MARK: RESTAURANT CARD

    func restaurantCard(_ restaurant: Restaurant) -> some View {
        HStack(spacing: 15) {
            Text(restaurant.emoji)
                .font(.system(size: 55))
                .frame(width: 90, height: 90)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 6) {
                Text(restaurant.name)
                    .font(.headline)
                    .foregroundColor(.black)

                Text(restaurant.cuisine)
                    .foregroundColor(.gray)

                Text("⭐ \(restaurant.rating)  •  \(restaurant.price)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: .gray.opacity(0.2), radius: 4)
    }

    // MARK: RESTAURANT MENU

    func restaurantMenu(_ restaurant: Restaurant) -> some View {
        NavigationStack {
            List {
                Section {
                    Text(restaurant.emoji)
                        .font(.system(size: 65))

                    Text(restaurant.name)
                        .font(.title2)
                        .bold()

                    Text(restaurant.cuisine)
                        .foregroundColor(.gray)
                }

                Section("Available Food") {
                    ForEach(foods) { food in
                        HStack {
                            Text(food.emoji)
                                .font(.largeTitle)

                            VStack(alignment: .leading) {
                                Text(food.name)
                                    .fontWeight(.semibold)

                                Text("₹\(food.price)")
                                    .foregroundColor(.gray)
                            }

                            Spacer()

                            Button("Add") {
                                cart[food.name, default: 0] += 1
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.red)
                        }
                    }
                }
            }
            .navigationTitle("Menu")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    // MARK: SEARCH

    var searchScreen: some View {
        NavigationStack {
            List(restaurants) { restaurant in
                Button {
                    selectedRestaurant = restaurant
                } label: {
                    restaurantCard(restaurant)
                }
                .buttonStyle(.plain)
            }
            .navigationTitle("Search Restaurants")
        }
    }

    // MARK: CART

    var cartScreen: some View {
        NavigationStack {
            VStack {
                if cart.isEmpty {
                    Spacer()
                    Text("🛒")
                        .font(.system(size: 65))
                    Text("Your cart is empty")
                        .font(.title2)
                    Spacer()
                } else {
                    List {
                        ForEach(foods.filter {
                            (cart[$0.name] ?? 0) > 0
                        }) { food in
                            HStack {
                                Text(food.emoji)

                                VStack(alignment: .leading) {
                                    Text(food.name)
                                    Text("₹\(food.price)")
                                        .foregroundColor(.gray)
                                }

                                Spacer()

                                Button("-") {
                                    changeQuantity(food, amount: -1)
                                }

                                Text("\(cart[food.name] ?? 0)")

                                Button("+") {
                                    changeQuantity(food, amount: 1)
                                }
                            }
                        }
                    }

                    Text("Total: ₹\(total)")
                        .font(.title2)
                        .bold()
                        .padding()

                    Button("Proceed to Checkout") {
                        showCheckout = true
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)
                    .padding()
                }
            }
            .navigationTitle("My Cart")
        }
    }

    func changeQuantity(_ food: Food, amount: Int) {
        let newQuantity = (cart[food.name] ?? 0) + amount

        if newQuantity <= 0 {
            cart.removeValue(forKey: food.name)
        } else {
            cart[food.name] = newQuantity
        }
    }

    // MARK: CHECKOUT

    var checkoutScreen: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Order Summary")
                    .font(.title)
                    .bold()

                Text("Total Amount: ₹\(total)")
                    .font(.title2)

                Button("Place Order") {
                    orders.append("Order #\(orders.count + 1) - ₹\(total)")
                    cart.removeAll()
                    showCheckout = false
                    selectedTab = 3
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)

                Spacer()
            }
            .padding()
            .navigationTitle("Checkout")
        }
    }

    // MARK: ORDERS

    var orderScreen: some View {
        NavigationStack {
            List {
                if orders.isEmpty {
                    Text("No orders yet")
                        .foregroundColor(.gray)
                } else {
                    ForEach(orders, id: \.self) { order in
                        Label(order, systemImage: "checkmark.circle.fill")
                    }
                }
            }
            .navigationTitle("My Orders")
        }
    }

    // MARK: PROFILE

    var profileScreen: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 85))
                    .foregroundColor(.red)

                Text(userName)
                    .font(.title)
                    .bold()

                Text("Zomato Demo User")

                Button("Logout") {
                    isLoggedIn = false
                    userName = ""
                    cart.removeAll()
                }
                .foregroundColor(.red)

                Spacer()
            }
            .padding()
            .navigationTitle("My Profile")
        }
    }
}

#Preview {
    ContentView()
}
