swift program for Personal Expense Tracker app:


import SwiftUI

// MARK: - TRANSACTION MODEL

struct Transaction: Identifiable {
    let id = UUID()
    let title: String
    let amount: Double
    let category: String
    let isIncome: Bool
    let date = Date()
}

// MARK: - MAIN APPLICATION

struct ContentView: View {

    @State private var username = ""
    @State private var isLoggedIn = false

    @State private var transactions: [Transaction] = [
        Transaction(title: "Monthly Salary", amount: 25000,
                    category: "Salary", isIncome: true),
        Transaction(title: "Food Shopping", amount: 1500,
                    category: "Food", isIncome: false),
        Transaction(title: "Bus Travel", amount: 500,
                    category: "Travel", isIncome: false)
    ]

    @State private var showAddScreen = false

    var totalIncome: Double {
        transactions.filter { $0.isIncome }
            .reduce(0) { $0 + $1.amount }
    }

    var totalExpense: Double {
        transactions.filter { !$0.isIncome }
            .reduce(0) { $0 + $1.amount }
    }

    var balance: Double {
        totalIncome - totalExpense
    }

    var body: some View {

        Group {
            if isLoggedIn {
                dashboard
            } else {
                loginScreen
            }
        }
        .preferredColorScheme(.light)
        .sheet(isPresented: $showAddScreen) {
            AddTransactionView { transaction in
                transactions.insert(transaction, at: 0)
            }
        }
    }

    // MARK: LOGIN

    var loginScreen: some View {

        VStack(spacing: 25) {

            Spacer()

            Image(systemName: "wallet.pass.fill")
                .font(.system(size: 75))
                .foregroundColor(.green)

            Text("My Expense Tracker")
                .font(.largeTitle)
                .bold()

            Text("Manage your money smartly")
                .foregroundColor(.gray)

            TextField("Enter your name", text: $username)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)

            Button("Login") {
                if !username.trimmingCharacters(in: .whitespaces).isEmpty {
                    isLoggedIn = true
                }
            }
            .fontWeight(.bold)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.green)
            .cornerRadius(12)
            .padding(.horizontal)

