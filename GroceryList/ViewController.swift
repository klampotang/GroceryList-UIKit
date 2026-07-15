//
//  ViewController.swift
//  XInterview
//
//  Created by Kelly Lampotang on 7/15/26.
//

import UIKit

class ViewController: UIViewController {
    private var groceryItems = [GroceryItem]()
    private lazy var addGroceryButton: UIButton = {
        let button = UIButton()
        button.addTarget(self, action: #selector(addGroceryAction), for: .touchUpInside)
        button.backgroundColor = .systemGreen
        button.setImage(UIImage(systemName: "plus"), for: .normal)
        button.setTitleColor(.systemBlue, for: .normal)
        return button
    }()
    
    private lazy var groceryItemTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Enter item"
        return textField
    }()
    
    private lazy var collectionView: UICollectionView = {
        var listConfig = UICollectionLayoutListConfiguration(appearance: .plain)
        listConfig.trailingSwipeActionsConfigurationProvider = { [weak self] indexPath in
            guard let self else { return nil }
            let delete = UIContextualAction(style: .destructive, title: "Delete") { _, _, completion in
                let item = self.groceryItems[indexPath.item]
                self.groceryItems.remove(at: indexPath.item)
                self.collectionView.deleteItems(at: [indexPath])
                completion(true)
            }
            delete.image = UIImage(systemName: "trash")
            return UISwipeActionsConfiguration(actions: [delete])
        }
        let layout = UICollectionViewCompositionalLayout.list(using: listConfig)

        let collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: layout)
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        collectionView.backgroundColor = .systemBackground
        return collectionView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        setupCollectionView()
        view.addSubview(addGroceryButton)
        view.addSubview(groceryItemTextField)
    }
    
    private func setupCollectionView() {
        view.addSubview(collectionView)
        collectionView.register(GroceryItemCell.self, forCellWithReuseIdentifier: GroceryItemCell.reuseIdentifier)
        collectionView.dataSource = self
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        let buttonSize = CGSize(width: 50, height: 50)
        addGroceryButton.frame = CGRect(x: view.bounds.width - buttonSize.width - 8, y: view.bounds.height - view.safeAreaInsets.bottom - buttonSize.height, width: buttonSize.width, height: buttonSize.height)
        addGroceryButton.layer.cornerRadius = 25.0

        let textFieldSize = CGSize(width: view.bounds.width - buttonSize.width, height: 50)
        groceryItemTextField.frame = CGRect(x: 8, y: view.bounds.height - textFieldSize.height - view.safeAreaInsets.bottom, width: textFieldSize.width, height: textFieldSize.height)
        
        let collectionViewMaxHeight = view.bounds.height - (buttonSize.height)
        let collectionViewSize = CGSize(width: view.bounds.width, height: collectionViewMaxHeight)
        collectionView.frame = CGRect(x: 0, y: 0, width: collectionViewSize.width, height: collectionViewSize.height)
    }
    
    @objc private func addGroceryAction() {
        guard let groceryText = groceryItemTextField.text, !groceryText.isEmpty else { return }
        let groceryItem = GroceryItem(name: groceryText)
        groceryItemTextField.text = ""
        groceryItems.append(groceryItem)
    
        let newIndexPath = IndexPath(item: groceryItems.count - 1, section: 0)
        collectionView.insertItems(at: [newIndexPath])
        collectionView.reloadItems(at: [newIndexPath])
    }
}

extension ViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return groceryItems.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: GroceryItemCell.reuseIdentifier, for: indexPath) as? GroceryItemCell else {
            return UICollectionViewCell()
        }
        cell.configure(with: groceryItems[indexPath.row])
        cell.delegate = self
        return cell
    }
    
}

extension ViewController: GroceryItemCellDelegate {
    func didToggleDone(for item: GroceryItem) {
        guard let index = groceryItems.firstIndex(where: { $0.id == item.id }) else { return }
        let indexPath = IndexPath(item: index, section: 0)
        collectionView.reconfigureItems(at: [indexPath])
    }
    
}
