//
//  MonthlyPicker.swift
//  kwarta
//
//  Created by Gary Antier on 3/14/26.
//

import SwiftUI

struct MonthlyPicker : View {
    @Binding var selection: [Int]
    
    let columns = Array(repeating: GridItem(.fixed(49), spacing: 0), count: 7)
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            LazyVGrid(columns: columns, spacing: 0) {
                ForEach(0...31, id: \.self) { idx in
                    let row = idx / 7
                    let dow = idx % 7
                    
                    VStack(spacing: 0) {
                        HStack(spacing: 0) {
                            let day = idx + 1
                            let selected = selection.contains(day)
                            
                            MonthlyPickerCell(day: day, selected: selected) {
                                toggleDay(day)
                            }
                            
                            if (dow != 6) {
                                Rectangle()
                                    .frame(width: 0.5, height: 48)
                                    .background(.separator)
                                    .opacity(0.3)
                            }
                        }
                        
                        if (row != 4) {
                            Rectangle()
                                .frame(width: 48, height: 0.5)
                                .background(.separator)
                                .opacity(0.3)
                        }
                    }
                }
            }
            .frame(width: 336)
            .buttonStyle(.plain)
            .background(Color(.systemGroupedBackground))
            .cornerRadius(16)
            
            Text(describeSelection())
                .font(.system(size: 12))
                .foregroundColor(.secondary)
                .frame(maxWidth: 320)
                .multilineTextAlignment(.center)
                .lineLimit(nil)
                .padding(.horizontal, 8)
        }
        .frame(maxWidth: 336, maxHeight: .infinity)
        .padding()
    }
    
    private func toggleDay(_ day: Int) {
        if (selection.contains(day)) {
            let idx = selection.firstIndex(of: day)
            selection.remove(at: idx!)
        } else {
            selection.append(day)
            selection.sort()
        }
    }
    
    private func describeSelection() -> String {
        return selection.isEmpty
            ? "Expense will be charged every month."
            : "Expense will be charged every \(selection.describeOrdinals()) of the month.";
    }
}

struct MonthlyPickerCell : View {
    let day: Int
    let selected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text("\(day)")
                .frame(width: 48, height: 48)
                .background(selected ? .accentColor : Color(.secondarySystemGroupedBackground))
        }
    }
}

#Preview {
    MonthlyPicker(selection: .constant([Int]()))
}
