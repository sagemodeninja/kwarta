//
//  ExpensePanel.swift
//  kwarta
//
//  Created by Gary Antier on 3/14/26.
//

import SwiftUI

struct ExpensePanel: View {
    let expense: Expense?
    
    var body: some View {
        HStack(spacing: 0) {
            Rectangle()
                .frame(width: 0.5)
                .foregroundStyle(.separator)
                .opacity(0.8)
            
            if (expense != nil) {
                VStack {
                    let exp = expense!
                    
                    Text(format(exp.amount))
                        .font(.system(size: 48, weight: .bold))
                        .monospacedDigit()
                    
                    Text(exp.title)
                    
                    Text("Every month on the \(exp.every.describeOrdinals())")
                }
                .padding(.vertical)
                .frame(width: 500)
            } else {
                Text("No expense selected")
                    .frame(width: 500)
            }
        }
//        .background(.ultraThinMaterial)
    }
    
    private func format(_ amount: Double) -> String {
        let formatter = NumberFormatter()
        
        formatter.numberStyle = .currency
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 2
        
        return formatter.string(from: NSNumber(value: amount)) ?? "₱0.00"
    }
}

#Preview {
    ExpensePanel(expense: Expense(
        id: UUID(),
        title: "Sample Expense",
        amount: 143.23,
        frequency: .monthly,
        every: [21]
    ))
}
