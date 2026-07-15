//
//  TextCell.swift
//  XInterview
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

    var groceryItem: GroceryItem?

    private lazy var doneButton: UIButton = {
        let button = UIButton()
        button.addTarget(self, action: #selector(didToggleDone), for: .touchUpInside)
        button.setImage(UIImage(systemName: "checkmark"), for: .normal)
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
        label.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            label.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
        ])
        
        contentView.addSubview(doneButton)
        doneButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            doneButton.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            doneButton.leadingAnchor.constraint(equalTo: label.trailingAnchor, constant: 8),
            doneButton.widthAnchor.constraint(equalToConstant: 30)])
        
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

        if groceryItem.isCompleted {
            let attributes: [NSAttributedString.Key: Any] = [
                .strikethroughStyle: NSUnderlineStyle.single.rawValue,
                .strikethroughColor: UIColor.secondaryLabel
            ]
            label.attributedText = NSAttributedString(string: groceryItem.name, attributes: attributes)
        } else {
            label.attributedText = nil
            label.text = groceryItem.name
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("Not implemented")
    }
}
