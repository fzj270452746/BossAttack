//
//  MahjongTileView.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import UIKit

class TesseraVizualization: UIView {
    private let iconographyVessel = UIImageView()
    private let selectionVeneer = UIView()
    var isDesignated: Bool = false {
        didSet {
            refreshDesignationState()
        }
    }
    
    var tesseraPlacard: TesseraPlacard? {
        didSet {
            refreshTesseraVisualization()
        }
    }
    
    var onInteraction: (() -> Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        fabricateInterface()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        fabricateInterface()
    }
    
    private func fabricateInterface() {
        backgroundColor = UIColor(red: 0.95, green: 0.92, blue: 0.88, alpha: 1.0)
        layer.cornerRadius = 8
        layer.borderWidth = 2
        layer.borderColor = UIColor(red: 0.6, green: 0.4, blue: 0.2, alpha: 1.0).cgColor
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 2)
        layer.shadowRadius = 4
        layer.shadowOpacity = 0.3
        
        iconographyVessel.contentMode = .scaleAspectFit
        iconographyVessel.clipsToBounds = true
        addSubview(iconographyVessel)
        iconographyVessel.translatesAutoresizingMaskIntoConstraints = false
        
        selectionVeneer.backgroundColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 0.5)
        selectionVeneer.layer.cornerRadius = 8
        selectionVeneer.isHidden = true
        addSubview(selectionVeneer)
        selectionVeneer.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            iconographyVessel.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            iconographyVessel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            iconographyVessel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8),
            iconographyVessel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -8),
            
            selectionVeneer.topAnchor.constraint(equalTo: topAnchor),
            selectionVeneer.leadingAnchor.constraint(equalTo: leadingAnchor),
            selectionVeneer.trailingAnchor.constraint(equalTo: trailingAnchor),
            selectionVeneer.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleInteraction))
        addGestureRecognizer(tapGesture)
    }
    
    private func refreshTesseraVisualization() {
        guard let tesseraPlacard = tesseraPlacard else { return }
        iconographyVessel.image = UIImage(named: tesseraPlacard.iconographyDenomination)
    }
    
    private func refreshDesignationState() {
        selectionVeneer.isHidden = !isDesignated
        
        if isDesignated {
            transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
            layer.borderColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0).cgColor
            layer.borderWidth = 3
        } else {
            transform = .identity
            layer.borderColor = UIColor(red: 0.6, green: 0.4, blue: 0.2, alpha: 1.0).cgColor
            layer.borderWidth = 2
        }
    }
    
    @objc private func handleInteraction() {
        isDesignated.toggle()
        onInteraction?()
    }
}
