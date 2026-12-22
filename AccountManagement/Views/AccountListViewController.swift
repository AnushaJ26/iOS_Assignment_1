//
//  AccountListViewController.swift
//  AccountManagement
//
//  Created by Apple on 22/12/26.
//

import UIKit
final class AccountListViewController : UIViewController{
    private let viewModel = AccountViewModel()
    private let tableView = UITableView()
    
    
    override func viewDidLoad(){
        super.viewDidLoad()
        setupUI()
        setupTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }
    
    private func setupUI() {
        title = "My Accounts"
        view.backgroundColor = .systemBackground
        
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(addAccountTapped)
        )
    }
        
        private func setupTableView(){
            tableView.translatesAutoresizingMaskIntoConstraints = false
            
            tableView.register(
                UITableViewCell.self,
                forCellReuseIdentifier: "AccountCell"
            )
            
     
            
            tableView.dataSource = self
            tableView.delegate = self
            
            view.addSubview(tableView)
            
            NSLayoutConstraint.activate([
                        tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
                        tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                        tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                        tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
                    ])
        }
        
    @objc private func addAccountTapped() {
        let addAccountVC = AddAccountViewController(
            viewModel: viewModel
        )

        navigationController?.pushViewController(
            addAccountVC,
            animated: true
        )
    }
    }
    
    extension AccountListViewController : UITableViewDataSource {
         
        func tableView(_ tableView : UITableView, numberOfRowsInSection :Int) -> Int {
            return viewModel.fetchAccounts().count
        }
        
        func tableView( _ tableView: UITableView, cellForRowAt indexPath : IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "AccountCell", for: indexPath)
            
            let account = viewModel.fetchAccounts() [indexPath.row]
            var content = cell.defaultContentConfiguration()
            content.text = account.name
            content.secondaryText = "\(account.type.rawValue) . \(account.balance)"
            cell.contentConfiguration = content
            cell.accessoryType = .disclosureIndicator
            
            return cell
        }
           
    }
extension AccountListViewController: UITableViewDelegate {

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        tableView.deselectRow(at: indexPath, animated: true)

        let account = viewModel.fetchAccounts()[indexPath.row]

        let detailVC = AccountDetailViewController(
            account: account,
            viewModel: viewModel
        )

        navigationController?.pushViewController(
            detailVC,
            animated: true
        )
    }
}
    
    

