//
//  DatabaseManipulator.swift
//  testios
//
//  Created by Vladislav on 21.08.2025.
//

import Foundation



func getFirstName() -> String {
    return UserDefaults.standard.string(forKey: "firstName")!
}

func setFirstName(name: String){
    UserDefaults.standard.set(name, forKey: "firstName")
}
