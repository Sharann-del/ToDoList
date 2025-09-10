import Foundation

struct Task: Identifiable, Codable {
    let id: UUID
    var title: String
    var completed: Bool
    var dueDate: Date?
    var category: String

    init(id: UUID = UUID(), title: String, completed: Bool = false, dueDate: Date? = nil, category: String = "General") {
        self.id = id
        self.title = title
        self.completed = completed
        self.dueDate = dueDate
        self.category = category
    }
}
