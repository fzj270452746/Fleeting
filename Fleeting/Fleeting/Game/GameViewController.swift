//
//  GameViewController.swift
//  Fleeting
//
//  Created by Zhao on 2025/11/20.
//

import UIKit

class GameViewController: UIViewController {
    
    // MARK: - Properties
    let gameMode: GameModeVariant
    var currentChallenge: GameChallengeConfiguration!
    var activeTilesArray: [MahjongTileEntity] = []
    var tileButtonsArray: [UIButton] = []
    var collectedTilesSet: Set<String> = []
    var targetTilesSet: Set<String> = []
    
    var currentScore: Int = 0
    var roundCounter: Int = 0
    var gameStartTimestamp: Date!
    var revealTimer: Timer?
    var roundStartTimestamp: Date!
    var roundTimer: Timer?
    var currentRoundDuration: TimeInterval = 0
    
    let totalTilesQuantity = 20
    let revealIntervalDuration: TimeInterval = 5.0
    let revealAnimationDuration: TimeInterval = 0.5
    
    // MARK: - UI Components
    let backgroundVisualLayer = UIImageView()
    let overlayDimmingLayer = UIView()
    let scoreDisplayLabel = UILabel()
    let timerDisplayLabel = UILabel()
    let challengeDescriptionLabel = UILabel()
    let tilesContainerView = UIView()
    let progressIndicatorView = UIProgressView(progressViewStyle: .bar)
    let customBackButton = UIButton(type: .custom)
    
    // MARK: - Initialization
    init(gameMode: GameModeVariant) {
        self.gameMode = gameMode
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    deinit {
        invalidateRevealTimer()
        invalidateRoundTimer()
    }
    
    // MARK: - Lifecycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        gameStartTimestamp = Date()
        configureViewHierarchy()
        applyVisualStyling()
        establishConstraints()
        initiateNewRound()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    // MARK: - Setup Methods
    func configureViewHierarchy() {
        view.addSubview(backgroundVisualLayer)
        view.addSubview(overlayDimmingLayer)
        view.addSubview(customBackButton)
        view.addSubview(scoreDisplayLabel)
        view.addSubview(timerDisplayLabel)
        view.addSubview(challengeDescriptionLabel)
        view.addSubview(progressIndicatorView)
        view.addSubview(tilesContainerView)
    }
    
    func applyVisualStyling() {
        // Background configuration
        backgroundVisualLayer.image = UIImage(named: "backImage")
        backgroundVisualLayer.contentMode = .scaleAspectFill
        
        // Overlay dimming layer
        overlayDimmingLayer.backgroundColor = UIColor.black.withAlphaComponent(0.3)
        
        // Custom back button
        customBackButton.setImage(UIImage(systemName: "arrow.left.circle.fill"), for: .normal)
        customBackButton.tintColor = .white
        customBackButton.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        customBackButton.layer.cornerRadius = 22
        customBackButton.contentEdgeInsets = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
        customBackButton.addTarget(self, action: #selector(customBackButtonTapped), for: .touchUpInside)
        
        // Score display label
        scoreDisplayLabel.text = "Score: 0"
        scoreDisplayLabel.font = UIFont.boldSystemFont(ofSize: 24)
        scoreDisplayLabel.textColor = .white
        scoreDisplayLabel.textAlignment = .right
        scoreDisplayLabel.layer.shadowColor = UIColor.black.cgColor
        scoreDisplayLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        scoreDisplayLabel.layer.shadowRadius = 4
        scoreDisplayLabel.layer.shadowOpacity = 0.5
        
        // Timer display label
        timerDisplayLabel.text = "Time: 00:00"
        timerDisplayLabel.font = UIFont.boldSystemFont(ofSize: 24)
        timerDisplayLabel.textColor = .white
        timerDisplayLabel.textAlignment = .center
        timerDisplayLabel.layer.shadowColor = UIColor.black.cgColor
        timerDisplayLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        timerDisplayLabel.layer.shadowRadius = 4
        timerDisplayLabel.layer.shadowOpacity = 0.5
        
        // Challenge description label
        challengeDescriptionLabel.font = UIFont.boldSystemFont(ofSize: 22)
        challengeDescriptionLabel.textColor = .white
        challengeDescriptionLabel.textAlignment = .center
        challengeDescriptionLabel.numberOfLines = 0
        challengeDescriptionLabel.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        challengeDescriptionLabel.layer.cornerRadius = 12
        challengeDescriptionLabel.layer.masksToBounds = true
        challengeDescriptionLabel.layer.shadowColor = UIColor.black.cgColor
        challengeDescriptionLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        challengeDescriptionLabel.layer.shadowRadius = 6
        challengeDescriptionLabel.layer.shadowOpacity = 0.5
        
        // Progress indicator
        progressIndicatorView.progressTintColor = UIColor(red: 0.3, green: 0.8, blue: 0.3, alpha: 1.0)
        progressIndicatorView.trackTintColor = UIColor.white.withAlphaComponent(0.3)
        progressIndicatorView.layer.cornerRadius = 4
        progressIndicatorView.clipsToBounds = true
        progressIndicatorView.transform = CGAffineTransform(scaleX: 1, y: 2)
    }
    
    func establishConstraints() {
        backgroundVisualLayer.translatesAutoresizingMaskIntoConstraints = false
        overlayDimmingLayer.translatesAutoresizingMaskIntoConstraints = false
        customBackButton.translatesAutoresizingMaskIntoConstraints = false
        scoreDisplayLabel.translatesAutoresizingMaskIntoConstraints = false
        timerDisplayLabel.translatesAutoresizingMaskIntoConstraints = false
        challengeDescriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        progressIndicatorView.translatesAutoresizingMaskIntoConstraints = false
        tilesContainerView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            backgroundVisualLayer.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundVisualLayer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundVisualLayer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundVisualLayer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            overlayDimmingLayer.topAnchor.constraint(equalTo: view.topAnchor),
            overlayDimmingLayer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlayDimmingLayer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlayDimmingLayer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            customBackButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            customBackButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            customBackButton.widthAnchor.constraint(equalToConstant: 44),
            customBackButton.heightAnchor.constraint(equalToConstant: 44),
            
            scoreDisplayLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            scoreDisplayLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            scoreDisplayLabel.heightAnchor.constraint(equalToConstant: 44),
            
            timerDisplayLabel.centerYAnchor.constraint(equalTo: customBackButton.centerYAnchor),
            timerDisplayLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            timerDisplayLabel.heightAnchor.constraint(equalToConstant: 44),
            
            challengeDescriptionLabel.topAnchor.constraint(equalTo: customBackButton.bottomAnchor, constant: 20),
            challengeDescriptionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            challengeDescriptionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            challengeDescriptionLabel.heightAnchor.constraint(greaterThanOrEqualToConstant: 50),
            
            progressIndicatorView.topAnchor.constraint(equalTo: challengeDescriptionLabel.bottomAnchor, constant: 16),
            progressIndicatorView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            progressIndicatorView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            progressIndicatorView.heightAnchor.constraint(equalToConstant: 8),
            
            tilesContainerView.topAnchor.constraint(equalTo: progressIndicatorView.bottomAnchor, constant: 20),
            tilesContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tilesContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            tilesContainerView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
        ])
    }
}

