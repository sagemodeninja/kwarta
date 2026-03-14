//
//  MonthlyPicker.swift
//  kwarta
//
//  Created by Gary Antier on 3/11/26.
//

import SwiftUI

struct MonthlyField: View {
    @Binding var selection: [Int]
    let onInput: ([Int]) -> Void
    
    @State var isShowPopover: Bool = false
    
    var body: some View {
        HStack {
            Text("Every")
            Spacer()
            Button {
                isShowPopover.toggle()
            } label: {
                HStack(spacing: 8) {
                    if (selection.isEmpty) {
                        Text("Select days")
                            .foregroundStyle(.placeholder)
                    } else {
                        Text(selection.describeOrdinals())
                    }
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(.secondary)
                }
            }
            .buttonStyle(.plain)
            .popover(isPresented: $isShowPopover, attachmentAnchor: .point(.trailing), arrowEdge: .leading) {
                MonthlyPicker(selection: $selection)
            }
        }
    }
}

#Preview {
    MonthlyField(selection: .constant([Int]()), onInput: { _ in })
}
