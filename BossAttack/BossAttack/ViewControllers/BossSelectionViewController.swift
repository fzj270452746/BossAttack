//
//  BossSelectionViewController.swift
//  BossAttack
//
//  Created by Hades on 11/5/25.
//

import UIKit

class AdversarySelectionVizier: UIViewController {
    private let backgroundIconographyVessel = UIImageView()
    private let appellationInscription = UILabel()
    private let aggregationVessel: UICollectionView
    private let egressTessera = OrnamentedTessera()
    private var adversaries: [AdversaryFigment] = []
    private var unlockedAdversaries: Set<String> = []
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumInteritemSpacing = 15
        layout.minimumLineSpacing = 15
        aggregationVessel = UICollectionView(frame: .zero, collectionViewLayout: layout)
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
    }
    
    required init?(coder: NSCoder) {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumInteritemSpacing = 15
        layout.minimumLineSpacing = 15
        aggregationVessel = UICollectionView(frame: .zero, collectionViewLayout: layout)
        super.init(coder: coder)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        adversaries = AdversaryFigment.fabricateAdversaries()
        unlockedAdversaries = PersistenceSyndic.shared.retrieveUnlockedAdversaries()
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
        appellationInscription.text = "Select Boss"
        appellationInscription.font = UIFont.boldSystemFont(ofSize: 32)
        appellationInscription.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.65, alpha: 1.0)
        appellationInscription.textAlignment = .center
        appellationInscription.layer.shadowColor = UIColor.black.cgColor
        appellationInscription.layer.shadowOffset = CGSize(width: 0, height: 2)
        appellationInscription.layer.shadowRadius = 5
        appellationInscription.layer.shadowOpacity = 0.8
        view.addSubview(appellationInscription)
        appellationInscription.translatesAutoresizingMaskIntoConstraints = false
        
        // Egress tessera
        egressTessera.setTitle("Back", for: .normal)
        egressTessera.addTarget(self, action: #selector(egressTesseraActivated), for: .touchUpInside)
        view.addSubview(egressTessera)
        egressTessera.translatesAutoresizingMaskIntoConstraints = false
        
        // Aggregation vessel
        aggregationVessel.backgroundColor = .clear
        aggregationVessel.delegate = self
        aggregationVessel.dataSource = self
        aggregationVessel.register(AdversaryCell.self, forCellWithReuseIdentifier: "AdversaryCell")
        view.addSubview(aggregationVessel)
        aggregationVessel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            backgroundIconographyVessel.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundIconographyVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundIconographyVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundIconographyVessel.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            appellationInscription.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            appellationInscription.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            appellationInscription.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            egressTessera.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            egressTessera.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            egressTessera.widthAnchor.constraint(equalToConstant: 80),
            egressTessera.heightAnchor.constraint(equalToConstant: 40),
            
            aggregationVessel.topAnchor.constraint(equalTo: appellationInscription.bottomAnchor, constant: 20),
            aggregationVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            aggregationVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            aggregationVessel.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])
    }
    
    @objc private func egressTesseraActivated() {
        dismiss(animated: true)
    }
}

extension AdversarySelectionVizier: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return adversaries.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "AdversaryCell", for: indexPath) as! AdversaryCell
        let adversary = adversaries[indexPath.item]
        let isUnlocked = unlockedAdversaries.contains(adversary.lexicographicalIdentifier)
        cell.configure(adversary: adversary, isUnlocked: isUnlocked)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (collectionView.bounds.width - 45) / 2
        return CGSize(width: width, height: 200)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let adversary = adversaries[indexPath.item]
        let isUnlocked = unlockedAdversaries.contains(adversary.lexicographicalIdentifier)
        
        if isUnlocked {
            let gameplayVizier = GameplayVizier()
            gameplayVizier.adversaryFigment = adversary
            gameplayVizier.modalPresentationStyle = .fullScreen
            present(gameplayVizier, animated: true)
        } else {
            let notification = EphemeralNotificationVizier()
            notification.configure(appellation: "Locked", narrative: "Defeat previous bosses to unlock this one!", tesseraeAppellations: ["OK"])
            notification.show(in: view)
        }
    }
}

