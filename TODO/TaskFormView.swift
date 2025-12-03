//
//  TaskFormView.swift
//  TODO
//
//  Created by Maya El Gebeily on 03/12/2025.
//
import SwiftUI

struct TaskFormView: View {
    @Binding var task: Task?
    var onSave: (Task) -> Void
    @Environment(\.presentationMode) var presentationMode
    @State private var title = ""
    @State private var description = ""
    @State private var selectedPriority: Task.Priority = .low
    @State private var category = ""
    @State private var dueDate = Date()
    @State private var smartReminder = false
    
    var body: some View {
        NavigationView {
            Form {
                Section("Title") {TextField("Enter title", text: $title)}
                Section("Description") {TextEditor(text: $description)}
                Section("Priority") {
                    VStack(alignment: .leading) {
                        HStack(spacing: 12) {
                            ForEach(Task.Priority.allCases, id: \.self) { p in
                                Button(action: {
                                    selectedPriority = p
                                }) {
                                    Text(p.rawValue.capitalized)
                                        .padding(.vertical, 8)
                                        .padding(.horizontal, 16)
                                        .background(selectedPriority == p ? p.color.opacity(0.7) : Color.gray.opacity(0.2))
                                        .cornerRadius(8)
                                        .foregroundColor(.black)
                                }
                                .buttonStyle(.plain) // prevents Form from capturing taps
                            }
                        }
                    }
                }

                Section("Category") {TextField("Category", text: $category)}
                Section("Due Date") { DatePicker("Select date", selection: $dueDate, displayedComponents: .date) }
                Section{Toggle("Smart Reminder", isOn: $smartReminder)}
            }
            .navigationTitle(task == nil ? "New Task": "Edit Task")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(task == nil ? "Add Task" : "Update Task"){
                        let newTask = Task(
                            id: task?.id ?? UUID(),
                            title: title,
                            description: description,
                            priority: selectedPriority,
                            category: category,
                            dueDate: dueDate,
                            isCompleted: task?.isCompleted ?? false
                        )
                        onSave(newTask)
                        presentationMode.wrappedValue.dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .onAppear {
                if let task = task {
                    title = task.title
                    description = task.description
                    selectedPriority = task.priority
                    category = task.category
                    dueDate = task.dueDate
                    
                }
            }
        }
    }
}
