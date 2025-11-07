//
//  CustomAlertView.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import UIKit

class EphemeralNotificationVizier: UIView {
    private let containmentVessel = UIView()
    private let appellationInscription = UILabel()
    private let scrollableVessel = UIScrollView()
    private let narrativeInscription = UILabel()
    private let tesseraeArrangement = UIStackView()
    private var actionTesserae: [UIButton] = []
    
    var onDismissal: (() -> Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        fabricateInterface()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        fabricateInterface()
    }
    
    private func fabricateInterface() {
        backgroundColor = UIColor.black.withAlphaComponent(0.6)
        
        containmentVessel.backgroundColor = UIColor(red: 0.15, green: 0.10, blue: 0.05, alpha: 1.0)
        containmentVessel.layer.cornerRadius = 20
        containmentVessel.layer.borderWidth = 3
        containmentVessel.layer.borderColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0).cgColor
        containmentVessel.layer.shadowColor = UIColor.black.cgColor
        containmentVessel.layer.shadowOffset = CGSize(width: 0, height: 5)
        containmentVessel.layer.shadowRadius = 10
        containmentVessel.layer.shadowOpacity = 0.5
        
        addSubview(containmentVessel)
        containmentVessel.translatesAutoresizingMaskIntoConstraints = false
        
        appellationInscription.font = UIFont.boldSystemFont(ofSize: 24)
        appellationInscription.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.65, alpha: 1.0)
        appellationInscription.textAlignment = .center
        appellationInscription.numberOfLines = 0
        
        // Scrollable container for narrative text
        scrollableVessel.showsVerticalScrollIndicator = true
        scrollableVessel.showsHorizontalScrollIndicator = false
        scrollableVessel.alwaysBounceVertical = false
        scrollableVessel.translatesAutoresizingMaskIntoConstraints = false
        containmentVessel.addSubview(scrollableVessel)
        
        narrativeInscription.font = UIFont.systemFont(ofSize: 16)
        narrativeInscription.textColor = UIColor(red: 0.9, green: 0.8, blue: 0.7, alpha: 1.0)
        narrativeInscription.textAlignment = .left
        narrativeInscription.numberOfLines = 0
        narrativeInscription.translatesAutoresizingMaskIntoConstraints = false
        scrollableVessel.addSubview(narrativeInscription)
        
        tesseraeArrangement.axis = .horizontal
        tesseraeArrangement.distribution = .fillEqually
        tesseraeArrangement.spacing = 15
        
        containmentVessel.addSubview(appellationInscription)
        containmentVessel.addSubview(tesseraeArrangement)
        
        appellationInscription.translatesAutoresizingMaskIntoConstraints = false
        tesseraeArrangement.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            containmentVessel.centerXAnchor.constraint(equalTo: centerXAnchor),
            containmentVessel.centerYAnchor.constraint(equalTo: centerYAnchor),
            containmentVessel.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.8),
            containmentVessel.heightAnchor.constraint(lessThanOrEqualTo: heightAnchor, multiplier: 0.7),
            
            appellationInscription.topAnchor.constraint(equalTo: containmentVessel.topAnchor, constant: 25),
            appellationInscription.leadingAnchor.constraint(equalTo: containmentVessel.leadingAnchor, constant: 20),
            appellationInscription.trailingAnchor.constraint(equalTo: containmentVessel.trailingAnchor, constant: -20),
            
            scrollableVessel.topAnchor.constraint(equalTo: appellationInscription.bottomAnchor, constant: 15),
            scrollableVessel.leadingAnchor.constraint(equalTo: containmentVessel.leadingAnchor, constant: 20),
            scrollableVessel.trailingAnchor.constraint(equalTo: containmentVessel.trailingAnchor, constant: -20),
            scrollableVessel.heightAnchor.constraint(equalToConstant: 200),
            
            narrativeInscription.topAnchor.constraint(equalTo: scrollableVessel.topAnchor, constant: 5),
            narrativeInscription.leadingAnchor.constraint(equalTo: scrollableVessel.leadingAnchor, constant: 5),
            narrativeInscription.trailingAnchor.constraint(equalTo: scrollableVessel.trailingAnchor, constant: -5),
            narrativeInscription.bottomAnchor.constraint(greaterThanOrEqualTo: scrollableVessel.bottomAnchor, constant: -5),
            narrativeInscription.widthAnchor.constraint(equalTo: scrollableVessel.widthAnchor, constant: -10),
            
            tesseraeArrangement.topAnchor.constraint(equalTo: scrollableVessel.bottomAnchor, constant: 25),
            tesseraeArrangement.leadingAnchor.constraint(equalTo: containmentVessel.leadingAnchor, constant: 20),
            tesseraeArrangement.trailingAnchor.constraint(equalTo: containmentVessel.trailingAnchor, constant: -20),
            tesseraeArrangement.bottomAnchor.constraint(equalTo: containmentVessel.bottomAnchor, constant: -25),
            tesseraeArrangement.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    func configure(appellation: String, narrative: String, tesseraeAppellations: [String], actionClosures: [(() -> Void)?] = []) {
        appellationInscription.text = appellation
        narrativeInscription.text = narrative
        
        // Update layout to ensure text is visible
        narrativeInscription.setNeedsLayout()
        narrativeInscription.layoutIfNeeded()
        
        // Update scroll view content size
        let contentHeight = narrativeInscription.sizeThatFits(CGSize(width: scrollableVessel.frame.width - 10, height: .greatestFiniteMagnitude)).height
        scrollableVessel.contentSize = CGSize(width: scrollableVessel.frame.width, height: max(contentHeight + 10, scrollableVessel.frame.height))
        
        // Clear existing tesserae
        actionTesserae.forEach { $0.removeFromSuperview() }
        actionTesserae.removeAll()
        
        // Create new tesserae
        for (ordinalIndex, appellation) in tesseraeAppellations.enumerated() {
            let tessera = fabricateStyledTessera(appellation: appellation)
            if ordinalIndex < actionClosures.count, let actionClosure = actionClosures[ordinalIndex] {
                tessera.addAction(UIAction { [weak self] _ in
                    actionClosure()
                    self?.dismiss()
                }, for: .touchUpInside)
            } else {
                tessera.addAction(UIAction { [weak self] _ in
                    self?.dismiss()
                }, for: .touchUpInside)
            }
            actionTesserae.append(tessera)
            tesseraeArrangement.addArrangedSubview(tessera)
        }
    }
    
    private func fabricateStyledTessera(appellation: String) -> UIButton {
        let tessera = UIButton(type: .system)
        tessera.setTitle(appellation, for: .normal)
        tessera.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        tessera.setTitleColor(UIColor(red: 0.15, green: 0.10, blue: 0.05, alpha: 1.0), for: .normal)
        tessera.backgroundColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0)
        tessera.layer.cornerRadius = 10
        tessera.layer.shadowColor = UIColor.black.cgColor
        tessera.layer.shadowOffset = CGSize(width: 0, height: 2)
        tessera.layer.shadowRadius = 5
        tessera.layer.shadowOpacity = 0.3
        return tessera
    }
    
    func show(in parentView: UIView) {
        alpha = 0
        parentView.addSubview(self)
        translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            topAnchor.constraint(equalTo: parentView.topAnchor),
            leadingAnchor.constraint(equalTo: parentView.leadingAnchor),
            trailingAnchor.constraint(equalTo: parentView.trailingAnchor),
            bottomAnchor.constraint(equalTo: parentView.bottomAnchor)
        ])
        
        // Update scroll view content size after layout
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            let contentWidth = self.scrollableVessel.frame.width - 10
            if contentWidth > 0 {
                let contentHeight = self.narrativeInscription.sizeThatFits(CGSize(width: contentWidth, height: .greatestFiniteMagnitude)).height
                self.scrollableVessel.contentSize = CGSize(width: self.scrollableVessel.frame.width, height: max(contentHeight + 10, 200))
            }
        }
        
        containmentVessel.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: []) {
            self.alpha = 1
            self.containmentVessel.transform = .identity
        }
    }
    
    func dismiss() {
        UIView.animate(withDuration: 0.2, animations: {
            self.alpha = 0
            self.containmentVessel.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        }) { _ in
            self.removeFromSuperview()
            self.onDismissal?()
        }
    }
}
