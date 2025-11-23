//
//  InstructionsViewController.swift
//  Fleeting
//
//  Created by Zhao on 2025/11/20.
//

import UIKit

class InstructionsViewController: UIViewController {
    
    // MARK: - UI Components
    let backgroundVisualLayer = UIImageView()
    let overlayDimmingLayer = UIView()
    let customBackButton = UIButton(type: .custom)
    let titleLabelElement = UILabel()
    let scrollContainerView = UIScrollView()
    let contentStackView = UIStackView()
    
    // MARK: - Lifecycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        configureViewHierarchy()
        applyVisualStyling()
        establishConstraints()
        populateInstructionsContent()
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
        view.addSubview(titleLabelElement)
        view.addSubview(scrollContainerView)
        scrollContainerView.addSubview(contentStackView)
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
        
        // Title label
        titleLabelElement.text = "How To Play"
        titleLabelElement.font = UIFont.boldSystemFont(ofSize: 32)
        titleLabelElement.textColor = .white
        titleLabelElement.textAlignment = .center
        titleLabelElement.layer.shadowColor = UIColor.black.cgColor
        titleLabelElement.layer.shadowOffset = CGSize(width: 0, height: 2)
        titleLabelElement.layer.shadowRadius = 4
        titleLabelElement.layer.shadowOpacity = 0.5
        
        // Scroll view configuration
        scrollContainerView.showsVerticalScrollIndicator = true
        scrollContainerView.alwaysBounceVertical = true
        
        // Stack view configuration
        contentStackView.axis = .vertical
        contentStackView.spacing = 20
        contentStackView.alignment = .fill
        contentStackView.distribution = .fill
    }
    
    func establishConstraints() {
        backgroundVisualLayer.translatesAutoresizingMaskIntoConstraints = false
        overlayDimmingLayer.translatesAutoresizingMaskIntoConstraints = false
        customBackButton.translatesAutoresizingMaskIntoConstraints = false
        titleLabelElement.translatesAutoresizingMaskIntoConstraints = false
        scrollContainerView.translatesAutoresizingMaskIntoConstraints = false
        contentStackView.translatesAutoresizingMaskIntoConstraints = false
        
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
            
            titleLabelElement.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            titleLabelElement.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabelElement.heightAnchor.constraint(equalToConstant: 44),
            
            scrollContainerView.topAnchor.constraint(equalTo: titleLabelElement.bottomAnchor, constant: 20),
            scrollContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollContainerView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            
            contentStackView.topAnchor.constraint(equalTo: scrollContainerView.topAnchor, constant: 20),
            contentStackView.leadingAnchor.constraint(equalTo: scrollContainerView.leadingAnchor, constant: 20),
            contentStackView.trailingAnchor.constraint(equalTo: scrollContainerView.trailingAnchor, constant: -20),
            contentStackView.bottomAnchor.constraint(equalTo: scrollContainerView.bottomAnchor, constant: -20),
            contentStackView.widthAnchor.constraint(equalTo: scrollContainerView.widthAnchor, constant: -40),
        ])
    }
    
    // MARK: - Content Population
    func populateInstructionsContent() {
        let sections: [(String, String)] = [
            ("Goal", "Memorize mahjong tiles and collect the ones that match the requirement."),
            
            ("How to Play", """
            1. Tiles reveal in sequence at the start
            2. Memorize their positions
            3. Tap tiles that match the requirement
            4. Every 5 seconds, tiles reveal again
            5. Collect all matching tiles to win
            """),
            
            ("Game Modes", """
            • Specific Number: Collect tiles with a specific number
            • Odd/Even: Collect tiles with odd or even numbers
            """),
            
            ("Scoring", """
            • Correct selection: +10 points
            • Wrong selection: -5 points
            • Complete rounds quickly for higher scores
            """),
            
            ("Tips", """
            • Focus during the initial reveal
            • Use periodic reveals to verify positions
            • Develop a systematic scanning pattern
            """)
        ]
        
        for (title, content) in sections {
            let sectionCard = createInstructionCard(title: title, content: content)
            contentStackView.addArrangedSubview(sectionCard)
        }
    }
    
    func createInstructionCard(title: String, content: String) -> UIView {
        let cardContainer = UIView()
        cardContainer.backgroundColor = UIColor.white.withAlphaComponent(0.15)
        cardContainer.layer.cornerRadius = 15
        cardContainer.layer.borderWidth = 1
        cardContainer.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
        
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = UIFont.boldSystemFont(ofSize: 20)
        titleLabel.textColor = .white
        titleLabel.numberOfLines = 0
        
        let contentLabel = UILabel()
        contentLabel.text = content
        contentLabel.font = UIFont.systemFont(ofSize: 16)
        contentLabel.textColor = UIColor.white.withAlphaComponent(0.9)
        contentLabel.numberOfLines = 0
        
        cardContainer.addSubview(titleLabel)
        cardContainer.addSubview(contentLabel)
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        contentLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: cardContainer.topAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: cardContainer.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: cardContainer.trailingAnchor, constant: -16),
            
            contentLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            contentLabel.leadingAnchor.constraint(equalTo: cardContainer.leadingAnchor, constant: 16),
            contentLabel.trailingAnchor.constraint(equalTo: cardContainer.trailingAnchor, constant: -16),
            contentLabel.bottomAnchor.constraint(equalTo: cardContainer.bottomAnchor, constant: -16),
        ])
        
        return cardContainer
    }
    
    // MARK: - Action Methods
    @objc func customBackButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
}

