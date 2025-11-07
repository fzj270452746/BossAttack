//
//  GamePlayViewController.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import UIKit

class GameplayVizier: UIViewController {
    var adversaryFigment: AdversaryFigment!
    
    private let backgroundIconographyVessel = UIImageView()
    private let adversaryInfoContainer = UIStackView()
    private let adversaryIconographyVessel = UIImageView()
    private let adversaryAppellationInscription = UILabel()
    
    // Adversary container and attributes
    private let adversaryAttributesContainmentVessel = UIView()
    private let adversaryVitalityInscription = UILabel()
    private let adversaryOffensiveInscription = UILabel()
    private let adversaryDefensiveInscription = UILabel()
    
    // Protagonist container and attributes
    private let protagonistAttributesContainmentVessel = UIView()
    private let protagonistVitalityInscription = UILabel()
    private let protagonistOffensiveInscription = UILabel()
    private let protagonistDefensiveInscription = UILabel()
    
    private let turnStatusInscription = UILabel()
    private let tesseraArrangement = UIStackView()
    private let executeConfluenceTessera = OrnamentedTessera()
    private let terminateTurnTessera = OrnamentedTessera()
    private let egressTessera = OrnamentedTessera()
    
    private var currentTesseraPlacards: [TesseraPlacard] = []
    private var designatedTesseraIdentifiers: Set<UUID> = []
    private var tesseraVisualizations: [UUID: TesseraVizualization] = [:]
    
    private var protagonistMetrics: ProtagonistMetrics!
    private var currentDefensiveResilience: Int = 0
    private var gameplayState: GameplayState = .protagonistTurn
    
