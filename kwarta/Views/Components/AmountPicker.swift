//
//  NumberField.swift
//  kwarta
//
//  Created by Gary Antier on 3/14/26.
//

import SwiftUI

struct AmountPicker : View {
    @Binding var amount: String
    var onChange: ((String) -> Void)? = nil
    
    var body: some View {
        let columns = [
            GridItem(.flexible()),
            GridItem(.flexible()),
            GridItem(.flexible()),
        ]
        
        LazyVGrid(columns: columns) {
            ForEach(1...9, id: \.self) { value in
                Button(action: { appendValue(value) }) {
                    Text("\(value)")
                        .font(.system(size: 16, weight: .bold))
                        .frame(width: 64, height: 40)
                        .background(.ultraThinMaterial)
                        .cornerRadius(8)
                }
            }
            
            // [.]
            Button(action: addDecimalPoint) {
                Text(".")
                    .font(.system(size: 16, weight: .bold))
                    .frame(width: 64, height: 40)
                    .cornerRadius(8)
            }
            
            // [0]
            Button(action: { appendValue(0) }) {
                Text("0")
                    .font(.system(size: 16, weight: .bold))
                    .frame(width: 64, height: 40)
                    .background(.ultraThinMaterial)
                    .cornerRadius(8)
            }
            .buttonStyle(.plain)
            
            // [<]
            Button(action: handleDelete) {
                Image(systemName: "delete.left")
                    .font(.system(size: 14, weight: .bold))
                    .frame(width: 64, height: 40)
                    .cornerRadius(8)
            }
        }
        .padding()
        .buttonStyle(.plain)
    }
    
    private func addDecimalPoint() {
        let parts = amount.split(separator: ".", omittingEmptySubsequences: false)
        
        if (parts.count == 2) { return }
        
        amount.append(".")
        handleInput()
    }
    
    private func handleDelete() {
        if (!amount.isEmpty) {
            amount.removeLast()
            handleInput()
        }
    }
    
    private func appendValue(_ value: Int) {
        let parts = amount.split(separator: ".")
        
        if (parts.count == 2 && parts[1].count == 2) { return }
        
        amount.append(String(value))
        handleInput()
    }
    
    private func handleInput() {
        onChange?(amount)
    }
}

#Preview {
    AmountPicker(amount: .constant(""))
}
