import SwiftUI

struct ContentView: View {
    @StateObject private var store = TaskStore()
    @State private var newTaskTitle = ""
    @State private var newCategory = "General"
    @State private var newDueDate = Date()
    @State private var showDate = false

    var categories = ["General", "Home", "College", "Urgent"]

    var sortedTasks: [Task] {
        store.tasks.sorted {
            if $0.completed != $1.completed {
                return !$0.completed
            }
            if let d1 = $0.dueDate, let d2 = $1.dueDate {
                return d1 < d2
            }
            return $0.title < $1.title
        }
    }

    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField("New task", text: $newTaskTitle)
                        .textFieldStyle(RoundedBorderTextFieldStyle())

                    Picker("", selection: $newCategory) {
                        ForEach(categories, id: \.self) {
                            Text($0)
                        }
                    }.frame(width: 100)

                    Button(action: {
                        if !newTaskTitle.isEmpty {
                            let task = Task(title: newTaskTitle, dueDate: showDate ? newDueDate : nil, category: newCategory)
                            withAnimation {
                                store.tasks.append(task)
                            }
                            newTaskTitle = ""
                            showDate = false
                        }
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 26))
                            .foregroundColor(.blue)
                    }
                }
                .padding()

                if showDate {
                    DatePicker("Due", selection: $newDueDate, displayedComponents: .date)
                        .padding(.horizontal)
                }

                Toggle("Set Due Date", isOn: $showDate)
                    .padding(.horizontal)

                List {
                    ForEach($store.tasks) { $task in
                        HStack {
                            Image(systemName: task.completed ? "checkmark.circle.fill" : "circle")
                                .onTapGesture {
                                    withAnimation {
                                        task.completed.toggle()
                                    }
                                }
                                .foregroundColor(task.completed ? .green : .gray)

                            VStack(alignment: .leading) {
                                TextField("Edit task", text: $task.title)
                                    .foregroundColor(task.completed ? .gray : .primary)
                                    .strikethrough(task.completed)

                                HStack {
                                    if let due = task.dueDate {
                                        Text("📅 \(due.formatted(date: .abbreviated, time: .omitted))")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                    Text("🏷️ \(task.category)")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive) {
                                withAnimation {
                                    if let index = store.tasks.firstIndex(where: { $0.id == task.id }) {
                                        store.tasks.remove(at: index)
                                    }
                                }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
                .listStyle(PlainListStyle())
            }
            .navigationTitle("To-Do List")
        }
    }
}
