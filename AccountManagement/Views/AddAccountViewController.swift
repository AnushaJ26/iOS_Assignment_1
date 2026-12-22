//
//  AddAccountViewController.swift
//  AccountManagement
//
//  Created by Apple on 22/12/26.
//


import UIKit

final class AddAccountViewController: UIViewController {

    private let viewModel: AccountViewModel

    private let nameTextField = UITextField()
    private let balanceTextField = UITextField()
    private let accountTypeControl = UISegmentedControl(
        items: ["Savings", "Current"]
    )

    init(viewModel: AccountViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    private func setupUI() {
        title = "Add Account"
        view.backgroundColor = .systemBackground

        nameTextField.placeholder = "Enter account name"
        nameTextField.borderStyle = .roundedRect

        balanceTextField.placeholder = "Enter balance"
        balanceTextField.borderStyle = .roundedRect
        balanceTextField.keyboardType = .decimalPad

        accountTypeControl.selectedSegmentIndex = 0

        let saveButton = UIButton(type: .system)
        saveButton.setTitle("Save Account", for: .normal)
        saveButton.titleLabel?.font = .boldSystemFont(ofSize: 18)
        saveButton.addTarget(
            self,
            action: #selector(saveAccount),
            for: .touchUpInside
        )

        let stackView = UIStackView(
            arrangedSubviews: [
                nameTextField,
                balanceTextField,
                accountTypeControl,
                saveButton
            ]
        )

        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stackView)

        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 30
            ),
            stackView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 20
            ),
            stackView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -20
            )
        ])
    }

    @objc private func saveAccount() {
        guard
            let name = nameTextField.text?.trimmingCharacters(
                in: .whitespacesAndNewlines
            ),
            !name.isEmpty,
            let balanceText = balanceTextField.text,
            let balance = Decimal(string: balanceText),
            balance >= 0
        else {
            showError("Enter a valid account name and non-negative balance.")
            return
        }

        let type: AccountType = accountTypeControl.selectedSegmentIndex == 0
            ? .savings : .current

        let account = Account(
            name: name,
            balance: balance,
            type: type
        )

        viewModel.addAccount(account)
        navigationController?.popViewController(animated: true)
    }

    private func showError(_ message: String) {
        let alert = UIAlertController(
            title: "Invalid Details",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
