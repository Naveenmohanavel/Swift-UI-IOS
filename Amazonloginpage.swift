swift program for the Real Amazon account login, payments, orders, and live product data require backend services and integrations.

swift program:


import SwiftUI

// MARK: - Product Model

struct Product: Identifiable {
    let id: Int
    let name: String
    let price: Double
    let description: String
    let imageURL: String
    let category: String
}

// MARK: - Sample Products

let sampleProducts = [
    Product(
        id: 1,
        name: "Wireless Headphones",
        price: 1499,
        description: "Comfortable wireless headphones with clear sound and long battery life.",
        imageURL: "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600",
        category: "Electronics"
    ),
    Product(
        id: 2,
        name: "Smart Watch",
        price: 2499,
        description: "A stylish smartwatch for everyday fitness and notifications.",
        imageURL: "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600",
        category: "Electronics"
    ),
    Product(
        id: 3,
        name: "Running Shoes",
        price: 1999,
        description: "Lightweight running shoes designed for everyday comfort.",
        imageURL: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600",
        category: "Fashion"
    ),
    Product(
        id: 4,
        name: "Backpack",
        price: 999,
        description: "A practical backpack for college, office and travel.",
        imageURL: "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600",
        category: "Fashion"
    ),
    Product(
        id: 5,
        name: "Camera",
        price: 12999,
        description: "Capture your favourite moments with this digital camera.",
        imageURL: "https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=600",
        category: "Electronics"
    ),
    Product(
        id: 6,
        name: "Coffee Maker",
        price: 1799,
        description: "Make fresh coffee at home with this easy-to-use coffee maker.",
        imageURL: "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=600",
        category: "Home"
    )
]

// MARK: - Main App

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

// MARK: - Login Screen

struct LoginView: View {

    @Binding var isLoggedIn: Bool

    @State private var email = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var errorMessage = ""

    var body: some View {

        NavigationStack {

            VStack(spacing: 22) {

                Spacer()

                Image(systemName: "cart.fill")
                    .font(.system(size: 65))
                    .foregroundColor(.orange)

                Text("amazon")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Welcome! Sign in to continue")
                    .foregroundColor(.gray)

                TextField("Email or mobile number", text: $email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .padding()
                    .background(Color.gray.opacity(0.12))
                    .cornerRadius(10)

                HStack {
                    Group {
                        if showPassword {
                            TextField("Password", text: $password)
                        } else {
                            SecureField("Password", text: $password)
                        }
                    }

                    Button {
                        showPassword.toggle()
                    } label: {
                        Image(systemName: showPassword ? "eye.slash" : "eye")
                            .foregroundColor(.gray)
                    }
                }
                .padding()
                .background(Color.gray.opacity(0.12))
                .cornerRadius(10)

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
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange)
                        .cornerRadius(10)
                }

                NavigationLink("Create a new account") {
                    RegisterView()
                }
                .foregroundColor(.blue)

                Spacer()
            }
            .padding(25)
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Register Screen

struct RegisterView: View {

    @State private var name = ""
    @State private var email = ""
    @State private var password = ""

    var body: some View {

        VStack(spacing: 20) {

            Text("Create Account")
                .font(.largeTitle)
                .fontWeight(.bold)

            TextField("Full Name", text: $name)
                .textFieldStyle(.roundedBorder)

            TextField("Email", text: $email)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .textFieldStyle(.roundedBorder)

            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)

            Button("Create Account") {
                print("Registration demo")
            }
            .fontWeight(.bold)
            .foregroundColor(.black)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.orange)
            .cornerRadius(10)

            Spacer()
        }
        .padding()
        .navigationTitle("Register")
    }
}

// MARK: - Main Tab Navigation

struct MainTabView: View {

    @Binding var isLoggedIn: Bool

    @State private var cartItems: [Int: Int] = [:]

    var body: some View {

        TabView {

            HomeView(cartItems: $cartItems)
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            SearchView(cartItems: $cartItems)
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }

            CartView(cartItems: $cartItems)
                .tabItem {
                    Label("Cart", systemImage: "cart")
                }

            ProfileView(isLoggedIn: $isLoggedIn)
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
        }
        .tint(.orange)
    }
}

