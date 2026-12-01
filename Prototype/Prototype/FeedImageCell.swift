//
//  FeedImageCell.swift
//  Prototype
//
//  Created by Nebojša Gujaničić on 1. 12. 2026..
//

import UIKit

public class FeedImageCell: UITableViewCell {
    @IBOutlet private(set) var locationContainer: UIView!
    @IBOutlet private(set) var locationLabel: UILabel!
    @IBOutlet private(set) var feedImageView: UIImageView!
    @IBOutlet private(set) var descriptionLabel: UILabel!
    
    public override func awakeFromNib() {
        super.awakeFromNib()
        feedImageView.alpha = 0.0
    }
    
    public override func prepareForReuse() {
        super.prepareForReuse()
        feedImageView.alpha = 0.0
    }
    
    func fadeIn(_ image: UIImage?) {
        feedImageView.image = image
        UIView.animate(withDuration: 0.3, delay: 0.3, options: []) {
            self.feedImageView.alpha = 1.0
        }
    }
    
    func configure(with model: FeedImageViewModel) {
        locationLabel.text = model.location
        locationContainer.isHidden = model.location == nil
        
        descriptionLabel.text = model.description
        descriptionLabel.isHidden = model.description == nil
        fadeIn(UIImage(named: model.imageName))
    }
}
