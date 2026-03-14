import SwiftUI

struct AddExpenseForm: View {
    @Binding var isPresented: Bool
    let onConfirm: (Expense) -> Void
    
    @State private var title: String = ""
    @State private var amount: Double = 0.00
    @State private var frequency: ExpenseFrequency = .monthly
    @State private var every: [Int] = []
    @State private var isSidebarPopoverPresented = false
    
    var body: some View {
        NavigationStack {
            VStack {
                AmountField(amount: $amount)
                Form {
                    Section {
                        TextField("Title", text: $title)
                    }
                    Section {
                        Picker("Frequency", selection: $frequency) {
                            ForEach(ExpenseFrequency.allCases, id: \.self) { type in
                                Text(type.rawValue).tag(type)
                            }
                        }
                        MonthlyField(selection: $every, onInput: { _ in })
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel", systemImage: "xmark") { isPresented = false }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Confirm", systemImage: "checkmark") {
                        let expense = Expense(
                            id: UUID(),
                            title: title,
                            amount: amount,
                            frequency: frequency,
                            every: every
                        )
                        onConfirm(expense)
                        isPresented = false
                    }
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .padding(8)
            .frame(minWidth: 400, minHeight: 250)
            .navigationTitle("New")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    AddExpenseForm(isPresented: .constant(true), onConfirm: { _ in })
}
