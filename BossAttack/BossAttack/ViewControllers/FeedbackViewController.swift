//
//  FeedbackViewController.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import UIKit

class FeedbackVizier: UIViewController {
    private let backgroundIconographyVessel = UIImageView()
    private let appellationInscription = UILabel()
    private let narrativeVessel = UITextView()
    private let submitTessera = OrnamentedTessera()
    private let cancelTessera = OrnamentedTessera()
    private let tesseraeArrangement = UIStackView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        fabricateInterface()
    }
    
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }
    
    private func fabricateInterface() {
        view.backgroundColor = UIColor(red: 0.1, green: 0.05, blue: 0.02, alpha: 1.0)
        
        // Background
        backgroundIconographyVessel.image = UIImage(named: "monsterback")
        backgroundIconographyVessel.contentMode = .scaleAspectFill
        backgroundIconographyVessel.clipsToBounds = true
        view.addSubview(backgroundIconographyVessel)
        backgroundIconographyVessel.translatesAutoresizingMaskIntoConstraints = false
        
        // Title
        appellationInscription.text = "Feedback"
        appellationInscription.font = UIFont.boldSystemFont(ofSize: 32)
        appellationInscription.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.65, alpha: 1.0)
        appellationInscription.textAlignment = .center
        appellationInscription.layer.shadowColor = UIColor.black.cgColor
        appellationInscription.layer.shadowOffset = CGSize(width: 0, height: 2)
        appellationInscription.layer.shadowRadius = 5
        appellationInscription.layer.shadowOpacity = 0.8
        view.addSubview(appellationInscription)
        appellationInscription.translatesAutoresizingMaskIntoConstraints = false
        
        // Narrative vessel
        narrativeVessel.backgroundColor = UIColor(red: 0.95, green: 0.92, blue: 0.88, alpha: 1.0)
        narrativeVessel.font = UIFont.systemFont(ofSize: 16)
        narrativeVessel.textColor = UIColor(red: 0.15, green: 0.10, blue: 0.05, alpha: 1.0)
        narrativeVessel.layer.cornerRadius = 10
        narrativeVessel.layer.borderWidth = 2
        narrativeVessel.layer.borderColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0).cgColor
        narrativeVessel.textContainerInset = UIEdgeInsets(top: 15, left: 15, bottom: 15, right: 15)
        view.addSubview(narrativeVessel)
        narrativeVessel.translatesAutoresizingMaskIntoConstraints = false
        
        // Tesserae
        submitTessera.setTitle("Submit", for: .normal)
        submitTessera.addTarget(self, action: #selector(submitTesseraActivated), for: .touchUpInside)
        
        cancelTessera.setTitle("Cancel", for: .normal)
        cancelTessera.addTarget(self, action: #selector(cancelTesseraActivated), for: .touchUpInside)
        
        tesseraeArrangement.axis = .horizontal
        tesseraeArrangement.distribution = .fillEqually
        tesseraeArrangement.spacing = 20
        tesseraeArrangement.addArrangedSubview(submitTessera)
        tesseraeArrangement.addArrangedSubview(cancelTessera)
        view.addSubview(tesseraeArrangement)
        tesseraeArrangement.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            backgroundIconographyVessel.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundIconographyVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundIconographyVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundIconographyVessel.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            appellationInscription.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            appellationInscription.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            appellationInscription.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            narrativeVessel.topAnchor.constraint(equalTo: appellationInscription.bottomAnchor, constant: 30),
            narrativeVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            narrativeVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            narrativeVessel.heightAnchor.constraint(equalToConstant: 200),
            
            tesseraeArrangement.topAnchor.constraint(equalTo: narrativeVessel.bottomAnchor, constant: 30),
            tesseraeArrangement.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            tesseraeArrangement.widthAnchor.constraint(equalToConstant: 300),
            tesseraeArrangement.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    @objc private func submitTesseraActivated() {
        let feedbackNarrative = narrativeVessel.text.trimmingCharacters(in: .whitespacesAndNewlines)
        
        if feedbackNarrative.isEmpty {
            let notification = EphemeralNotificationVizier()
            notification.configure(appellation: "Empty Feedback", narrative: "Please enter your feedback before submitting.", tesseraeAppellations: ["OK"])
            notification.show(in: view)
            return
        }
        
        // Preserve feedback locally
        let temporalIdentifier = Date().timeIntervalSince1970
        UserDefaults.standard.set(feedbackNarrative, forKey: "Feedback_\(temporalIdentifier)")
        
        let notification = EphemeralNotificationVizier()
        notification.configure(
            appellation: "Success",
            narrative: "Thank you for your feedback!",
            tesseraeAppellations: ["OK"],
            actionClosures: [
                { [weak self] in
                    self?.dismiss(animated: true)
                }
            ]
        )
        notification.show(in: view)
    }
    
    @objc private func cancelTesseraActivated() {
        dismiss(animated: true)
    }
}
