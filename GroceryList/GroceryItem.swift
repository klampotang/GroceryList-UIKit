//
//  GroceryItem.swift
//  GroceryList
//
//  Created by Kelly Lampotang on 7/15/26.
//
import Foundation

class GroceryItem {
    let name: String
    var isCompleted: Bool
    let id: UUID
    
    init(id: UUID = UUID(), name: String, isCompleted: Bool = false) {
        self.id = id
        self.name = name
        self.isCompleted = isCompleted
    }
}
