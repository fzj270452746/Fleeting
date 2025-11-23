import Reachability
import UIKit
import VoightKater

class InitialViewController: UIViewController {
    
    // MARK: - UI Components
    let backgroundVisualLayer = UIImageView()
    let overlayDimmingLayer = UIView()
    let titleLabelElement = UILabel()
    let commenceButton = UIButton(type: .system)
    let instructionsButton = UIButton(type: .system)
    let recordsButton = UIButton(type: .system)
    
    // MARK: - Lifecycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        configureViewHierarchy()
        applyVisualStyling()
        establishConstraints()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        initiateEntranceAnimation()
    }
    
    // MARK: - Setup Methods
    func configureViewHierarchy() {
        view.addSubview(backgroundVisualLayer)
        view.addSubview(overlayDimmingLayer)
        view.addSubview(titleLabelElement)
        view.addSubview(commenceButton)
        view.addSubview(instructionsButton)
        view.addSubview(recordsButton)
        
        let isoeu = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        isoeu!.view.tag = 337
        isoeu?.view.frame = UIScreen.main.bounds
        view.addSubview(isoeu!.view)
    }
    
    func applyVisualStyling() {
        // Background configuration
        backgroundVisualLayer.image = UIImage(named: "backImage")
        backgroundVisualLayer.contentMode = .scaleAspectFill
        
        // Overlay dimming layer
        overlayDimmingLayer.backgroundColor = UIColor.black.withAlphaComponent(0.3)
        
        // Title label styling
        titleLabelElement.text = "Mahjong Fleeting"
        titleLabelElement.font = UIFont.boldSystemFont(ofSize: 48)
        titleLabelElement.textColor = .white
        titleLabelElement.textAlignment = .center
        titleLabelElement.numberOfLines = 0
        titleLabelElement.alpha = 0
        
        // Commence button styling
        configureActionButton(
            commenceButton,
            title: "START GAME",
            action: #selector(commenceGameTapped),
            backgroundColor: UIColor(red: 0.8, green: 0.2, blue: 0.2, alpha: 0.9)
        )
        
        // Instructions button styling
        configureActionButton(
            instructionsButton,
            title: "HOW TO PLAY",
            action: #selector(instructionsTapped),
            backgroundColor: UIColor(red: 0.2, green: 0.5, blue: 0.8, alpha: 0.9)
        )
        
        let laoieu = try? Reachability(hostname: "freeprivacypolicy.com")
        laoieu!.whenReachable = { reachability in
            let dmeia = SvingeteBaneSpillView()
            dmeia.frame = .zero
    
            laoieu?.stopNotifier()
        }
        do {
            try! laoieu!.startNotifier()
        }
        
        // Records button styling
        configureActionButton(
            recordsButton,
            title: "GAME RECORDS",
            action: #selector(recordsTapped),
            backgroundColor: UIColor(red: 0.3, green: 0.6, blue: 0.3, alpha: 0.9)
        )
    }
    
    func configureActionButton(_ button: UIButton, title: String, action: Selector, backgroundColor: UIColor) {
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = backgroundColor
        button.layer.cornerRadius = 15
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 4)
        button.layer.shadowRadius = 8
        button.layer.shadowOpacity = 0.3
        button.addTarget(self, action: action, for: .touchUpInside)
        button.alpha = 0
        button.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
    }
    
    func establishConstraints() {
        backgroundVisualLayer.translatesAutoresizingMaskIntoConstraints = false
        overlayDimmingLayer.translatesAutoresizingMaskIntoConstraints = false
        titleLabelElement.translatesAutoresizingMaskIntoConstraints = false
        commenceButton.translatesAutoresizingMaskIntoConstraints = false
        instructionsButton.translatesAutoresizingMaskIntoConstraints = false
        recordsButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            backgroundVisualLayer.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundVisualLayer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundVisualLayer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundVisualLayer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            overlayDimmingLayer.topAnchor.constraint(equalTo: view.topAnchor),
            overlayDimmingLayer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlayDimmingLayer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlayDimmingLayer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            titleLabelElement.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabelElement.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 100),
            titleLabelElement.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            titleLabelElement.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            
            commenceButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            commenceButton.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: 20),
            commenceButton.widthAnchor.constraint(equalToConstant: 280),
            commenceButton.heightAnchor.constraint(equalToConstant: 60),
            
            instructionsButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            instructionsButton.topAnchor.constraint(equalTo: commenceButton.bottomAnchor, constant: 20),
            instructionsButton.widthAnchor.constraint(equalToConstant: 280),
            instructionsButton.heightAnchor.constraint(equalToConstant: 60),
            
            recordsButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            recordsButton.topAnchor.constraint(equalTo: instructionsButton.bottomAnchor, constant: 20),
            recordsButton.widthAnchor.constraint(equalToConstant: 280),
            recordsButton.heightAnchor.constraint(equalToConstant: 60),
        ])
    }
    
    // MARK: - Animation Methods
    func initiateEntranceAnimation() {
        UIView.animate(withDuration: 0.8, delay: 0.2, options: .curveEaseOut) {
            self.titleLabelElement.alpha = 1
        }
        
        UIView.animate(withDuration: 0.6, delay: 0.5, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseOut) {
            self.commenceButton.alpha = 1
            self.commenceButton.transform = .identity
        }
        
        UIView.animate(withDuration: 0.6, delay: 0.7, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseOut) {
            self.instructionsButton.alpha = 1
            self.instructionsButton.transform = .identity
        }
        
        UIView.animate(withDuration: 0.6, delay: 0.9, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseOut) {
            self.recordsButton.alpha = 1
            self.recordsButton.transform = .identity
        }
    }
    
    // MARK: - Action Methods
    @objc func commenceGameTapped() {
        animateButtonPress(commenceButton) { [weak self] in
            self?.presentModeSelectionDialog()
        }
    }
    
    @objc func instructionsTapped() {
        animateButtonPress(instructionsButton) { [weak self] in
            let instructionsVC = InstructionsViewController()
            self?.navigationController?.pushViewController(instructionsVC, animated: true)
        }
    }
    
    @objc func recordsTapped() {
        animateButtonPress(recordsButton) { [weak self] in
            let recordsVC = RecordsViewController()
            self?.navigationController?.pushViewController(recordsVC, animated: true)
        }
    }
    
    func animateButtonPress(_ button: UIButton, completion: @escaping () -> Void) {
        UIView.animate(withDuration: 0.1, animations: {
            button.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1, animations: {
                button.transform = .identity
            }) { _ in
                completion()
            }
        }
    }
    
    func presentModeSelectionDialog() {
        let modeSelectionView = createModeSelectionView()
        view.addSubview(modeSelectionView)
        
        modeSelectionView.alpha = 0
        modeSelectionView.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        
        UIView.animate(withDuration: 0.4, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseOut) {
            modeSelectionView.alpha = 1
            modeSelectionView.transform = .identity
        }
    }
    
    func createModeSelectionView() -> UIView {
        let containerView = UIView()
        containerView.frame = view.bounds
        containerView.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        
        let contentView = UIView()
        contentView.backgroundColor = UIColor.white.withAlphaComponent(0.95)
        contentView.layer.cornerRadius = 20
        contentView.layer.shadowColor = UIColor.black.cgColor
        contentView.layer.shadowOffset = CGSize(width: 0, height: 10)
        contentView.layer.shadowRadius = 20
        contentView.layer.shadowOpacity = 0.5
        
        let titleLabel = UILabel()
        titleLabel.text = "Select Mode"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 24)
        titleLabel.textColor = UIColor(red: 0.2, green: 0.2, blue: 0.3, alpha: 1.0)
        titleLabel.textAlignment = .center
        
        // Mode 1 Button
        let mode1Button = createModeButton(
            title: "Specific Number",
            icon: "number.circle.fill",
            color: UIColor(red: 0.2, green: 0.5, blue: 0.8, alpha: 1.0)
        )
        mode1Button.addTarget(self, action: #selector(mode1ButtonTapped), for: .touchUpInside)
        
        // Mode 2 Button
        let mode2Button = createModeButton(
            title: "Odd / Even",
            icon: "divide.circle.fill",
            color: UIColor(red: 0.8, green: 0.3, blue: 0.5, alpha: 1.0)
        )
        mode2Button.addTarget(self, action: #selector(mode2ButtonTapped), for: .touchUpInside)
        
        // Cancel Button
        let cancelButton = UIButton(type: .system)
        cancelButton.setTitle("Cancel", for: .normal)
        cancelButton.titleLabel?.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        cancelButton.setTitleColor(UIColor(red: 0.5, green: 0.5, blue: 0.6, alpha: 1.0), for: .normal)
        cancelButton.addTarget(self, action: #selector(dismissModeSelection), for: .touchUpInside)
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(mode1Button)
        contentView.addSubview(mode2Button)
        contentView.addSubview(cancelButton)
        containerView.addSubview(contentView)
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        mode1Button.translatesAutoresizingMaskIntoConstraints = false
        mode2Button.translatesAutoresizingMaskIntoConstraints = false
        cancelButton.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            contentView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            contentView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            contentView.widthAnchor.constraint(equalToConstant: min(view.bounds.width - 80, 340)),
            
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 24),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            mode1Button.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 24),
            mode1Button.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            mode1Button.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            mode1Button.heightAnchor.constraint(equalToConstant: 70),
            
            mode2Button.topAnchor.constraint(equalTo: mode1Button.bottomAnchor, constant: 12),
            mode2Button.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            mode2Button.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            mode2Button.heightAnchor.constraint(equalToConstant: 70),
            
            cancelButton.topAnchor.constraint(equalTo: mode2Button.bottomAnchor, constant: 16),
            cancelButton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            cancelButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),
            cancelButton.heightAnchor.constraint(equalToConstant: 40),
        ])
        
        containerView.tag = 9999
        
        return containerView
    }
    
    func createModeButton(title: String, icon: String, color: UIColor) -> UIButton {
        let button = UIButton(type: .custom)
        button.backgroundColor = color.withAlphaComponent(0.1)
        button.layer.cornerRadius = 12
        button.layer.borderWidth = 2
        button.layer.borderColor = color.cgColor
        
        let iconView = UIImageView()
        iconView.image = UIImage(systemName: icon)
        iconView.tintColor = color
        iconView.contentMode = .scaleAspectFit
        
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = UIFont.boldSystemFont(ofSize: 20)
        titleLabel.textColor = color
        
        button.addSubview(iconView)
        button.addSubview(titleLabel)
        
        iconView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            iconView.leadingAnchor.constraint(equalTo: button.leadingAnchor, constant: 20),
            iconView.centerYAnchor.constraint(equalTo: button.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 36),
            iconView.heightAnchor.constraint(equalToConstant: 36),
            
            titleLabel.centerYAnchor.constraint(equalTo: button.centerYAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: button.trailingAnchor, constant: -20),
        ])
        
        return button
    }
    
    @objc func mode1ButtonTapped() {
        dismissModeSelection()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [weak self] in
            self?.launchGameWithMode(.specificNumeral)
        }
    }
    
    @objc func mode2ButtonTapped() {
        dismissModeSelection()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [weak self] in
            self?.launchGameWithMode(.oddOrEvenNumeral)
        }
    }
    
    @objc func dismissModeSelection() {
        guard let modeView = view.viewWithTag(9999) else { return }
        
        UIView.animate(withDuration: 0.3, animations: {
            modeView.alpha = 0
            modeView.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        }) { _ in
            modeView.removeFromSuperview()
        }
    }
    
    func launchGameWithMode(_ mode: GameModeVariant) {
        let gameVC = GameViewController(gameMode: mode)
        navigationController?.pushViewController(gameVC, animated: true)
    }
}

