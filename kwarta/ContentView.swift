//
//  ContentView.swift
//  kwarta
//
//  Created by Gary Antier on 3/11/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext)
    private var context
    
    @Query var expenses: [Expense]
    @State private var isShowingAddForm: Bool = false
    @State private var selectedExpenseId: UUID? = nil
    
    var body: some View {
        HStack(spacing: 0) {
            NavigationStack {
                VStack {
                    List(selection: $selectedExpenseId) {
                        ForEach(expenses) { expense in
                            Text(expense.title)
                                .tag(expense.id)
                        }
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("New", systemImage: "plus") {
                            isShowingAddForm.toggle()
                        }
                        .popover(isPresented: $isShowingAddForm) {
                            AddExpenseForm(isPresented: $isShowingAddForm) { expense in
                                addExpense(expense)
                            }
                        }
                    }
                }
                .navigationTitle("Expenses")
                .navigationBarTitleDisplayMode(.inline)
            }
            
            let selected = expenses.first(where: { $0.id == selectedExpenseId })
            ExpensePanel(expense: selected)
        }
        .ignoresSafeArea(edges: .vertical)
    }
    
    private func addExpense(_ expense: Expense) {
        context.insert(expense)
        try! context.save()
    }
}

#Preview {
    ContentView()
}
