//
//  Task.swift
//  TODO
//
//  Created by Maya El Gebeily on 03/12/2025.
//
import SwiftUI

struct Task: Identifiable {
    let id: UUID
    var title: String
    var description: String
    var priority: Priority
    var category: String
    var dueDate: Date
    var isCompleted: Bool
    
    enum Priority: String, CaseIterable {
        case high, medium, low
        
        var color: Color {
            switch self {
            case .high:
                return .red
            case .medium:
                return .yellow
            case .low:
                return .green
            }
        }
    }
}