class AdversaryCell: UICollectionViewCell {
    private let containmentVessel = UIView()
    private let adversaryIconographyVessel = UIImageView()
    private let appellationInscription = UILabel()
    private let metricsInscription = UILabel()
    private let lockIconographyVessel = UIImageView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        fabricateInterface()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        fabricateInterface()
    }
    
    private func fabricateInterface() {
        contentView.addSubview(containmentVessel)
        containmentVessel.translatesAutoresizingMaskIntoConstraints = false
        
        containmentVessel.backgroundColor = UIColor(red: 0.15, green: 0.10, blue: 0.05, alpha: 0.9)
        containmentVessel.layer.cornerRadius = 15
        containmentVessel.layer.borderWidth = 2
        containmentVessel.layer.borderColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0).cgColor
        
        adversaryIconographyVessel.contentMode = .scaleAspectFit
        containmentVessel.addSubview(adversaryIconographyVessel)
        adversaryIconographyVessel.translatesAutoresizingMaskIntoConstraints = false
        
        appellationInscription.font = UIFont.boldSystemFont(ofSize: 18)
        appellationInscription.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.65, alpha: 1.0)
        appellationInscription.textAlignment = .center
        containmentVessel.addSubview(appellationInscription)
        appellationInscription.translatesAutoresizingMaskIntoConstraints = false
        
        metricsInscription.font = UIFont.systemFont(ofSize: 12)
        metricsInscription.textColor = UIColor(red: 0.9, green: 0.8, blue: 0.7, alpha: 1.0)
        metricsInscription.textAlignment = .center
        metricsInscription.numberOfLines = 0
        containmentVessel.addSubview(metricsInscription)
        metricsInscription.translatesAutoresizingMaskIntoConstraints = false
        
        lockIconographyVessel.image = UIImage(systemName: "lock.fill")
        lockIconographyVessel.tintColor = UIColor(red: 0.7, green: 0.7, blue: 0.7, alpha: 1.0)
        lockIconographyVessel.contentMode = .scaleAspectFit
        containmentVessel.addSubview(lockIconographyVessel)
        lockIconographyVessel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            containmentVessel.topAnchor.constraint(equalTo: contentView.topAnchor),
            containmentVessel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containmentVessel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            containmentVessel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            adversaryIconographyVessel.topAnchor.constraint(equalTo: containmentVessel.topAnchor, constant: 10),
            adversaryIconographyVessel.centerXAnchor.constraint(equalTo: containmentVessel.centerXAnchor),
            adversaryIconographyVessel.widthAnchor.constraint(equalToConstant: 80),
            adversaryIconographyVessel.heightAnchor.constraint(equalToConstant: 80),
            
            appellationInscription.topAnchor.constraint(equalTo: adversaryIconographyVessel.bottomAnchor, constant: 8),
            appellationInscription.leadingAnchor.constraint(equalTo: containmentVessel.leadingAnchor, constant: 8),
            appellationInscription.trailingAnchor.constraint(equalTo: containmentVessel.trailingAnchor, constant: -8),
            
            metricsInscription.topAnchor.constraint(equalTo: appellationInscription.bottomAnchor, constant: 5),
            metricsInscription.leadingAnchor.constraint(equalTo: containmentVessel.leadingAnchor, constant: 8),
            metricsInscription.trailingAnchor.constraint(equalTo: containmentVessel.trailingAnchor, constant: -8),
            metricsInscription.bottomAnchor.constraint(lessThanOrEqualTo: containmentVessel.bottomAnchor, constant: -10),
            
            lockIconographyVessel.centerXAnchor.constraint(equalTo: containmentVessel.centerXAnchor),
            lockIconographyVessel.centerYAnchor.constraint(equalTo: containmentVessel.centerYAnchor),
            lockIconographyVessel.widthAnchor.constraint(equalToConstant: 40),
            lockIconographyVessel.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    func configure(adversary: AdversaryFigment, isUnlocked: Bool) {
        appellationInscription.text = adversary.appellation
        adversaryIconographyVessel.image = UIImage(named: adversary.iconographyDenomination)
        metricsInscription.text = "HP: \(adversary.maximumVitality)\nATK: \(adversary.offensivePotency)\nDEF: \(adversary.defensiveResilience)"
        
        if isUnlocked {
            lockIconographyVessel.isHidden = true
            containmentVessel.alpha = 1.0
        } else {
            lockIconographyVessel.isHidden = false
            containmentVessel.alpha = 0.5
        }
    }
}
