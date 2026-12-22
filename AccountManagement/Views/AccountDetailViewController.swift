//
//  AccountDetailViewController.swift
//  AccountManagement
//
//  Created by Apple on 22/12/26.
//


import UIKit

final class AccountDetailViewController : UIViewController {
    
    private let account : Account
    private let viewModel : AccountViewModel
    private let nameLabel = UILabel()
    private let typeLabel = UILabel()
    private let balanceLabel = UILabel()
    
    init(account : Account,viewModel : AccountViewModel){
        self.account = account
        self.viewModel = viewModel
        super.init(nibName : nil ,bundle:nil)
    }
    
    
    required init?(coder: NSCoder){
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI(){
        title = "Account Details"
        view.backgroundColor = .systemBackground
        
        nameLabel.text = account.name
        nameLabel.font = .boldSystemFont(ofSize: 24)
        typeLabel.text = "Account Type: \(account.type.rawValue)"
        typeLabel.font = .systemFont(ofSize: 17)
        balanceLabel.text = "Balance :  \(account.balance)"
        balanceLabel.font = .systemFont(ofSize: 20, weight: .semibold)
        let editButton = UIButton(type: .system)
        editButton.setTitle("Edit Account", for: .normal)
        editButton.titleLabel?.font = .boldSystemFont(ofSize: 18)
        editButton.addTarget(
            self,
            action: #selector(editAccountTapped),
            for: .touchUpInside
        )
        
        let deleteButton = UIButton(type: .system)
        deleteButton.setTitle("Delete Account", for: .normal)
        deleteButton.setTitleColor(.systemRed, for: .normal)
        deleteButton.addTarget(self, action:#selector(deleteAccountTapped), for: .touchUpInside
        )
        
        let stackView = UIStackView(arrangedSubviews: [
            nameLabel,typeLabel,balanceLabel,editButton,deleteButton
        ])
        
        stackView.axis = .vertical
        stackView.spacing = 24
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stackView)
        
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo:  view.safeAreaLayoutGuide.topAnchor,constant: 30),
            stackView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 24
            ),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24)
        ])
        
    }
    
    @objc private func deleteAccountTapped(){
        let alert = UIAlertController(
            title: "delete account",
            message : "Are you sure you want to delete this account?",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title:"Cancel",style: .cancel))
        
        alert.addAction(UIAlertAction(title:"Delete",style: .destructive){ [weak self] _ in guard let self else {return}
            
            self.viewModel.deleteAccount(withId: self.account.id)
            self.navigationController?.popViewController(animated: true)
        }
        )
        
        present(alert,animated: true)
        
    }
    @objc private func editAccountTapped() {
        let editVC = EditAccountViewController(
            account: account,
            viewModel: viewModel
        )

        navigationController?.pushViewController(
            editVC,
            animated: true
        )
    }
}
