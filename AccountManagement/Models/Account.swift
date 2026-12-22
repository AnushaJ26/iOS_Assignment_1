//
//  Account.swift
//  AccountManagement
//
//  Created by Apple on 22/12/26.
//

import Foundation

struct Account{
    
    let id : UUID
    var name : String
    var balance : Decimal
    var type : AccountType
    
    
    init(
        id: UUID = UUID(),
        name:String,
        balance : Decimal,
        type : AccountType
    )
    {
        self.id=id
        self.name=name
        self.balance=balance
        self.type=type
    }
}