            Spacer()
        }
        .padding()
    }

    // MARK: DASHBOARD

    var dashboard: some View {

        TabView {

            homeScreen
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            historyScreen
                .tabItem {
                    Label("History", systemImage: "list.bullet")
                }

            profileScreen
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
        }
        .tint(.green)
    }

    // MARK: HOME SCREEN

    var homeScreen: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    Text("Hello, \(username) 👋")
                        .font(.title2)
                        .bold()

                    // BALANCE CARD

                    VStack(alignment: .leading, spacing: 12) {

                        Text("Total Balance")
                            .foregroundColor(.white.opacity(0.8))

                        Text("₹\(balance, specifier: "%.2f")")
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(.white)

                        Text("Your available balance")
                            .foregroundColor(.white.opacity(0.8))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(25)
                    .background(Color.green)
                    .cornerRadius(20)

                    // INCOME AND EXPENSE

                    HStack(spacing: 15) {

                        summaryCard(
                            title: "Income",
                            amount: totalIncome,
                            icon: "arrow.down.circle.fill",
                            color: .green
                        )

                        summaryCard(
                            title: "Expenses",
                            amount: totalExpense,
                            icon: "arrow.up.circle.fill",
                            color: .red
                        )
                    }

                    // ADD TRANSACTION

                    Button {
                        showAddScreen = true
                    } label: {

                        Label("Add Transaction", systemImage: "plus.circle.fill")
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(12)
                    }

                    // RECENT TRANSACTIONS

                    Text("Recent Transactions")
                        .font(.title2)
                        .bold()

                    ForEach(transactions.prefix(5)) { transaction in
                        transactionRow(transaction)
                    }
                }
                .padding()
            }
            .background(Color.gray.opacity(0.05))
            .navigationTitle("Expense Tracker")
        }
    }

    // MARK: SUMMARY CARD

    func summaryCard(
        title: String,
        amount: Double,
        icon: String,
        color: Color
    ) -> some View {

        VStack(alignment: .leading, spacing: 12) {

            Image(systemName: icon)
                .font(.title)
                .foregroundColor(color)

            Text(title)
                .foregroundColor(.gray)

            Text("₹\(amount, specifier: "%.2f")")
                .font(.headline)
                .bold()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: .gray.opacity(0.1), radius: 5)
    }

    // MARK: TRANSACTION ROW

    func transactionRow(_ transaction: Transaction) -> some View {

        HStack(spacing: 15) {

            Image(systemName: categoryIcon(transaction.category))
                .font(.title2)
                .foregroundColor(transaction.isIncome ? .green : .red)
                .frame(width: 45, height: 45)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)

            VStack(alignment: .leading, spacing: 5) {

                Text(transaction.title)
                    .fontWeight(.semibold)

                Text(transaction.category)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            Text("\(transaction.isIncome ? "+" : "-")₹\(transaction.amount, specifier: "%.2f")")
                .fontWeight(.bold)
                .foregroundColor(transaction.isIncome ? .green : .red)
        }
        .padding(.vertical, 8)
    }

    func categoryIcon(_ category: String) -> String {

        switch category {
        case "Food": return "fork.knife"
        case "Travel": return "car.fill"
        case "Shopping": return "bag.fill"
        case "Salary": return "briefcase.fill"
        case "Health": return "heart.fill"
        default: return "creditcard.fill"
        }
    }

    // MARK: HISTORY SCREEN

    var historyScreen: some View {

        NavigationStack {

            List {

                ForEach(transactions) { transaction in
                    transactionRow(transaction)
                }
                .onDelete { indexSet in
                    transactions.remove(atOffsets: indexSet)
                }
            }
            .navigationTitle("Transaction History")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
            }
        }
    }

    // MARK: PROFILE SCREEN

    var profileScreen: some View {

        NavigationStack {

            VStack(spacing: 20) {

                Image(systemName: "person.circle.fill")
                    .font(.system(size: 85))
                    .foregroundColor(.green)

                Text(username)
                    .font(.title)
                    .bold()

                Text("Personal Finance Account")
                    .foregroundColor(.gray)

                Divider()

                Button("Logout") {
                    isLoggedIn = false
                    username = ""
                }
                .foregroundColor(.red)

                Spacer()
            }
            .padding()
            .navigationTitle("My Profile")
        }
    }
}

// MARK: - ADD TRANSACTION SCREEN

struct AddTransactionView: View {

    let onSave: (Transaction) -> Void

    @Environment(\.dismiss) var dismiss

    @State private var title = ""
    @State private var amount = ""
    @State private var category = "Food"
    @State private var isIncome = false

    let categories = [
        "Food", "Travel", "Shopping",
        "Salary", "Health", "Other"
    ]

    var body: some View {

        NavigationStack {

            Form {

                Section("Transaction Details") {

                    TextField("Enter title", text: $title)

                    TextField("Enter amount", text: $amount)
                        .keyboardType(.decimalPad)

                    Picker("Category", selection: $category) {
                        ForEach(categories, id: \.self) { item in
                            Text(item)
                        }
                    }
                }

                Section("Transaction Type") {

                    Picker("Type", selection: $isIncome) {
                        Text("Expense").tag(false)
                        Text("Income").tag(true)
                    }
                    .pickerStyle(.segmented)
                }

                Section {

                    Button("Save Transaction") {

                        if let value = Double(amount),
                           value > 0,
                           !title.trimmingCharacters(in: .whitespaces).isEmpty {

                            let transaction = Transaction(
                                title: title,
                                amount: value,
                                category: category,
                                isIncome: isIncome
                            )

                            onSave(transaction)
                            dismiss()
                        }
                    }
                    .disabled(
                        Double(amount) == nil ||
                        (Double(amount) ?? 0) <= 0 ||
                        title.trimmingCharacters(in: .whitespaces).isEmpty
                    )
                }
            }
            .navigationTitle("Add Transaction")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: PREVIEW

#Preview {
    ContentView()
}
