//
//  UpgradeViewController.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import UIKit

class EnhancementVizier: UIViewController {
    private let backgroundIconographyVessel = UIImageView()
    private let appellationInscription = UILabel()
    private let numismaticReservesInscription = UILabel()
    private let egressTessera = OrnamentedTessera()
    private let scrollableVessel = UIScrollView()
    private let contentVessel = UIView()
    private let arrangementVessel = UIStackView()
    
    private var protagonistMetrics: ProtagonistMetrics!
    private var enhancementItemVisualizations: [EnhancementItemVisualization] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        protagonistMetrics = PersistenceSyndic.shared.retrieveProtagonistMetrics()
        fabricateInterface()
        refreshInterface()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        refreshInterface()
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
        appellationInscription.text = "Upgrade"
        appellationInscription.font = UIFont.boldSystemFont(ofSize: 32)
        appellationInscription.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.65, alpha: 1.0)
        appellationInscription.textAlignment = .center
        appellationInscription.layer.shadowColor = UIColor.black.cgColor
        appellationInscription.layer.shadowOffset = CGSize(width: 0, height: 2)
        appellationInscription.layer.shadowRadius = 5
        appellationInscription.layer.shadowOpacity = 0.8
        view.addSubview(appellationInscription)
        appellationInscription.translatesAutoresizingMaskIntoConstraints = false
        
        // Numismatic reserves inscription
        numismaticReservesInscription.font = UIFont.boldSystemFont(ofSize: 20)
        numismaticReservesInscription.textColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0)
        numismaticReservesInscription.textAlignment = .center
        view.addSubview(numismaticReservesInscription)
        numismaticReservesInscription.translatesAutoresizingMaskIntoConstraints = false
        
        // Egress tessera
        egressTessera.setTitle("Back", for: .normal)
        egressTessera.addTarget(self, action: #selector(egressTesseraActivated), for: .touchUpInside)
        view.addSubview(egressTessera)
        egressTessera.translatesAutoresizingMaskIntoConstraints = false
        
        // Scrollable vessel
        view.addSubview(scrollableVessel)
        scrollableVessel.translatesAutoresizingMaskIntoConstraints = false
        
        scrollableVessel.addSubview(contentVessel)
        contentVessel.translatesAutoresizingMaskIntoConstraints = false
        
        arrangementVessel.axis = .vertical
        arrangementVessel.distribution = .fill
        arrangementVessel.spacing = 20
        contentVessel.addSubview(arrangementVessel)
        arrangementVessel.translatesAutoresizingMaskIntoConstraints = false
        
        // Create enhancement items
        fabricateEnhancementItems()
        
        NSLayoutConstraint.activate([
            backgroundIconographyVessel.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundIconographyVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundIconographyVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundIconographyVessel.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            appellationInscription.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            appellationInscription.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            appellationInscription.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            numismaticReservesInscription.topAnchor.constraint(equalTo: appellationInscription.bottomAnchor, constant: 10),
            numismaticReservesInscription.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            egressTessera.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            egressTessera.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            egressTessera.widthAnchor.constraint(equalToConstant: 80),
            egressTessera.heightAnchor.constraint(equalToConstant: 40),
            
            scrollableVessel.topAnchor.constraint(equalTo: numismaticReservesInscription.bottomAnchor, constant: 20),
            scrollableVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollableVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollableVessel.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            
            contentVessel.topAnchor.constraint(equalTo: scrollableVessel.topAnchor),
            contentVessel.leadingAnchor.constraint(equalTo: scrollableVessel.leadingAnchor),
            contentVessel.trailingAnchor.constraint(equalTo: scrollableVessel.trailingAnchor),
            contentVessel.bottomAnchor.constraint(equalTo: scrollableVessel.bottomAnchor),
            contentVessel.widthAnchor.constraint(equalTo: scrollableVessel.widthAnchor),
            
            arrangementVessel.topAnchor.constraint(equalTo: contentVessel.topAnchor, constant: 10),
            arrangementVessel.leadingAnchor.constraint(equalTo: contentVessel.leadingAnchor, constant: 20),
            arrangementVessel.trailingAnchor.constraint(equalTo: contentVessel.trailingAnchor, constant: -20),
            arrangementVessel.bottomAnchor.constraint(equalTo: contentVessel.bottomAnchor, constant: -20)
        ])
    }
    
    private func fabricateEnhancementItems() {
        let vitalityVisualization = EnhancementItemVisualization()
        vitalityVisualization.configure(
            appellation: "Max Health",
            currentMagnitude: protagonistMetrics.maximumVitality,
            enhancementExpenditure: protagonistMetrics.vitalityEnhancementExpenditure,
            onEnhancement: { [weak self] in
                self?.enhanceVitality()
            }
        )
        enhancementItemVisualizations.append(vitalityVisualization)
        arrangementVessel.addArrangedSubview(vitalityVisualization)
        
        let offensiveVisualization = EnhancementItemVisualization()
        offensiveVisualization.configure(
            appellation: "Attack Power",
            currentMagnitude: protagonistMetrics.foundationalOffensivePotency,
            enhancementExpenditure: protagonistMetrics.offensiveEnhancementExpenditure,
            onEnhancement: { [weak self] in
                self?.enhanceOffensivePotency()
            }
        )
        enhancementItemVisualizations.append(offensiveVisualization)
        arrangementVessel.addArrangedSubview(offensiveVisualization)
        
        let defensiveVisualization = EnhancementItemVisualization()
        defensiveVisualization.configure(
            appellation: "Base Defense",
            currentMagnitude: protagonistMetrics.foundationalDefensiveResilience,
            enhancementExpenditure: protagonistMetrics.defensiveEnhancementExpenditure,
            onEnhancement: { [weak self] in
                self?.enhanceDefensiveResilience()
            }
        )
        enhancementItemVisualizations.append(defensiveVisualization)
        arrangementVessel.addArrangedSubview(defensiveVisualization)
        
        let recuperativeVisualization = EnhancementItemVisualization()
        recuperativeVisualization.configure(
            appellation: "Recover Amount",
            currentMagnitude: protagonistMetrics.recuperativeMagnitude,
            enhancementExpenditure: protagonistMetrics.recuperativeEnhancementExpenditure,
            onEnhancement: { [weak self] in
                self?.enhanceRecuperativeMagnitude()
            }
        )
        enhancementItemVisualizations.append(recuperativeVisualization)
        arrangementVessel.addArrangedSubview(recuperativeVisualization)
    }
    
    private func enhanceVitality() {
        if PersistenceSyndic.shared.expendNumismaticReserves(protagonistMetrics.vitalityEnhancementExpenditure) {
            protagonistMetrics.maximumVitality += 20
            protagonistMetrics.currentVitality = min(protagonistMetrics.currentVitality + 20, protagonistMetrics.maximumVitality)
            protagonistMetrics.vitalityEnhancementExpenditure += 25
            PersistenceSyndic.shared.preserveProtagonistMetrics(protagonistMetrics)
            refreshInterface()
            
            let notification = EphemeralNotificationVizier()
            notification.configure(appellation: "Upgraded!", narrative: "Max Health increased by 20!", tesseraeAppellations: ["OK"])
            notification.show(in: view)
        } else {
            let notification = EphemeralNotificationVizier()
            notification.configure(appellation: "Insufficient Coins", narrative: "You don't have enough coins!", tesseraeAppellations: ["OK"])
            notification.show(in: view)
        }
    }
    
    private func enhanceOffensivePotency() {
        if PersistenceSyndic.shared.expendNumismaticReserves(protagonistMetrics.offensiveEnhancementExpenditure) {
            protagonistMetrics.foundationalOffensivePotency += 5
            protagonistMetrics.offensiveEnhancementExpenditure += 25
            PersistenceSyndic.shared.preserveProtagonistMetrics(protagonistMetrics)
            refreshInterface()
            
            let notification = EphemeralNotificationVizier()
            notification.configure(appellation: "Upgraded!", narrative: "Attack Power increased by 5!", tesseraeAppellations: ["OK"])
            notification.show(in: view)
        } else {
            let notification = EphemeralNotificationVizier()
            notification.configure(appellation: "Insufficient Coins", narrative: "You don't have enough coins!", tesseraeAppellations: ["OK"])
            notification.show(in: view)
        }
    }
    
    private func enhanceDefensiveResilience() {
        if PersistenceSyndic.shared.expendNumismaticReserves(protagonistMetrics.defensiveEnhancementExpenditure) {
            protagonistMetrics.foundationalDefensiveResilience += 2
            protagonistMetrics.defensiveEnhancementExpenditure += 25
            PersistenceSyndic.shared.preserveProtagonistMetrics(protagonistMetrics)
            refreshInterface()
            
            let notification = EphemeralNotificationVizier()
            notification.configure(appellation: "Upgraded!", narrative: "Base Defense increased by 2!", tesseraeAppellations: ["OK"])
            notification.show(in: view)
        } else {
            let notification = EphemeralNotificationVizier()
            notification.configure(appellation: "Insufficient Coins", narrative: "You don't have enough coins!", tesseraeAppellations: ["OK"])
            notification.show(in: view)
        }
    }
    
    private func enhanceRecuperativeMagnitude() {
        if PersistenceSyndic.shared.expendNumismaticReserves(protagonistMetrics.recuperativeEnhancementExpenditure) {
            protagonistMetrics.recuperativeMagnitude += 5
            protagonistMetrics.recuperativeEnhancementExpenditure += 25
            PersistenceSyndic.shared.preserveProtagonistMetrics(protagonistMetrics)
            refreshInterface()
            
            let notification = EphemeralNotificationVizier()
            notification.configure(appellation: "Upgraded!", narrative: "Recover Amount increased by 5!", tesseraeAppellations: ["OK"])
            notification.show(in: view)
        } else {
            let notification = EphemeralNotificationVizier()
            notification.configure(appellation: "Insufficient Coins", narrative: "You don't have enough coins!", tesseraeAppellations: ["OK"])
            notification.show(in: view)
        }
    }
    
    private func refreshInterface() {
        protagonistMetrics = PersistenceSyndic.shared.retrieveProtagonistMetrics()
        let numismaticReserves = PersistenceSyndic.shared.retrieveNumismaticReserves()
        numismaticReservesInscription.text = "Coins: \(numismaticReserves)"
        
        // Update enhancement item visualizations
        enhancementItemVisualizations[0].configure(
            appellation: "Max Health",
            currentMagnitude: protagonistMetrics.maximumVitality,
            enhancementExpenditure: protagonistMetrics.vitalityEnhancementExpenditure,
            onEnhancement: { [weak self] in
                self?.enhanceVitality()
            }
        )
        
        enhancementItemVisualizations[1].configure(
            appellation: "Attack Power",
            currentMagnitude: protagonistMetrics.foundationalOffensivePotency,
            enhancementExpenditure: protagonistMetrics.offensiveEnhancementExpenditure,
            onEnhancement: { [weak self] in
                self?.enhanceOffensivePotency()
            }
        )
        
        enhancementItemVisualizations[2].configure(
            appellation: "Base Defense",
            currentMagnitude: protagonistMetrics.foundationalDefensiveResilience,
            enhancementExpenditure: protagonistMetrics.defensiveEnhancementExpenditure,
            onEnhancement: { [weak self] in
                self?.enhanceDefensiveResilience()
            }
        )
        
        enhancementItemVisualizations[3].configure(
            appellation: "Recover Amount",
            currentMagnitude: protagonistMetrics.recuperativeMagnitude,
            enhancementExpenditure: protagonistMetrics.recuperativeEnhancementExpenditure,
            onEnhancement: { [weak self] in
                self?.enhanceRecuperativeMagnitude()
            }
        )
    }
    
    @objc private func egressTesseraActivated() {
        dismiss(animated: true)
    }
}

