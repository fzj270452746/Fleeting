//
//  GameViewController+Logic.swift
//  Fleeting
//
//  Created by Zhao on 2025/11/20.
//

import UIKit

// MARK: - Game Logic Extension
extension GameViewController {
    
    // MARK: - Round Management
    func initiateNewRound() {
        roundCounter += 1
        collectedTilesSet.removeAll()
        targetTilesSet.removeAll()
        
        // Start round timer
        roundStartTimestamp = Date()
        startRoundTimer()
        
        // Generate challenge configuration
        currentChallenge = generateRandomChallenge()
        challengeDescriptionLabel.text = currentChallenge.descriptionText
        
        // Generate random tiles
        activeTilesArray = MahjongCollectionManager.sharedInstance.generateRandomTileArray(quantity: totalTilesQuantity)
        
        // Calculate target tiles
        for tile in activeTilesArray {
            if currentChallenge.validateTile(tile) {
                targetTilesSet.insert(tile.identifier)
            }
        }
        
        // Setup tiles UI
        configureTilesDisplay()
        
        // Start initial reveal sequence
        executeSequentialRevealAnimation()
        
        // Start reveal timer
        scheduleRevealTimer()
        
        // Update progress
        refreshProgressIndicator()
    }
    
    func generateRandomChallenge() -> GameChallengeConfiguration {
        switch gameMode {
        case .specificNumeral:
            let randomNumeral = Int.random(in: 1...9)
            return GameChallengeConfiguration(
                challengeMode: .specificNumeral,
                targetNumeral: randomNumeral,
                requiresOddNumerals: nil
            )
        case .oddOrEvenNumeral:
            let isOdd = Bool.random()
            return GameChallengeConfiguration(
                challengeMode: .oddOrEvenNumeral,
                targetNumeral: nil,
                requiresOddNumerals: isOdd
            )
        }
    }
    
    func configureTilesDisplay() {
        // Remove existing tiles
        tileButtonsArray.forEach { $0.removeFromSuperview() }
        tileButtonsArray.removeAll()
        
        // Calculate layout
        let containerWidth = view.bounds.width - 40
        let containerHeight = view.bounds.height - 300
        
        let columns = determineTileColumns()
        let rows = Int(ceil(Double(totalTilesQuantity) / Double(columns)))
        
        let spacing: CGFloat = 8
        
        // Calculate tile size with 1:1.3 aspect ratio (width:height)
        let availableWidth = (containerWidth - CGFloat(columns - 1) * spacing) / CGFloat(columns)
        let availableHeight = (containerHeight - CGFloat(rows - 1) * spacing) / CGFloat(rows)
        
        // Try to fit by width first
        var tileWidth = availableWidth
        var tileHeight = tileWidth * 1.3
        
        // If height is too large, fit by height instead
        if tileHeight > availableHeight {
            tileHeight = availableHeight
            tileWidth = tileHeight / 1.3
        }
        
        // Create tile buttons
        for (index, tile) in activeTilesArray.enumerated() {
            let button = createTileButton(for: tile, at: index, tileWidth: tileWidth, tileHeight: tileHeight, columns: columns, spacing: spacing)
            tilesContainerView.addSubview(button)
            tileButtonsArray.append(button)
        }
    }
    
    func determineTileColumns() -> Int {
        return 5
    }
    
    func createTileButton(for tile: MahjongTileEntity, at index: Int, tileWidth: CGFloat, tileHeight: CGFloat, columns: Int, spacing: CGFloat) -> UIButton {
        let button = UIButton(type: .custom)
        button.tag = index
        
        let row = index / columns
        let column = index % columns
        
        let xPosition = CGFloat(column) * (tileWidth + spacing)
        let yPosition = CGFloat(row) * (tileHeight + spacing)
        
        button.frame = CGRect(x: xPosition, y: yPosition, width: tileWidth, height: tileHeight)
        button.setImage(tile.tileVisual, for: .normal)
        button.imageView?.contentMode = .scaleAspectFill
        button.imageView?.layer.cornerRadius = 4
        button.imageView?.layer.masksToBounds = true
        button.clipsToBounds = true
        button.addTarget(self, action: #selector(tileButtonTapped(_:)), for: .touchUpInside)
        
        // Add overlay mask
        let overlayMask = UIView(frame: button.bounds)
        overlayMask.backgroundColor = UIColor.darkGray.withAlphaComponent(0.98)
        overlayMask.layer.cornerRadius = 8
        overlayMask.tag = 999
        overlayMask.isUserInteractionEnabled = false
        button.addSubview(overlayMask)
        
        button.layer.cornerRadius = 8
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 4
        button.layer.shadowOpacity = 0.3
        
        return button
    }
    
    // MARK: - Animation Methods
    func executeSequentialRevealAnimation() {
        for (index, button) in tileButtonsArray.enumerated() {
            let delay = Double(index) * 0.15
            
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                self.animateTileReveal(button: button, duration: self.revealAnimationDuration)
            }
        }
    }
    
