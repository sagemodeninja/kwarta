//
//  AmountField.swift
//  kwarta
//
//  Created by Gary Antier on 3/14/26.
//

import SwiftUI

struct AmountField: View {
    @Binding var amount: Double
    
    @State private var buffer: String = ""
    @State private var showKeyboard: Bool = false
    
    var body: some View {
        VStack {
            HStack(spacing: 24) {
                Button(action: decrease) {
                    Image(systemName: "minus")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(.primary)
                        .frame(width: 32, height: 32)
                        .background(.ultraThinMaterial)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
                    
                Button(action: { showKeyboard.toggle() }) {
                    HStack(spacing: 0) {
                        Text(format(amount))
                        placeholder()
                    }
                    .font(.system(size: 48, weight: .bold))
                    .monospacedDigit()
                    .popover(isPresented: $showKeyboard, attachmentAnchor: .point(.bottom), arrowEdge: .top) {
                        AmountPicker(amount: $buffer, onChange: { value in handleInput(value)})
                            .presentationCompactAdaptation(.popover)
                    }
                }
                .buttonStyle(.plain)
                
                Button(action: increase) {
                    Image(systemName: "plus")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(.primary)
                        .frame(width: 32, height: 32)
                        .background(.ultraThinMaterial)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
            }
        }
    }
    
    @ViewBuilder
    func placeholder() -> some View {
        if (buffer.hasSuffix(".")) {
            Text(".")
            
            Text("0")
                .foregroundStyle(.placeholder)
        }
    }
    
    private func decrease() {
        amount -= 1
        buffer = format(amount, plain: true)
    }
    
    private func increase() {
        amount += 1
        buffer = format(amount, plain: true)
    }
    
    private func handleInput(_ value: String) {
        amount = Double(value) ?? 0
    }
    
    private func format(_ amount: Double, plain: Bool = false) -> String {
        let formatter = NumberFormatter()
        
        formatter.numberStyle = plain ? .decimal : .currency
        formatter.usesGroupingSeparator = !plain
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 2
        
        return formatter.string(from: NSNumber(value: amount)) ?? "₱0.00"
    }
}

#Preview {
    AmountField(amount: .constant(0.00))
}