    enum GameplayState {
        case protagonistTurn
        case adversaryTurn
        case termination
        case triumph
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        protagonistMetrics = PersistenceSyndic.shared.retrieveProtagonistMetrics()
        protagonistMetrics.rejuvenateVitality()
        currentDefensiveResilience = protagonistMetrics.foundationalDefensiveResilience
        fabricateInterface()
        commenceNewTurn()
    }
    
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }
    
    /// Check if running on iPad (including compatibility mode)
    private var isPad: Bool {
        return UIDevice.current.userInterfaceIdiom == .pad
    }
    
    /// Get dynamic spacing based on device type
    private func dynamicSpacing(base: CGFloat) -> CGFloat {
        return isPad ? base * 0.7 : base // Reduce spacing on iPad to fit content
    }
    
    private func fabricateInterface() {
        view.backgroundColor = UIColor(red: 0.1, green: 0.05, blue: 0.02, alpha: 1.0)
        
        // Background
        backgroundIconographyVessel.image = UIImage(named: "monsterback")
        backgroundIconographyVessel.contentMode = .scaleAspectFill
        backgroundIconographyVessel.clipsToBounds = true
        view.addSubview(backgroundIconographyVessel)
        backgroundIconographyVessel.translatesAutoresizingMaskIntoConstraints = false
        
        // Adversary info container (horizontal layout)
        adversaryInfoContainer.axis = .horizontal
        adversaryInfoContainer.alignment = .center
        adversaryInfoContainer.spacing = 15
        adversaryInfoContainer.distribution = .fill
        view.addSubview(adversaryInfoContainer)
        adversaryInfoContainer.translatesAutoresizingMaskIntoConstraints = false
        
        // Adversary icon
        adversaryIconographyVessel.image = UIImage(named: adversaryFigment.iconographyDenomination)
        adversaryIconographyVessel.contentMode = .scaleAspectFit
        adversaryIconographyVessel.translatesAutoresizingMaskIntoConstraints = false
        adversaryInfoContainer.addArrangedSubview(adversaryIconographyVessel)
        
        // Adversary name (wrap in container for padding)
        let nameContainer = UIView()
        nameContainer.backgroundColor = UIColor(red: 0.15, green: 0.10, blue: 0.05, alpha: 0.9)
        nameContainer.layer.cornerRadius = 8
        nameContainer.layer.borderWidth = 2
        nameContainer.layer.borderColor = UIColor(red: 0.9, green: 0.3, blue: 0.3, alpha: 1.0).cgColor
        nameContainer.layer.shadowColor = UIColor.black.cgColor
        nameContainer.layer.shadowOffset = CGSize(width: 0, height: 2)
        nameContainer.layer.shadowRadius = 5
        nameContainer.layer.shadowOpacity = 0.8
        nameContainer.translatesAutoresizingMaskIntoConstraints = false
        adversaryInfoContainer.addArrangedSubview(nameContainer)
        
        adversaryAppellationInscription.text = adversaryFigment.appellation
        adversaryAppellationInscription.font = UIFont.boldSystemFont(ofSize: 24)
        adversaryAppellationInscription.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.65, alpha: 1.0)
        adversaryAppellationInscription.textAlignment = .left
        adversaryAppellationInscription.numberOfLines = 1
        adversaryAppellationInscription.translatesAutoresizingMaskIntoConstraints = false
        nameContainer.addSubview(adversaryAppellationInscription)
        
        NSLayoutConstraint.activate([
            adversaryAppellationInscription.topAnchor.constraint(equalTo: nameContainer.topAnchor, constant: 8),
            adversaryAppellationInscription.leadingAnchor.constraint(equalTo: nameContainer.leadingAnchor, constant: 12),
            adversaryAppellationInscription.trailingAnchor.constraint(equalTo: nameContainer.trailingAnchor, constant: -12),
            adversaryAppellationInscription.bottomAnchor.constraint(equalTo: nameContainer.bottomAnchor, constant: -8),
            nameContainer.heightAnchor.constraint(equalToConstant: 50),
            nameContainer.widthAnchor.constraint(greaterThanOrEqualToConstant: 150)
        ])
        
        // Adversary attributes container
        adversaryAttributesContainmentVessel.backgroundColor = UIColor(red: 0.15, green: 0.10, blue: 0.05, alpha: 0.85)
        adversaryAttributesContainmentVessel.layer.cornerRadius = 12
        adversaryAttributesContainmentVessel.layer.borderWidth = 2
        adversaryAttributesContainmentVessel.layer.borderColor = UIColor(red: 0.9, green: 0.3, blue: 0.3, alpha: 1.0).cgColor
        view.addSubview(adversaryAttributesContainmentVessel)
        adversaryAttributesContainmentVessel.translatesAutoresizingMaskIntoConstraints = false
        
        adversaryVitalityInscription.font = UIFont.systemFont(ofSize: 16)
        adversaryVitalityInscription.textColor = UIColor(red: 0.9, green: 0.3, blue: 0.3, alpha: 1.0)
        adversaryAttributesContainmentVessel.addSubview(adversaryVitalityInscription)
        adversaryVitalityInscription.translatesAutoresizingMaskIntoConstraints = false
        
        adversaryOffensiveInscription.font = UIFont.systemFont(ofSize: 16)
        adversaryOffensiveInscription.textColor = UIColor(red: 0.9, green: 0.5, blue: 0.3, alpha: 1.0)
        adversaryAttributesContainmentVessel.addSubview(adversaryOffensiveInscription)
        adversaryOffensiveInscription.translatesAutoresizingMaskIntoConstraints = false
        
        adversaryDefensiveInscription.font = UIFont.systemFont(ofSize: 16)
        adversaryDefensiveInscription.textColor = UIColor(red: 0.3, green: 0.6, blue: 0.9, alpha: 1.0)
        adversaryAttributesContainmentVessel.addSubview(adversaryDefensiveInscription)
        adversaryDefensiveInscription.translatesAutoresizingMaskIntoConstraints = false
        
        // Protagonist attributes container
        protagonistAttributesContainmentVessel.backgroundColor = UIColor(red: 0.15, green: 0.10, blue: 0.05, alpha: 0.85)
        protagonistAttributesContainmentVessel.layer.cornerRadius = 12
        protagonistAttributesContainmentVessel.layer.borderWidth = 2
        protagonistAttributesContainmentVessel.layer.borderColor = UIColor(red: 0.3, green: 0.9, blue: 0.3, alpha: 1.0).cgColor
        view.addSubview(protagonistAttributesContainmentVessel)
        protagonistAttributesContainmentVessel.translatesAutoresizingMaskIntoConstraints = false
        
        protagonistVitalityInscription.font = UIFont.systemFont(ofSize: 16)
        protagonistVitalityInscription.textColor = UIColor(red: 0.3, green: 0.9, blue: 0.3, alpha: 1.0)
        protagonistAttributesContainmentVessel.addSubview(protagonistVitalityInscription)
        protagonistVitalityInscription.translatesAutoresizingMaskIntoConstraints = false
        
        protagonistOffensiveInscription.font = UIFont.systemFont(ofSize: 16)
        protagonistOffensiveInscription.textColor = UIColor(red: 0.9, green: 0.5, blue: 0.3, alpha: 1.0)
        protagonistAttributesContainmentVessel.addSubview(protagonistOffensiveInscription)
        protagonistOffensiveInscription.translatesAutoresizingMaskIntoConstraints = false
        
        protagonistDefensiveInscription.font = UIFont.systemFont(ofSize: 16)
        protagonistDefensiveInscription.textColor = UIColor(red: 0.3, green: 0.6, blue: 0.9, alpha: 1.0)
        protagonistAttributesContainmentVessel.addSubview(protagonistDefensiveInscription)
        protagonistDefensiveInscription.translatesAutoresizingMaskIntoConstraints = false
        
        // Turn status inscription
        turnStatusInscription.font = UIFont.boldSystemFont(ofSize: 20)
        turnStatusInscription.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.65, alpha: 1.0)
        turnStatusInscription.textAlignment = .center
        turnStatusInscription.backgroundColor = UIColor(red: 0.15, green: 0.10, blue: 0.05, alpha: 0.9)
        turnStatusInscription.layer.cornerRadius = 10
        turnStatusInscription.layer.borderWidth = 2
        turnStatusInscription.layer.borderColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0).cgColor
        turnStatusInscription.layer.shadowColor = UIColor.black.cgColor
        turnStatusInscription.layer.shadowOffset = CGSize(width: 0, height: 2)
        turnStatusInscription.layer.shadowRadius = 5
        turnStatusInscription.layer.shadowOpacity = 0.5
        view.addSubview(turnStatusInscription)
        turnStatusInscription.translatesAutoresizingMaskIntoConstraints = false
        
        // Tessera
        tesseraArrangement.axis = .horizontal
        tesseraArrangement.distribution = .fillEqually
        tesseraArrangement.spacing = 10
        tesseraArrangement.alignment = .center
        view.addSubview(tesseraArrangement)
        tesseraArrangement.translatesAutoresizingMaskIntoConstraints = false
        
        // Tesserae
        executeConfluenceTessera.setTitle("Play Combo", for: .normal)
        executeConfluenceTessera.addTarget(self, action: #selector(executeConfluenceTesseraActivated), for: .touchUpInside)
        view.addSubview(executeConfluenceTessera)
        executeConfluenceTessera.translatesAutoresizingMaskIntoConstraints = false
        
        terminateTurnTessera.setTitle("End Turn", for: .normal)
        terminateTurnTessera.addTarget(self, action: #selector(terminateTurnTesseraActivated), for: .touchUpInside)
        view.addSubview(terminateTurnTessera)
        terminateTurnTessera.translatesAutoresizingMaskIntoConstraints = false
        
        egressTessera.setTitle("Back", for: .normal)
        egressTessera.addTarget(self, action: #selector(egressTesseraActivated), for: .touchUpInside)
        view.addSubview(egressTessera)
        egressTessera.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            backgroundIconographyVessel.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundIconographyVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundIconographyVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundIconographyVessel.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            egressTessera.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            egressTessera.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            egressTessera.widthAnchor.constraint(equalToConstant: 80),
            egressTessera.heightAnchor.constraint(equalToConstant: 40),
            
            adversaryInfoContainer.topAnchor.constraint(equalTo: egressTessera.bottomAnchor, constant: dynamicSpacing(base: 20)),
            adversaryInfoContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            adversaryInfoContainer.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 20),
            adversaryInfoContainer.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -20),
            
            adversaryIconographyVessel.widthAnchor.constraint(equalToConstant: 150),
            adversaryIconographyVessel.heightAnchor.constraint(equalToConstant: 150),
            
            adversaryAttributesContainmentVessel.topAnchor.constraint(equalTo: adversaryInfoContainer.bottomAnchor, constant: dynamicSpacing(base: 15)),
            adversaryAttributesContainmentVessel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            adversaryAttributesContainmentVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            adversaryAttributesContainmentVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            adversaryAttributesContainmentVessel.heightAnchor.constraint(equalToConstant: 80),
            
            adversaryVitalityInscription.topAnchor.constraint(equalTo: adversaryAttributesContainmentVessel.topAnchor, constant: 10),
            adversaryVitalityInscription.leadingAnchor.constraint(equalTo: adversaryAttributesContainmentVessel.leadingAnchor, constant: 15),
            adversaryVitalityInscription.trailingAnchor.constraint(equalTo: adversaryAttributesContainmentVessel.trailingAnchor, constant: -15),
            
            adversaryOffensiveInscription.topAnchor.constraint(equalTo: adversaryVitalityInscription.bottomAnchor, constant: 5),
            adversaryOffensiveInscription.leadingAnchor.constraint(equalTo: adversaryAttributesContainmentVessel.leadingAnchor, constant: 15),
            adversaryOffensiveInscription.trailingAnchor.constraint(equalTo: adversaryAttributesContainmentVessel.trailingAnchor, constant: -15),
            
            adversaryDefensiveInscription.topAnchor.constraint(equalTo: adversaryOffensiveInscription.bottomAnchor, constant: 5),
            adversaryDefensiveInscription.leadingAnchor.constraint(equalTo: adversaryAttributesContainmentVessel.leadingAnchor, constant: 15),
            adversaryDefensiveInscription.trailingAnchor.constraint(equalTo: adversaryAttributesContainmentVessel.trailingAnchor, constant: -15),
            adversaryDefensiveInscription.bottomAnchor.constraint(lessThanOrEqualTo: adversaryAttributesContainmentVessel.bottomAnchor, constant: -10),
            
            protagonistAttributesContainmentVessel.topAnchor.constraint(equalTo: adversaryAttributesContainmentVessel.bottomAnchor, constant: dynamicSpacing(base: 15)),
            protagonistAttributesContainmentVessel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            protagonistAttributesContainmentVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            protagonistAttributesContainmentVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            protagonistAttributesContainmentVessel.heightAnchor.constraint(equalToConstant: 80),
            
            protagonistVitalityInscription.topAnchor.constraint(equalTo: protagonistAttributesContainmentVessel.topAnchor, constant: 10),
            protagonistVitalityInscription.leadingAnchor.constraint(equalTo: protagonistAttributesContainmentVessel.leadingAnchor, constant: 15),
            protagonistVitalityInscription.trailingAnchor.constraint(equalTo: protagonistAttributesContainmentVessel.trailingAnchor, constant: -15),
            
            protagonistOffensiveInscription.topAnchor.constraint(equalTo: protagonistVitalityInscription.bottomAnchor, constant: 5),
            protagonistOffensiveInscription.leadingAnchor.constraint(equalTo: protagonistAttributesContainmentVessel.leadingAnchor, constant: 15),
            protagonistOffensiveInscription.trailingAnchor.constraint(equalTo: protagonistAttributesContainmentVessel.trailingAnchor, constant: -15),
            
            protagonistDefensiveInscription.topAnchor.constraint(equalTo: protagonistOffensiveInscription.bottomAnchor, constant: 5),
            protagonistDefensiveInscription.leadingAnchor.constraint(equalTo: protagonistAttributesContainmentVessel.leadingAnchor, constant: 15),
            protagonistDefensiveInscription.trailingAnchor.constraint(equalTo: protagonistAttributesContainmentVessel.trailingAnchor, constant: -15),
            protagonistDefensiveInscription.bottomAnchor.constraint(lessThanOrEqualTo: protagonistAttributesContainmentVessel.bottomAnchor, constant: -10),
            
            turnStatusInscription.topAnchor.constraint(equalTo: protagonistAttributesContainmentVessel.bottomAnchor, constant: dynamicSpacing(base: 15)),
            turnStatusInscription.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            turnStatusInscription.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            turnStatusInscription.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            turnStatusInscription.heightAnchor.constraint(equalToConstant: 45),
            
            tesseraArrangement.topAnchor.constraint(equalTo: turnStatusInscription.bottomAnchor, constant: dynamicSpacing(base: 20)),
            tesseraArrangement.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tesseraArrangement.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            tesseraArrangement.heightAnchor.constraint(equalToConstant: 90),
            
            executeConfluenceTessera.topAnchor.constraint(equalTo: tesseraArrangement.bottomAnchor, constant: dynamicSpacing(base: 30)),
            executeConfluenceTessera.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            executeConfluenceTessera.widthAnchor.constraint(equalToConstant: 150),
            executeConfluenceTessera.heightAnchor.constraint(equalToConstant: 50),
            
            terminateTurnTessera.topAnchor.constraint(equalTo: executeConfluenceTessera.bottomAnchor, constant: dynamicSpacing(base: 15)),
            terminateTurnTessera.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            terminateTurnTessera.widthAnchor.constraint(equalToConstant: 150),
            terminateTurnTessera.heightAnchor.constraint(equalToConstant: 50),
            terminateTurnTessera.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])
        
        refreshInterface()
    }
    
    private func commenceNewTurn() {
        gameplayState = .protagonistTurn
        currentTesseraPlacards = TesseraCurator.shared.procureRandomTessera(quantity: 6)
        designatedTesseraIdentifiers.removeAll()
        renderTesseraPlacards()
        refreshInterface()
        refreshTurnStatus()
    }
    
    private func renderTesseraPlacards() {
        // Clear existing tessera visualizations
        tesseraArrangement.arrangedSubviews.forEach { $0.removeFromSuperview() }
        tesseraVisualizations.removeAll()
        
        // Sort tessera placards
        let sortedTesseraPlacards = sortTesseraPlacards(currentTesseraPlacards)
        
        // Create new tessera visualizations
        for tesseraPlacard in sortedTesseraPlacards {
            let tesseraVisualization = TesseraVizualization()
            tesseraVisualization.tesseraPlacard = tesseraPlacard
            tesseraVisualization.isDesignated = designatedTesseraIdentifiers.contains(tesseraPlacard.uniqueIdentifier)
            tesseraVisualization.onInteraction = { [weak self] in
                self?.toggleTesseraDesignation(tesseraPlacard.uniqueIdentifier)
            }
            tesseraVisualizations[tesseraPlacard.uniqueIdentifier] = tesseraVisualization
            tesseraArrangement.addArrangedSubview(tesseraVisualization)
            
            NSLayoutConstraint.activate([
                tesseraVisualization.widthAnchor.constraint(equalToConstant: 80),
                tesseraVisualization.heightAnchor.constraint(equalToConstant: 90)
            ])
        }
    }
    
    private func sortTesseraPlacards(_ placards: [TesseraPlacard]) -> [TesseraPlacard] {
        return placards.sorted { lhs, rhs in
            // First sort by category priority: numeric < recover < defense
            let lhsPriority: Int
            let rhsPriority: Int
            
            switch lhs.placardCategory {
            case .numeric: lhsPriority = 0
            case .recover: lhsPriority = 1
            case .defense: lhsPriority = 2
            }
            
            switch rhs.placardCategory {
            case .numeric: rhsPriority = 0
            case .recover: rhsPriority = 1
            case .defense: rhsPriority = 2
            }
            
            if lhsPriority != rhsPriority {
                return lhsPriority < rhsPriority
            }
            
            // If same category, sort by emblem variant
            if let lhsVariant = lhs.emblemVariant, let rhsVariant = rhs.emblemVariant {
                let lhsVariantOrder = EmblemVariant.allCases.firstIndex(of: lhsVariant) ?? 0
                let rhsVariantOrder = EmblemVariant.allCases.firstIndex(of: rhsVariant) ?? 0
                
                if lhsVariantOrder != rhsVariantOrder {
                    return lhsVariantOrder < rhsVariantOrder
                }
            } else if lhs.emblemVariant != nil {
                return true
            } else if rhs.emblemVariant != nil {
                return false
            }
            
            // Finally sort by numerical value
            if let lhsValue = lhs.numericalValue, let rhsValue = rhs.numericalValue {
                return lhsValue < rhsValue
            } else if lhs.numericalValue != nil {
                return true
            } else if rhs.numericalValue != nil {
                return false
            }
            
            return false
        }
    }
    
    private func toggleTesseraDesignation(_ tesseraIdentifier: UUID) {
        if designatedTesseraIdentifiers.contains(tesseraIdentifier) {
            designatedTesseraIdentifiers.remove(tesseraIdentifier)
        } else {
            designatedTesseraIdentifiers.insert(tesseraIdentifier)
        }
        
        if let tesseraVisualization = tesseraVisualizations[tesseraIdentifier] {
            tesseraVisualization.isDesignated = designatedTesseraIdentifiers.contains(tesseraIdentifier)
        }
    }
    
    @objc private func executeConfluenceTesseraActivated() {
        guard gameplayState == .protagonistTurn else { return }
        
        let designatedTesseraArray = currentTesseraPlacards.filter { designatedTesseraIdentifiers.contains($0.uniqueIdentifier) }
        
        if designatedTesseraArray.isEmpty {
            let notification = EphemeralNotificationVizier()
            notification.configure(appellation: "No Selection", narrative: "Please select tiles to play!", tesseraeAppellations: ["OK"])
            notification.show(in: view)
            return
        }
        
        // Validate that all selected tiles form complete valid combos
        if !ConfluenceDiscerner.shared.validateCompleteMatch(from: designatedTesseraArray) {
            let notification = EphemeralNotificationVizier()
            notification.configure(
                appellation: "Invalid Combo",
                narrative: "Selected tiles don't form a complete valid combo!\n\nValid combos:\n• Pair: 2 identical tiles\n• Sequence: 3 consecutive same suit (e.g., 1-2-3)\n• Triple: 3 identical tiles\n• Kong: 4 identical tiles",
                tesseraeAppellations: ["OK"]
            )
            notification.show(in: view)
            return
        }
        
        let confluences = ConfluenceDiscerner.shared.discernConfluences(from: designatedTesseraArray)
        
        if confluences.isEmpty {
            let notification = EphemeralNotificationVizier()
            notification.configure(
                appellation: "Invalid Combo",
                narrative: "Selected tiles don't form a valid combo!\n\nValid combos:\n• Pair: 2 identical tiles\n• Sequence: 3 consecutive same suit (e.g., 1-2-3)\n• Triple: 3 identical tiles\n• Kong: 4 identical tiles",
                tesseraeAppellations: ["OK"]
            )
            notification.show(in: view)
            return
        }
        
        // Process confluences
        for confluence in confluences {
            processConfluence(confluence)
        }
        
        // Remove utilized tessera
        let utilizedTesseraIdentifiers = Set(confluences.flatMap { $0.tesseraPlacards.map { $0.uniqueIdentifier } })
        currentTesseraPlacards.removeAll { utilizedTesseraIdentifiers.contains($0.uniqueIdentifier) }
        designatedTesseraIdentifiers.removeAll()
        
        // Re-sort and render remaining tessera
        renderTesseraPlacards()
        refreshInterface()
        
        // Check triumph condition
        if adversaryFigment.currentVitality <= 0 {
            handleTriumph()
            return
        }
        
        // If no tessera left, terminate turn
        if currentTesseraPlacards.isEmpty {
            terminateTurnTesseraActivated()
        }
    }
    
    private func processConfluence(_ confluence: DiscernedConfluence) {
        switch confluence.tesseraPlacards.first?.placardCategory {
        case .numeric:
            let offensiveMagnitude = confluence.computeOffensiveMagnitude(foundationalOffense: protagonistMetrics.foundationalOffensivePotency)
            let finalOffensiveMagnitude = max(1, offensiveMagnitude - adversaryFigment.defensiveResilience)
            adversaryFigment.currentVitality = max(0, adversaryFigment.currentVitality - finalOffensiveMagnitude)
            
            // Show offensive animation
            demonstrateOffensiveAnimation(magnitude: finalOffensiveMagnitude, isProtagonistOffense: true)
            
        case .recover:
            let recuperativeMagnitude = confluence.computeRecuperativeMagnitude(foundationalRecuperation: protagonistMetrics.recuperativeMagnitude)
            protagonistMetrics.currentVitality = min(protagonistMetrics.maximumVitality, protagonistMetrics.currentVitality + recuperativeMagnitude)
            
            // Show recuperation animation
            demonstrateRecuperationAnimation(magnitude: recuperativeMagnitude)
            
        case .defense:
            let defensiveAugmentation = confluence.computeDefensiveAugmentation(foundationalDefense: 1)
            currentDefensiveResilience += defensiveAugmentation
            
            // Show defensive augmentation animation
            demonstrateDefensiveAugmentationAnimation(magnitude: defensiveAugmentation)
            
        default:
            break
        }
    }
    
    private func demonstrateOffensiveAnimation(magnitude: Int, isProtagonistOffense: Bool) {
        let inscription = UILabel()
        inscription.text = "-\(magnitude)"
        inscription.font = UIFont.boldSystemFont(ofSize: 32)
        inscription.textColor = isProtagonistOffense ? UIColor.red : UIColor.orange
        inscription.textAlignment = .center
        view.addSubview(inscription)
        inscription.translatesAutoresizingMaskIntoConstraints = false
        
        if isProtagonistOffense {
            inscription.centerXAnchor.constraint(equalTo: adversaryIconographyVessel.centerXAnchor).isActive = true
            inscription.centerYAnchor.constraint(equalTo: adversaryIconographyVessel.centerYAnchor).isActive = true
        } else {
            inscription.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
            inscription.centerYAnchor.constraint(equalTo: protagonistVitalityInscription.centerYAnchor).isActive = true
        }
        
        UIView.animate(withDuration: 1.0, animations: {
            inscription.alpha = 0
            inscription.transform = CGAffineTransform(translationX: 0, y: -50)
        }) { _ in
            inscription.removeFromSuperview()
        }
    }
    
    private func demonstrateRecuperationAnimation(magnitude: Int) {
        let inscription = UILabel()
        inscription.text = "+\(magnitude)"
        inscription.font = UIFont.boldSystemFont(ofSize: 32)
        inscription.textColor = UIColor.green
        inscription.textAlignment = .center
        view.addSubview(inscription)
        inscription.translatesAutoresizingMaskIntoConstraints = false
        
        inscription.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        inscription.centerYAnchor.constraint(equalTo: protagonistVitalityInscription.centerYAnchor).isActive = true
        
        UIView.animate(withDuration: 1.0, animations: {
            inscription.alpha = 0
            inscription.transform = CGAffineTransform(translationX: 0, y: -50)
        }) { _ in
            inscription.removeFromSuperview()
        }
    }
    
    private func demonstrateDefensiveAugmentationAnimation(magnitude: Int) {
        let inscription = UILabel()
        inscription.text = "DEF +\(magnitude)"
        inscription.font = UIFont.boldSystemFont(ofSize: 24)
        inscription.textColor = UIColor.cyan
        inscription.textAlignment = .center
        view.addSubview(inscription)
        inscription.translatesAutoresizingMaskIntoConstraints = false
        
        inscription.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        inscription.centerYAnchor.constraint(equalTo: protagonistDefensiveInscription.centerYAnchor).isActive = true
        
        UIView.animate(withDuration: 1.0, animations: {
            inscription.alpha = 0
            inscription.transform = CGAffineTransform(translationX: 0, y: -30)
        }) { _ in
            inscription.removeFromSuperview()
        }
    }
    
    @objc private func terminateTurnTesseraActivated() {
        guard gameplayState == .protagonistTurn else { return }
        
        gameplayState = .adversaryTurn
        refreshTurnStatus()
        
        // Adversary offends
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            self?.adversaryOffends()
        }
    }
    
    private func adversaryOffends() {
        let offensiveMagnitude = max(1, adversaryFigment.offensivePotency - currentDefensiveResilience)
        protagonistMetrics.currentVitality = max(0, protagonistMetrics.currentVitality - offensiveMagnitude)
        
        demonstrateOffensiveAnimation(magnitude: offensiveMagnitude, isProtagonistOffense: false)
        refreshInterface()
        
        // Check termination
        if protagonistMetrics.currentVitality <= 0 {
            handleTermination()
            return
        }
        
        // Commence new protagonist turn
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            self?.gameplayState = .protagonistTurn
            self?.refreshTurnStatus()
            self?.commenceNewTurn()
        }
    }
    
    private func handleTriumph() {
        gameplayState = .triumph
        
        // Unlock next adversary
        let currentAdversaryIndex = adversaryFigment.lexicographicalIdentifier.first?.asciiValue ?? 65
        if currentAdversaryIndex < 90 { // Not Z
            let nextScalar = UnicodeScalar(currentAdversaryIndex + 1)
            let nextAdversaryIdentifier = String(Character(nextScalar))
            PersistenceSyndic.shared.unlockAdversary(nextAdversaryIdentifier)
        }
        
        // Calculate and award coins based on boss difficulty
        let coinReward = PersistenceSyndic.shared.calculateCoinReward(for: adversaryFigment)
        PersistenceSyndic.shared.augmentNumismaticReserves(coinReward)
        
        let notification = EphemeralNotificationVizier()
        notification.configure(
            appellation: "Victory!",
            narrative: "You defeated \(adversaryFigment.appellation)!\nNext boss unlocked!\n\n💰 You earned \(coinReward) coins!",
            tesseraeAppellations: ["Continue"],
            actionClosures: [
                { [weak self] in
                    self?.dismiss(animated: true)
                }
            ]
        )
        notification.show(in: view)
    }
    
    private func handleTermination() {
        gameplayState = .termination
        
        let notification = EphemeralNotificationVizier()
        notification.configure(
            appellation: "Game Over",
            narrative: "You were defeated by \(adversaryFigment.appellation)!",
            tesseraeAppellations: ["Retry", "Quit"],
            actionClosures: [
                { [weak self] in
                    self?.reinitiateGameplay()
                },
                { [weak self] in
                    self?.dismiss(animated: true)
                }
            ]
        )
        notification.show(in: view)
    }
    
    private func reinitiateGameplay() {
        protagonistMetrics.rejuvenateVitality()
        currentDefensiveResilience = protagonistMetrics.foundationalDefensiveResilience
        adversaryFigment.currentVitality = adversaryFigment.maximumVitality
        gameplayState = .protagonistTurn
        commenceNewTurn()
        refreshInterface()
    }
    
    private func refreshInterface() {
        // Adversary attributes
        adversaryVitalityInscription.text = "HP: \(adversaryFigment.currentVitality)/\(adversaryFigment.maximumVitality)"
        adversaryOffensiveInscription.text = "ATK: \(adversaryFigment.offensivePotency)"
        adversaryDefensiveInscription.text = "DEF: \(adversaryFigment.defensiveResilience)"
        
        // Protagonist attributes
        protagonistVitalityInscription.text = "HP: \(protagonistMetrics.currentVitality)/\(protagonistMetrics.maximumVitality)"
        protagonistOffensiveInscription.text = "ATK: \(protagonistMetrics.foundationalOffensivePotency)"
        protagonistDefensiveInscription.text = "DEF: \(currentDefensiveResilience)"
        
        refreshTurnStatus()
    }
    
    private func refreshTurnStatus() {
        switch gameplayState {
        case .protagonistTurn:
            turnStatusInscription.text = "Your Turn"
            turnStatusInscription.textColor = UIColor(red: 0.3, green: 0.9, blue: 0.3, alpha: 1.0)
            turnStatusInscription.layer.borderColor = UIColor(red: 0.3, green: 0.9, blue: 0.3, alpha: 1.0).cgColor
        case .adversaryTurn:
            turnStatusInscription.text = "Boss Turn"
            turnStatusInscription.textColor = UIColor(red: 0.9, green: 0.3, blue: 0.3, alpha: 1.0)
            turnStatusInscription.layer.borderColor = UIColor(red: 0.9, green: 0.3, blue: 0.3, alpha: 1.0).cgColor
        case .triumph:
            turnStatusInscription.text = "Victory!"
            turnStatusInscription.textColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0)
            turnStatusInscription.layer.borderColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0).cgColor
        case .termination:
            turnStatusInscription.text = "Game Over"
            turnStatusInscription.textColor = UIColor(red: 0.7, green: 0.7, blue: 0.7, alpha: 1.0)
            turnStatusInscription.layer.borderColor = UIColor(red: 0.7, green: 0.7, blue: 0.7, alpha: 1.0).cgColor
        }
    }
    
    @objc private func egressTesseraActivated() {
        let notification = EphemeralNotificationVizier()
        notification.configure(
            appellation: "Quit Game?",
            narrative: "Are you sure you want to quit?",
            tesseraeAppellations: ["Yes", "No"],
            actionClosures: [
                { [weak self] in
                    self?.dismiss(animated: true)
                },
                nil
            ]
        )
        notification.show(in: view)
    }
}
