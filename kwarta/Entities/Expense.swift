import Foundation
import SwiftData

@Model
class Expense: Identifiable {
    @Attribute(.unique)
    var id: UUID
    var title: String
    var amount: Double
    var frequency: ExpenseFrequency
    var every: [Int]

    init(id: UUID, title: String, amount: Double, frequency: ExpenseFrequency, every: [Int]) {
        self.id = id
        self.title = title
        self.amount = amount
        self.frequency = frequency
        self.every = every
    }
}
