Personal Task Manager App :


import SwiftUI

// MARK: - Task Model

struct TaskItem: Identifiable {
    let id = UUID()
    var title: String
    var category: String
    var priority: String
    var isCompleted: Bool
}

// MARK: - Main Content View

struct ContentView: View {

    @State private var tasks: [TaskItem] = [
        TaskItem(
            title: "Complete Swift Practice",
            category: "Study",
            priority: "High",
            isCompleted: false
        ),
        TaskItem(
            title: "Prepare Project Report",
            category: "Work",
            priority: "Medium",
            isCompleted: false
        ),
        TaskItem(
            title: "Read a Book",
            category: "Personal",
            priority: "Low",
            isCompleted: true
        )
    ]

    @State private var selectedTab = 0

    var body: some View {

        TabView(selection: $selectedTab) {

            TaskHomeView(tasks: $tasks)
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)

            AddTaskView(tasks: $tasks)
                .tabItem {
                    Image(systemName: "plus.circle.fill")
                    Text("Add Task")
                }
                .tag(1)

            CompletedTasksView(tasks: $tasks)
                .tabItem {
                    Image(systemName: "checkmark.circle.fill")
                    Text("Completed")
                }
                .tag(2)
        }
        .tint(.blue)
    }
}

// MARK: - Home Screen

struct TaskHomeView: View {

    @Binding var tasks: [TaskItem]

    @State private var searchText = ""

    @State private var selectedFilter = "All"

    var filteredTasks: [TaskItem] {

        tasks.filter { task in

            let matchesSearch = searchText.isEmpty ||
                task.title.localizedCaseInsensitiveContains(searchText)

            let matchesFilter = selectedFilter == "All" ||
                task.category == selectedFilter

            return matchesSearch && matchesFilter
                && !task.isCompleted
        }
    }

    var body: some View {

        NavigationView {

            VStack(alignment: .leading, spacing: 15) {

                // Header

                VStack(alignment: .leading, spacing: 5) {

                    Text("Hello!")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Manage your daily tasks")
                        .foregroundColor(.gray)

                }
                .frame(maxWidth: .infinity, alignment: .leading)

                // Task Summary

                HStack {

                    summaryCard(
                        title: "Total",
                        count: tasks.count,
                        color: .blue
                    )

                    summaryCard(
                        title: "Pending",
                        count: tasks.filter {
                            !$0.isCompleted
                        }.count,
                        color: .orange
                    )

                    summaryCard(
                        title: "Done",
                        count: tasks.filter {
                            $0.isCompleted
                        }.count,
                        color: .green
                    )
                }

                // Search Bar

                HStack {

                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)

                    TextField("Search tasks", text: $searchText)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)

                // Category Filter

                Text("Categories")
                    .font(.headline)

                HStack {

                    ForEach(
                        ["All", "Study", "Work", "Personal"],
                        id: \.self
                    ) { category in

                        Button {

                            selectedFilter = category

                        } label: {

                            Text(category)
                                .font(.caption)
                                .fontWeight(.semibold)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 9)
                                .background(
                                    selectedFilter == category
                                    ? Color.blue
                                    : Color(.systemGray5)
                                )
                                .foregroundColor(
                                    selectedFilter == category
                                    ? .white
                                    : .primary
                                )
                                .cornerRadius(10)
                        }
                    }
                }

                // Task List

                Text("Today's Tasks")
                    .font(.headline)

                if filteredTasks.isEmpty {

                    Spacer()

                    Text("No pending tasks found")
                        .foregroundColor(.gray)
                        .frame(maxWidth: .infinity)

                    Spacer()

                } else {

                    List {

                        ForEach(filteredTasks) { task in

                            TaskRow(task: task) {

                                toggleTask(task)
                            }
                            .listRowSeparator(.hidden)
                            .swipeActions {

                                Button(role: .destructive) {

                                    deleteTask(task)

                                } label: {

                                    Label("Delete", systemImage: "trash")
                                }
                            }
                            .swipeActions(edge: .leading) {

                                Button {

                                    toggleTask(task)

                                } label: {

                                    Label(
                                        "Complete",
                                        systemImage: "checkmark"
                                    )
                                }
                                .tint(.green)
                            }
                        }
                    }
                    .listStyle(.plain)
                }

                Spacer(minLength: 0)
            }
            .padding()
            .navigationTitle("Task Manager")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    // Summary Card