// MARK: - Home Screen

struct HomeView: View {

    @Binding var cartItems: [Int: Int]

    @State private var searchText = ""
    @State private var selectedProduct: Product?
    @State private var selectedCategory = "All"

    let categories = ["All", "Electronics", "Fashion", "Home"]

    var filteredProducts: [Product] {
        sampleProducts.filter { product in
            let matchesCategory =
                selectedCategory == "All" ||
                product.category == selectedCategory

            let matchesSearch =
                searchText.isEmpty ||
                product.name.localizedCaseInsensitiveContains(searchText)

            return matchesCategory && matchesSearch
        }
    }

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 18) {

                    // Header

                    HStack {
                        Text("amazon")
                            .font(.largeTitle)
                            .fontWeight(.bold)

                        Spacer()

                        Image(systemName: "cart.fill")
                            .font(.title2)
                            .foregroundColor(.orange)
                    }

                    // Search Bar

                    HStack {
                        Image(systemName: "magnifyingglass")

                        TextField("Search products", text: $searchText)
                    }
                    .padding()
                    .background(Color.gray.opacity(0.12))
                    .cornerRadius(10)

                    // Banner

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Welcome to Shopping!")
                            .font(.title2)
                            .fontWeight(.bold)

                        Text("Discover products at great prices.")
                            .font(.subheadline)

                        Image(systemName: "shippingbox.fill")
                            .font(.system(size: 45))
                            .padding(.top, 5)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.orange.opacity(0.25))
                    .cornerRadius(12)

                    // Categories

                    Text("Shop by Category")
                        .font(.title2)
                        .fontWeight(.bold)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(categories, id: \.self) { category in

                                Button {
                                    selectedCategory = category
                                } label: {
                                    Text(category)
                                        .fontWeight(.medium)
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 10)
                                        .background(
                                            selectedCategory == category
                                            ? Color.orange
                                            : Color.gray.opacity(0.15)
                                        )
                                        .foregroundColor(
                                            selectedCategory == category
                                            ? .black : .primary
                                        )
                                        .cornerRadius(20)
                                }
                            }
                        }
                    }

                    // Products

                    Text("Recommended Products")
                        .font(.title2)
                        .fontWeight(.bold)

                    LazyVGrid(
                        columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ],
                        spacing: 15
                    ) {
                        ForEach(filteredProducts) { product in

                            Button {
                                selectedProduct = product
                            } label: {
                                ProductCard(product: product)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding()
            }
            .navigationBarHidden(true)
            .sheet(item: $selectedProduct) { product in
                ProductDetailView(
                    product: product,
                    cartItems: $cartItems
                )
            }
        }
    }
}

// MARK: - Product Card

struct ProductCard: View {

    let product: Product

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            AsyncImage(url: URL(string: product.imageURL)) { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .frame(height: 120)
            .frame(maxWidth: .infinity)
            .background(Color.gray.opacity(0.08))
            .cornerRadius(10)

            Text(product.name)
                .font(.headline)
                .lineLimit(2)

            Text("₹\(product.price, specifier: "%.0f")")
                .font(.title3)
                .fontWeight(.bold)
                .foregroundColor(.primary)

            Text("Free delivery")
                .font(.caption)
                .foregroundColor(.green)
        }
        .padding(10)
        .background(Color.gray.opacity(0.08))
        .cornerRadius(12)
    }
}

// MARK: - Search Screen

struct SearchView: View {

    @Binding var cartItems: [Int: Int]

    @State private var searchText = ""
    @State private var selectedProduct: Product?

