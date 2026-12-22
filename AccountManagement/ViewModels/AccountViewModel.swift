//
//  AccountViewModel.swift
//  AccountManagement
//
//  Created by Apple on 22/12/26.
//


import Foundation

final class AccountViewModel {

    private(set) var accounts: [Account] = []

    func addAccount(_ account: Account) {
        accounts.append(account)
    }

    func fetchAccounts() -> [Account] {
        return accounts
    }

    func updateAccount(_ updatedAccount: Account) {
        guard let index = accounts.firstIndex(where: {
            $0.id == updatedAccount.id
        }) else {
            return
        }

        accounts[index] = updatedAccount
    }

    func deleteAccount(withId id: UUID) {
        accounts.removeAll { $0.id == id }
    }
}