    func summaryCard(
        title: String,
        count: Int,
        color: Color
    ) -> some View {

        VStack(spacing: 8) {

            Text("\(count)")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(color)

            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(color.opacity(0.1))
        .cornerRadius(12)
    }

    // Complete or Uncomplete Task

    func toggleTask(_ task: TaskItem) {

        if let index = tasks.firstIndex(
            where: { $0.id == task.id }
        ) {

            tasks[index].isCompleted.toggle()
        }
    }

    // Delete Task

    func deleteTask(_ task: TaskItem) {

        tasks.removeAll {
            $0.id == task.id
        }
    }
}

// MARK: - Task Row

struct TaskRow: View {

    let task: TaskItem

    let onComplete: () -> Void

    var priorityColor: Color {

        switch task.priority {

        case "High":
            return .red

        case "Medium":
            return .orange

        default:
            return .green
        }
    }

    var body: some View {

        HStack(spacing: 12) {

            Button {

                onComplete()

            } label: {

                Image(
                    systemName: task.isCompleted
                    ? "checkmark.circle.fill"
                    : "circle"
                )
                .font(.title2)
                .foregroundColor(.green)
            }

            VStack(alignment: .leading, spacing: 6) {

                Text(task.title)
                    .font(.headline)
                    .foregroundColor(.primary)

                HStack {

                    Text(task.category)

                    Text("•")

                    Text(task.priority + " Priority")
                        .foregroundColor(priorityColor)
                }
                .font(.caption)
                .foregroundColor(.gray)
            }

            Spacer()

            if task.isCompleted {

                Text("Done")
                    .font(.caption)
                    .foregroundColor(.green)
            }
        }
        .padding(.vertical, 8)
    }
}

// MARK: - Add Task Screen

struct AddTaskView: View {

    @Binding var tasks: [TaskItem]

    @State private var taskTitle = ""

    @State private var selectedCategory = "Study"

    @State private var selectedPriority = "Medium"

    @State private var showAlert = false

    @State private var alertMessage = ""

    var body: some View {

        NavigationView {

            Form {

                Section("Task Information") {

                    TextField(
                        "Enter task name",
                        text: $taskTitle
                    )

                    Picker(
                        "Category",
                        selection: $selectedCategory
                    ) {

                        Text("Study").tag("Study")
                        Text("Work").tag("Work")
                        Text("Personal").tag("Personal")
                    }

                    Picker(
                        "Priority",
                        selection: $selectedPriority
                    ) {

                        Text("High").tag("High")
                        Text("Medium").tag("Medium")
                        Text("Low").tag("Low")
                    }
                }

                Section {

                    Button {

                        addTask()

                    } label: {

                        Text("Add Task")
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                    }
                }
            }
            .navigationTitle("Create New Task")
            .alert("Task Manager", isPresented: $showAlert) {

                Button("OK", role: .cancel) { }

            } message: {

                Text(alertMessage)
            }
        }
    }

    // Add New Task Function

    func addTask() {

        if taskTitle.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty {

            alertMessage = "Please enter a task name."
            showAlert = true

        } else {

            let newTask = TaskItem(
                title: taskTitle,
                category: selectedCategory,
                priority: selectedPriority,
                isCompleted: false
            )

            tasks.append(newTask)

            taskTitle = ""

            alertMessage = "Your task has been added successfully."
            showAlert = true
        }
    }
}

// MARK: - Completed Tasks

struct CompletedTasksView: View {

    @Binding var tasks: [TaskItem]

    var completedTasks: [TaskItem] {

        tasks.filter {
            $0.isCompleted
        }
    }

    var body: some View {

        NavigationView {

            Group {

                if completedTasks.isEmpty {

                    VStack(spacing: 12) {

                        Image(systemName: "checkmark.circle")
                            .font(.system(size: 55))
                            .foregroundColor(.gray)

                        Text("No Completed Tasks")
                            .font(.headline)

                        Text("Completed tasks will appear here.")
                            .foregroundColor(.gray)
                    }

                } else {

                    List {

                        ForEach(completedTasks) { task in

                            HStack {

                                Image(
                                    systemName: "checkmark.circle.fill"
                                )
                                .foregroundColor(.green)

                                VStack(alignment: .leading) {

                                    Text(task.title)
                                        .font(.headline)

                                    Text(task.category)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }

                                Spacer()

                                Button {

                                    if let index = tasks.firstIndex(
                                        where: { $0.id == task.id }
                                    ) {

                                        tasks[index].isCompleted = false
                                    }

                                } label: {

                                    Text("Undo")
                                        .font(.caption)
                                }
                            }
                            .padding(.vertical, 5)
                        }
                    }
                }
            }
            .navigationTitle("Completed Tasks")
        }
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
