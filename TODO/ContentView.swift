//
//  ContentView.swift
//  TODO
//
//  Created by Maya El Gebeily on 03/12/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var tasks: [Task] = []
    @State private var showingTaskForm = false
    @State private var editingTask: Task? = nil
    @State private var showDeleteAlert = false
    @State private var taskToDelete: Task?
    @State private var fadingTaskIDs: Set<UUID> = []

    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                if tasks.isEmpty {
                    Spacer()
                    Text("No tasks yet")
                        .font(.title2)
                        .foregroundColor(.secondary)
                        .padding()
                        .frame(maxWidth: .infinity , maxHeight: .infinity)
                } else {
                    List {
                        ForEach(tasks) { task in
                            HStack {
                                Button(action: { markDone(task)}) {
                                    Image(systemName: task.isCompleted ? "checkmark.square.fill" : "square")
                                        .foregroundColor(task.isCompleted ? .green : .gray)
                                        .font(.title2)
                                }
                                .buttonStyle(.plain)

                                VStack(alignment: .leading) {
                                    Text(task.title)
                                        .font(.headline)
                                    Text(task.description)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                    HStack {
                                        Text(task.priority.rawValue.capitalized)
                                            .foregroundColor(task.priority.color)
                                        Text(task.category)
                                            .foregroundColor(.blue)
                                        Text(task.dueDate, style: .date)
                                            .foregroundColor(.purple)
                                    }.font(.caption)
                                }
                                Spacer()
                                Button(action:{startEditing(task) }) {
                                    Image(systemName: "pencil")
                                }
                                Button(action: {
                                    taskToDelete = task
                                    showDeleteAlert = true
                                }) {
                                    Image(systemName: "trash")
                                }
                                .buttonStyle(.plain)
                                .alert("Delete Task?", isPresented: $showDeleteAlert, presenting: taskToDelete) { task in
                                    Button("Yes", role: .destructive) { deleteTask(task) }
                                    Button("No", role: .cancel) {}
                                } message: { task in
                                    Text("Are you sure you want to delete \"\(task.title)\"?")
                                }
                            }.opacity(fadingTaskIDs.contains(task.id) ? 0 : 1) // fade effect
                                .animation(.easeOut(duration: 0.5), value: fadingTaskIDs)
                        }
                        .onDelete { indexSet in
                            tasks.remove(atOffsets: indexSet)
                        }
                    }
                }
                
                Button(action: { editingTask = nil; showingTaskForm = true }) {
                    HStack {
                        Image(systemName: "plus.circle.fill")
                        Text("Add Task").font(.title2)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                }
               
                .padding([.horizontal, .bottom])
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("MY TODO LIST")
                        .font(.title2)
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Menu {
                        Button(action: {
                            // TODO: implement import functionality
                            print("Import tapped")
                        }) {
                            Label("Import", systemImage: "square.and.arrow.down")
                        }
                        Button(action: {
                            // TODO: implement export functionality
                            print("Export tapped")
                        }) {
                            Label("Export", systemImage: "square.and.arrow.up")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .font(.title2)
                    }
                }
            }
        }
        .sheet(isPresented: $showingTaskForm){
            TaskFormView(task: $editingTask) { newTask in
                addOrUpdateTask(newTask)
            }
        }
    }
    
    // Private functions
    private func toggleCompletion(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            if tasks[index].isCompleted {
                // If already completed, just toggle back
                tasks[index].isCompleted = false
            } else {
                // Mark as done → remove task
                tasks.remove(at: index)
            }
        }
    }

    
    private func startEditing(_ task: Task) {
        editingTask = task
        showingTaskForm = true
    }
    private func markDone(_ task: Task) {
        fadingTaskIDs.insert(task.id) // start fading

        // Remove task after animation duration
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            tasks.removeAll { $0.id == task.id }
            fadingTaskIDs.remove(task.id)
        }
    }

    private func deleteTask(_ task: Task) {
        tasks.removeAll { $0.id == task.id }
    }
    
    private func addOrUpdateTask(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index] = task
        } else {
            tasks.append(task)
        }
    }
}

#Preview {
    ContentView()
}