class EnhancementItemVisualization: UIView {
    private let containmentVessel = UIView()
    private let appellationInscription = UILabel()
    private let magnitudeInscription = UILabel()
    private let expenditureInscription = UILabel()
    private let enhancementTessera = OrnamentedTessera()
    private var onEnhancementClosure: (() -> Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        fabricateInterface()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        fabricateInterface()
    }
    
    private func fabricateInterface() {
        addSubview(containmentVessel)
        containmentVessel.translatesAutoresizingMaskIntoConstraints = false
        
        containmentVessel.backgroundColor = UIColor(red: 0.15, green: 0.10, blue: 0.05, alpha: 0.9)
        containmentVessel.layer.cornerRadius = 15
        containmentVessel.layer.borderWidth = 2
        containmentVessel.layer.borderColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0).cgColor
        
        appellationInscription.font = UIFont.boldSystemFont(ofSize: 20)
        appellationInscription.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.65, alpha: 1.0)
        containmentVessel.addSubview(appellationInscription)
        appellationInscription.translatesAutoresizingMaskIntoConstraints = false
        
        magnitudeInscription.font = UIFont.systemFont(ofSize: 18)
        magnitudeInscription.textColor = UIColor(red: 0.9, green: 0.8, blue: 0.7, alpha: 1.0)
        containmentVessel.addSubview(magnitudeInscription)
        magnitudeInscription.translatesAutoresizingMaskIntoConstraints = false
        
        expenditureInscription.font = UIFont.systemFont(ofSize: 16)
        expenditureInscription.textColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0)
        containmentVessel.addSubview(expenditureInscription)
        expenditureInscription.translatesAutoresizingMaskIntoConstraints = false
        
        enhancementTessera.setTitle("Upgrade", for: .normal)
        enhancementTessera.addTarget(self, action: #selector(enhancementTesseraActivated), for: .touchUpInside)
        containmentVessel.addSubview(enhancementTessera)
        enhancementTessera.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            containmentVessel.topAnchor.constraint(equalTo: topAnchor),
            containmentVessel.leadingAnchor.constraint(equalTo: leadingAnchor),
            containmentVessel.trailingAnchor.constraint(equalTo: trailingAnchor),
            containmentVessel.bottomAnchor.constraint(equalTo: bottomAnchor),
            containmentVessel.heightAnchor.constraint(equalToConstant: 120),
            
            appellationInscription.topAnchor.constraint(equalTo: containmentVessel.topAnchor, constant: 15),
            appellationInscription.leadingAnchor.constraint(equalTo: containmentVessel.leadingAnchor, constant: 15),
            
            magnitudeInscription.topAnchor.constraint(equalTo: appellationInscription.bottomAnchor, constant: 8),
            magnitudeInscription.leadingAnchor.constraint(equalTo: containmentVessel.leadingAnchor, constant: 15),
            
            expenditureInscription.topAnchor.constraint(equalTo: magnitudeInscription.bottomAnchor, constant: 8),
            expenditureInscription.leadingAnchor.constraint(equalTo: containmentVessel.leadingAnchor, constant: 15),
            
            enhancementTessera.centerYAnchor.constraint(equalTo: containmentVessel.centerYAnchor),
            enhancementTessera.trailingAnchor.constraint(equalTo: containmentVessel.trailingAnchor, constant: -15),
            enhancementTessera.widthAnchor.constraint(equalToConstant: 100),
            enhancementTessera.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    func configure(appellation: String, currentMagnitude: Int, enhancementExpenditure: Int, onEnhancement: @escaping () -> Void) {
        appellationInscription.text = appellation
        magnitudeInscription.text = "Current: \(currentMagnitude)"
        expenditureInscription.text = "Cost: \(enhancementExpenditure) coins"
        onEnhancementClosure = onEnhancement
    }
    
    @objc private func enhancementTesseraActivated() {
        onEnhancementClosure?()
    }
}
