//
//  EditAccountViewController.swift
//  AccountManagement
//
//  Created by Apple on 22/12/26.
//


import UIKit

final class EditAccountViewController: UIViewController {

    private var account: Account
    private let viewModel: AccountViewModel

    private let nameTextField = UITextField()
    private let balanceTextField = UITextField()
    private let accountTypeControl = UISegmentedControl(
        items: ["Savings", "Current"]
    )

    init(account: Account, viewModel: AccountViewModel) {
        self.account = account
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        populateFields()
    }

    private func setupUI() {
        title = "Edit Account"
        view.backgroundColor = .systemBackground

        nameTextField.placeholder = "Account Name"
        nameTextField.borderStyle = .roundedRect

        balanceTextField.placeholder = "Balance"
        balanceTextField.borderStyle = .roundedRect
        balanceTextField.keyboardType = .decimalPad

        let saveButton = UIButton(type: .system)
        saveButton.setTitle("Update Account", for: .normal)
        saveButton.titleLabel?.font = .boldSystemFont(ofSize: 18)
        saveButton.addTarget(
            self,
            action: #selector(updateAccount),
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

    private func populateFields() {
        nameTextField.text = account.name
        balanceTextField.text = NSDecimalNumber(
            decimal: account.balance
        ).stringValue

        accountTypeControl.selectedSegmentIndex =
            account.type == .savings ? 0 : 1
    }

    @objc private func updateAccount() {
        guard
            let name = nameTextField.text?.trimmingCharacters(
                in: .whitespacesAndNewlines
            ),
            !name.isEmpty,
            let balanceText = balanceTextField.text,
            let balance = Decimal(string: balanceText),
            balance >= 0
        else {
            let alert = UIAlertController(
                title: "Invalid Details",
                message: "Enter a valid account name and non-negative balance.",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }

        let updatedAccount = Account(
            id: account.id,
            name: name,
            balance: balance,
            type: accountTypeControl.selectedSegmentIndex == 0
                ? .savings : .current
        )

        viewModel.updateAccount(updatedAccount)
        navigationController?.popViewController(animated: true)
    }
}
