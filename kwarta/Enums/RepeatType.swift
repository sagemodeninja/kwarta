//
//  ExpenseRepeatType.swift
//  kwarta
//
//  Created by Gary Antier on 3/11/26.
//

enum ExpenseFrequency: String, CaseIterable, Hashable, Codable {
    case monthly = "Monthly"
    
    var displayName: String { rawValue }
}
