//
//  MonthlyPicker.swift
//  kwarta
//
//  Created by Gary Antier on 3/11/26.
//

import SwiftUI

struct MonthPicker: View {
    let onInput: ([Int]) -> Void
    
    @State var isShowPopover: Bool = false
    
    var body: some View {
        HStack {
            Text("Every")
            Spacer()
            Button {
                isShowPopover.toggle()
            } label: {
                HStack(spacing: 16) {
                    Text("13th")
                    Image(systemName: "chevron.right")
                        .foregroundColor(.secondary)
                }
            }
            .popover(isPresented: $isShowPopover, arrowEdge: .trailing) {
                Text("Popover content!")
                    .padding()
            }
        }
    }
}

#Preview {
    MonthPicker(onInput: { _ in })
}