    func executeBatchRevealAnimation() {
        for (index, button) in tileButtonsArray.enumerated() {
            let delay = Double(index) * 0.15
            
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                self.animateTileReveal(button: button, duration: self.revealAnimationDuration)
            }
        }
    }
    
    func animateTileReveal(button: UIButton, duration: TimeInterval) {
        guard let overlayMask = button.viewWithTag(999) else { return }
        
        UIView.animate(withDuration: 0.2, animations: {
            overlayMask.alpha = 0
        }) { _ in
            UIView.animate(withDuration: 0.2, delay: duration, options: [], animations: {
                overlayMask.alpha = 1
            })
        }
    }
    
    // MARK: - Timer Management
    func scheduleRevealTimer() {
        invalidateRevealTimer()
        revealTimer = Timer.scheduledTimer(withTimeInterval: revealIntervalDuration, repeats: true) { [weak self] _ in
            self?.executeBatchRevealAnimation()
        }
    }
    
    func invalidateRevealTimer() {
        revealTimer?.invalidate()
        revealTimer = nil
    }
    
    func startRoundTimer() {
        invalidateRoundTimer()
        roundTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            self?.updateRoundTimer()
        }
    }
    
    func invalidateRoundTimer() {
        roundTimer?.invalidate()
        roundTimer = nil
    }
    
    func updateRoundTimer() {
        guard let startTime = roundStartTimestamp else { return }
        currentRoundDuration = Date().timeIntervalSince(startTime)
        let minutes = Int(currentRoundDuration) / 60
        let seconds = Int(currentRoundDuration) % 60
        timerDisplayLabel.text = String(format: "Time: %02d:%02d", minutes, seconds)
    }
    
    // MARK: - Tile Interaction
    @objc func tileButtonTapped(_ sender: UIButton) {
        let tileIndex = sender.tag
        guard tileIndex < activeTilesArray.count else { return }
        
        let tappedTile = activeTilesArray[tileIndex]
        
        // Check if already collected
        if collectedTilesSet.contains(tappedTile.identifier) {
            return
        }
        
        // Validate tile selection
        if currentChallenge.validateTile(tappedTile) {
            handleCorrectTileSelection(sender, tile: tappedTile)
        } else {
            handleIncorrectTileSelection(sender)
        }
    }
    
    func handleCorrectTileSelection(_ button: UIButton, tile: MahjongTileEntity) {
        collectedTilesSet.insert(tile.identifier)
        currentScore += 10
        
        // Update UI
        scoreDisplayLabel.text = "Score: \(currentScore)"
        
        // Animate collection
        UIView.animate(withDuration: 0.3, animations: {
            button.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            button.alpha = 0.5
        }) { _ in
            button.isEnabled = false
        }
        
        // Check round completion
        if collectedTilesSet == targetTilesSet {
            completeCurrentRound()
        } else {
            refreshProgressIndicator()
        }
    }
    
    func handleIncorrectTileSelection(_ button: UIButton) {
        currentScore = max(0, currentScore - 5)
        scoreDisplayLabel.text = "Score: \(currentScore)"
        
        // Shake animation
        let animation = CAKeyframeAnimation(keyPath: "transform.translation.x")
        animation.timingFunction = CAMediaTimingFunction(name: .linear)
        animation.duration = 0.5
        animation.values = [-15, 15, -12, 12, -8, 8, -4, 4, 0]
        button.layer.add(animation, forKey: "shake")
    }
    
    func completeCurrentRound() {
        invalidateRevealTimer()
        invalidateRoundTimer()
        
        // Celebration animation
        UIView.animate(withDuration: 0.5, delay: 0.3, options: .curveEaseInOut) {
            self.challengeDescriptionLabel.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
            self.challengeDescriptionLabel.backgroundColor = UIColor(red: 0.2, green: 0.8, blue: 0.2, alpha: 0.8)
        } completion: { _ in
            UIView.animate(withDuration: 0.3) {
                self.challengeDescriptionLabel.transform = .identity
                self.challengeDescriptionLabel.backgroundColor = UIColor.black.withAlphaComponent(0.6)
            } completion: { _ in
                self.initiateNewRound()
            }
        }
    }
    
    func refreshProgressIndicator() {
        let progress = Float(collectedTilesSet.count) / Float(targetTilesSet.count)
        progressIndicatorView.setProgress(progress, animated: true)
    }
    
    // MARK: - Actions
    @objc func customBackButtonTapped() {
        invalidateRevealTimer()
        invalidateRoundTimer()
        presentGameCompletionDialog()
    }
    
    func presentGameCompletionDialog() {
        let elapsedTime = Date().timeIntervalSince(gameStartTimestamp)
        
        let alertController = UIAlertController(
            title: "Game Summary",
            message: "Final Score: \(currentScore)\nRounds Completed: \(roundCounter - 1)\nTime Played: \(formatDuration(elapsedTime))",
            preferredStyle: .alert
        )
        
        let saveAction = UIAlertAction(title: "Save & Exit", style: .default) { [weak self] _ in
            self?.saveGameRecord(duration: elapsedTime)
            self?.navigationController?.popViewController(animated: true)
        }
        
        let continueAction = UIAlertAction(title: "Continue", style: .default) { [weak self] _ in
            self?.scheduleRevealTimer()
            self?.startRoundTimer()
        }
        
        let exitAction = UIAlertAction(title: "Exit Without Saving", style: .destructive) { [weak self] _ in
            self?.navigationController?.popViewController(animated: true)
        }
        
        alertController.addAction(continueAction)
        alertController.addAction(saveAction)
        alertController.addAction(exitAction)
        
        present(alertController, animated: true)
    }
    
    func saveGameRecord(duration: TimeInterval) {
        let record = GameRecordEntity(
            recordIdentifier: UUID().uuidString,
            achievedScore: currentScore,
            gameModeDescription: gameMode.rawValue,
            timestampDate: Date(),
            durationSeconds: duration
        )
        
        GameDataPersistenceManager.sharedInstance.archiveGameRecord(record)
    }
    
    func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