    var results: [Product] {
        sampleProducts.filter {
            searchText.isEmpty ||
            $0.name.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {

        NavigationStack {

            VStack {

                TextField("Search products", text: $searchText)
                    .padding()
                    .background(Color.gray.opacity(0.12))
                    .cornerRadius(10)
                    .padding()

                List(results) { product in

                    Button {
                        selectedProduct = product
                    } label: {
                        HStack(spacing: 12) {

                            AsyncImage(url: URL(string: product.imageURL)) { image in
                                image
                                    .resizable()
                                    .scaledToFit()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 75, height: 75)

                            VStack(alignment: .leading, spacing: 5) {
                                Text(product.name)
                                    .fontWeight(.bold)

                                Text("₹\(product.price, specifier: "%.0f")")
                                    .foregroundColor(.primary)
                            }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .navigationTitle("Search")
            .sheet(item: $selectedProduct) { product in
                ProductDetailView(
                    product: product,
                    cartItems: $cartItems
                )
            }
        }
    }
}

// MARK: - Product Details

struct ProductDetailView: View {

    let product: Product

    @Binding var cartItems: [Int: Int]

    @Environment(\.dismiss) private var dismiss

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 18) {

                    AsyncImage(url: URL(string: product.imageURL)) { image in
                        image
                            .resizable()
                            .scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 260)

                    Text(product.name)
                        .font(.title)
                        .fontWeight(.bold)

                    Text("₹\(product.price, specifier: "%.0f")")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text(product.description)
                        .foregroundColor(.secondary)

                    Text("Category: \(product.category)")
                        .font(.subheadline)

                    Text("Free delivery available")
                        .foregroundColor(.green)

                    Button {
                        cartItems[product.id, default: 0] += 1
                        dismiss()
                    } label: {
                        Text("Add to Cart")
                            .fontWeight(.bold)
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange)
                            .cornerRadius(25)
                    }
                }
                .padding()
            }
            .navigationTitle("Product Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - Cart Screen

struct CartView: View {

    @Binding var cartItems: [Int: Int]

    var totalPrice: Double {
        sampleProducts.reduce(0) { total, product in
            total + product.price *
                Double(cartItems[product.id, default: 0])
        }
    }

    var body: some View {

        NavigationStack {

            VStack {

                if cartItems.isEmpty {

                    Spacer()

                    Image(systemName: "cart")
                        .font(.system(size: 65))
                        .foregroundColor(.gray)

                    Text("Your cart is empty")
                        .font(.title2)
                        .padding()

                    Spacer()

                } else {

                    List {

                        ForEach(sampleProducts.filter {
                            cartItems[$0.id, default: 0] > 0
                        }) { product in

                            HStack {

                                VStack(alignment: .leading, spacing: 6) {

                                    Text(product.name)
                                        .fontWeight(.bold)

                                    Text("₹\(product.price, specifier: "%.0f")")
                                }

                                Spacer()

                                Button {
                                    if cartItems[product.id, default: 0] > 1 {
                                        cartItems[product.id, default: 0] -= 1
                                    } else {
                                        cartItems.removeValue(forKey: product.id)
                                    }
                                } label: {
                                    Image(systemName: "minus.circle")
                                }

                                Text("\(cartItems[product.id, default: 0])")

                                Button {
                                    cartItems[product.id, default: 0] += 1
                                } label: {
                                    Image(systemName: "plus.circle")
                                }
                            }
                        }
                    }

                    VStack(spacing: 12) {

                        Text("Total: ₹\(totalPrice, specifier: "%.0f")")
                            .font(.title2)
                            .fontWeight(.bold)

                        Button("Proceed to Buy") {
                            print("Checkout demo")
                        }
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange)
                        .cornerRadius(10)
                    }
                    .padding()
                }
            }
            .navigationTitle("Shopping Cart")
        }
    }
}

// MARK: - Profile Screen

struct ProfileView: View {

    @Binding var isLoggedIn: Bool

    var body: some View {

        NavigationStack {

            VStack(spacing: 20) {

                Image(systemName: "person.circle.fill")
                    .font(.system(size: 85))
                    .foregroundColor(.orange)

                Text("Welcome, Customer!")
                    .font(.title2)
                    .fontWeight(.bold)

                Text("Your shopping profile")
                    .foregroundColor(.gray)

                Divider()

                Label("Your Orders", systemImage: "shippingbox")
                Label("Your Addresses", systemImage: "location")
                Label("Settings", systemImage: "gear")

                Button {
                    isLoggedIn = false
                } label: {
                    Text("Sign Out")
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(10)
                }
                .padding(.top, 20)

                Spacer()
            }
            .padding()
            .navigationTitle("My Profile")
        }
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
