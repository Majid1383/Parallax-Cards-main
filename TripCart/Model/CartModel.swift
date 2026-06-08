//
//  CartModel.swift
//  TripCart
//
//  Created by Anto iOS MacBook Pro
//

import SwiftUI

struct CartModel : Identifiable, Hashable {
    var id : UUID = .init()
    var title: String
    var subTitle: String
    var image: String
}

var tripList: [CartModel] = [
   
    CartModel(title: "China Town", subTitle: "USA", image: "2"),
    CartModel(title: "Tokyo", subTitle: "Japan", image: "5"),
    CartModel(title: "Time square", subTitle: "NewYark", image: "1"),
    CartModel(title: "Golden Bridge", subTitle: "USA", image: "4"),
    CartModel(title: "Victoria Falls", subTitle: "USA", image: "3"),
    
]
