//
//  StyledButton.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import UIKit

class OrnamentedTessera: UIButton {
    override init(frame: CGRect) {
        super.init(frame: frame)
        fabricateTessera()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        fabricateTessera()
    }
    
    private func fabricateTessera() {
        titleLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        setTitleColor(UIColor(red: 0.15, green: 0.10, blue: 0.05, alpha: 1.0), for: .normal)
        backgroundColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0)
        layer.cornerRadius = 15
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowRadius = 8
        layer.shadowOpacity = 0.4
        
        addTarget(self, action: #selector(tesseraActivated), for: .touchDown)
        addTarget(self, action: #selector(tesseraDeactivated), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }
    
    @objc private func tesseraActivated() {
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }
    }
    
    @objc private func tesseraDeactivated() {
        UIView.animate(withDuration: 0.1) {
            self.transform = .identity
        }
    }
}
