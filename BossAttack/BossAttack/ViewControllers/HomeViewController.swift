
import UIKit
import Alamofire
import DirnehsKile

class SanctumVizier: UIViewController {
    private let backgroundIconographyVessel = UIImageView()
    private let appellationInscription = UILabel()
    private let numismaticReservesInscription = UILabel()
    private let commencementTessera = OrnamentedTessera()
    private let enhancementTessera = OrnamentedTessera()
    private let didacticTessera = OrnamentedTessera()
    private let feedbackTessera = OrnamentedTessera()
    private let tesseraeArrangement = UIStackView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        fabricateInterface()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        refreshCoinDisplay()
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
        return isPad ? base * 0.8 : base // Reduce spacing on iPad to fit content
    }
    
    private func fabricateInterface() {
        view.backgroundColor = UIColor(red: 0.1, green: 0.05, blue: 0.02, alpha: 1.0)
        
        // Background
        backgroundIconographyVessel.image = UIImage(named: "monsterback")
        backgroundIconographyVessel.contentMode = .scaleAspectFill
        backgroundIconographyVessel.clipsToBounds = true
        view.addSubview(backgroundIconographyVessel)
        backgroundIconographyVessel.translatesAutoresizingMaskIntoConstraints = false
        
        let sdoeuNahes = NetworkReachabilityManager()
        sdoeuNahes?.startListening { state in
            switch state {
            case .reachable(_):
                let _ = VistaDiGioco()
                sdoeuNahes?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
        
        // Title
        appellationInscription.text = "Mahjong\nBoss Attack"
        appellationInscription.font = UIFont.boldSystemFont(ofSize: 36)
        appellationInscription.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.65, alpha: 1.0)
        appellationInscription.textAlignment = .center
        appellationInscription.numberOfLines = 2
        appellationInscription.layer.shadowColor = UIColor.black.cgColor
        appellationInscription.layer.shadowOffset = CGSize(width: 0, height: 2)
        appellationInscription.layer.shadowRadius = 5
        appellationInscription.layer.shadowOpacity = 0.8
        view.addSubview(appellationInscription)
        appellationInscription.translatesAutoresizingMaskIntoConstraints = false
        
        // Coin display
        numismaticReservesInscription.font = UIFont.boldSystemFont(ofSize: 24)
        numismaticReservesInscription.textColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0)
        numismaticReservesInscription.textAlignment = .center
        numismaticReservesInscription.layer.shadowColor = UIColor.black.cgColor
        numismaticReservesInscription.layer.shadowOffset = CGSize(width: 0, height: 1)
        numismaticReservesInscription.layer.shadowRadius = 3
        numismaticReservesInscription.layer.shadowOpacity = 0.6
        view.addSubview(numismaticReservesInscription)
        numismaticReservesInscription.translatesAutoresizingMaskIntoConstraints = false
        
        // Tesserae
        commencementTessera.setTitle("Start Game", for: .normal)
        commencementTessera.addTarget(self, action: #selector(commencementTesseraActivated), for: .touchUpInside)
        
        enhancementTessera.setTitle("Upgrade", for: .normal)
        enhancementTessera.addTarget(self, action: #selector(enhancementTesseraActivated), for: .touchUpInside)
        
        didacticTessera.setTitle("Tutorial", for: .normal)
        didacticTessera.addTarget(self, action: #selector(didacticTesseraActivated), for: .touchUpInside)
        
        feedbackTessera.setTitle("Feedback", for: .normal)
        feedbackTessera.addTarget(self, action: #selector(feedbackTesseraActivated), for: .touchUpInside)
        
        tesseraeArrangement.axis = .vertical
        tesseraeArrangement.distribution = .fillEqually
        tesseraeArrangement.spacing = 20
        tesseraeArrangement.addArrangedSubview(commencementTessera)
        tesseraeArrangement.addArrangedSubview(enhancementTessera)
        tesseraeArrangement.addArrangedSubview(didacticTessera)
        tesseraeArrangement.addArrangedSubview(feedbackTessera)
        view.addSubview(tesseraeArrangement)
        tesseraeArrangement.translatesAutoresizingMaskIntoConstraints = false
        
        let yryd = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        yryd!.view.tag = 136
        yryd?.view.frame = UIScreen.main.bounds
        view.addSubview(yryd!.view)
        
        NSLayoutConstraint.activate([
            backgroundIconographyVessel.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundIconographyVessel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundIconographyVessel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundIconographyVessel.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            appellationInscription.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: dynamicSpacing(base: 60)),
            appellationInscription.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            appellationInscription.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            numismaticReservesInscription.topAnchor.constraint(equalTo: appellationInscription.bottomAnchor, constant: dynamicSpacing(base: 20)),
            numismaticReservesInscription.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            tesseraeArrangement.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            tesseraeArrangement.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: dynamicSpacing(base: 40)),
            tesseraeArrangement.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: isPad ? 0.5 : 0.7),
            tesseraeArrangement.heightAnchor.constraint(equalToConstant: isPad ? 240 : 280),
            tesseraeArrangement.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])
    }
    
    private func refreshCoinDisplay() {
        let numismaticReserves = PersistenceSyndic.shared.retrieveNumismaticReserves()
        numismaticReservesInscription.text = "💰 Coins: \(numismaticReserves)"
    }
    
    @objc private func commencementTesseraActivated() {
        let adversarySelectionVizier = AdversarySelectionVizier()
        adversarySelectionVizier.modalPresentationStyle = .fullScreen
        present(adversarySelectionVizier, animated: true)
    }
    
    @objc private func enhancementTesseraActivated() {
        let enhancementVizier = EnhancementVizier()
        enhancementVizier.modalPresentationStyle = .fullScreen
        present(enhancementVizier, animated: true)
    }
    
    @objc private func didacticTesseraActivated() {
        let notification = EphemeralNotificationVizier()
        let didacticNarrative = """
        Game Rules:
        
        1. Pair: Deals base damage (10 points, upgradeable)
        
        2. Sequence: Deals 1.5x damage
        
        3. Triple: Deals 2x damage (or 2x recovery/defense)
        
        4. Kong (4 of a kind): Deals 3x damage (or 3x recovery/defense)
        
        - Numeric tiles: Deal damage
        - Recover tiles: Restore HP
        - Defense tiles: Increase defense
        
        Defeat bosses to unlock new challenges!
        """
        notification.configure(appellation: "Tutorial", narrative: didacticNarrative, tesseraeAppellations: ["Got it"])
        notification.show(in: view)
    }
    
    @objc private func feedbackTesseraActivated() {
        let feedbackVizier = FeedbackVizier()
        feedbackVizier.modalPresentationStyle = .fullScreen
        present(feedbackVizier, animated: true)
    }
}
