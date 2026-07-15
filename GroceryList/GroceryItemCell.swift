//
//  TextCell.swift
//  GroceryList
//
//  Created by Kelly Lampotang on 7/15/26.
//

import Foundation
import UIKit

protocol GroceryItemCellDelegate: AnyObject {
    func didToggleDone(for item: GroceryItem)
}

class GroceryItemCell: UICollectionViewCell {
    static let reuseIdentifier: String = "GroceryItemCell"

    private var groceryItem: GroceryItem? {
        didSet {
            guard let groceryItem = groceryItem else {
                doneButton.setImage(UIImage(systemName: "circle"), for: .normal)
                label.attributedText = nil
                label.text = nil
                return
            }
            if groceryItem.isCompleted {
                let attributes: [NSAttributedString.Key: Any] = [
                    .strikethroughStyle: NSUnderlineStyle.single.rawValue,
                    .strikethroughColor: UIColor.secondaryLabel
                ]
                label.attributedText = NSAttributedString(string: groceryItem.name, attributes: attributes)
                doneButton.setImage(UIImage(systemName: "checkmark"), for: .normal)
            } else {
                label.attributedText = nil
                label.text = groceryItem.name
                doneButton.setImage(UIImage(systemName: "circle"), for: .normal)
            }
        }
    }

    private lazy var doneButton: UIButton = {
        let button = UIButton()
        button.addTarget(self, action: #selector(didToggleDone), for: .touchUpInside)
        button.setImage(UIImage(systemName: "circle"), for: .normal)
        return button
    }()
    private lazy var label: UILabel = {
       let label = UILabel()
        label.text = groceryItem?.name
        return label
    }()
    
    weak var delegate: GroceryItemCellDelegate?
    
    override init(frame: CGRect) {
        super.init(frame: CGRectZero)
        contentView.layer.borderColor = UIColor.black.cgColor
        contentView.layer.borderWidth = 1

        contentView.addSubview(label)
        contentView.addSubview(doneButton)
        label.translatesAutoresizingMaskIntoConstraints = false
        doneButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            doneButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            doneButton.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            doneButton.widthAnchor.constraint(equalToConstant: 30),
            doneButton.heightAnchor.constraint(equalToConstant: 30),

            label.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            label.trailingAnchor.constraint(lessThanOrEqualTo: doneButton.leadingAnchor, constant: -8),
            label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
        ])
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        groceryItem = nil
    }
    
    @objc private func didToggleDone() {
        guard let groceryItem = groceryItem else { return }
        groceryItem.isCompleted = !(groceryItem.isCompleted)
        delegate?.didToggleDone(for: groceryItem)
    }
    
    func configure(with groceryItem: GroceryItem) {
        self.groceryItem = groceryItem
    }
    
    required init?(coder: NSCoder) {
        fatalError("Not implemented")
    }
}
