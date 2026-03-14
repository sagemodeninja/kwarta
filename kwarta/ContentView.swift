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
    private var modelContext
    
    @Query var expenses: [Expense]
    @State private var isShowingAddForm: Bool = false
    @State private var selectedExpenseID: UUID?
    
    init() {
        // No manual initialization of expenses needed
        _selectedExpenseID = State(initialValue: nil)
    }
    
    var body: some View {
        HStack(spacing: 0) {
            NavigationStack {
                Text("Test \(expenses.count)")
                VStack {
                    List(selection: $selectedExpenseID) {
                        ForEach(expenses) { expense in
                            Text(expense.title)
                                .tag(expense.id)
                        }
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button("New", systemImage: "plus") {
                            isShowingAddForm.toggle()
                        }
                        .popover(isPresented: $isShowingAddForm) {
                            AddExpenseForm(isPresented: $isShowingAddForm) { newExpense in
                                modelContext.insert(newExpense)
                            }
                        }
                    }
                }
            }
            Rectangle()
                .frame(width: 1)
                .foregroundStyle(.separator)
            HStack(alignment: .top) {
                VStack {
                    if let selected = expenses.first(where: { $0.id == selectedExpenseID }) {
                        Text(selected.title)
                    } else {
                        Text("No expense selected")
                    }
                }
                .frame(width: 300)
            }
            .frame(maxHeight: .infinity)
            .background(.ultraThinMaterial)
            .padding(.vertical)
        }
        .ignoresSafeArea(edges: .vertical)
    }
}

#Preview {
    ContentView()
}
