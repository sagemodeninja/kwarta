//
//  ArrayExtensions.swift
//  kwarta
//
//  Created by Gary Antier on 3/14/26.
//

import Foundation

extension Int {
    var ordinal : String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .ordinal
        return formatter.string(from: NSNumber(value: self)) ?? "\(self)"
    }
}

extension [Int] {
    func describeOrdinals() -> String {
        switch (self.count) {
            case 0:
                return ""
            case 1:
                return "\(self.first!.ordinal)"
            default:
                let leading = self.dropLast().map(\.ordinal).joined(separator: ", ")
                return "\(leading), and \(self.last!.ordinal)"
        }
    }
}
