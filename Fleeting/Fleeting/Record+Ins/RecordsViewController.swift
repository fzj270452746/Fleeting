//
//  RecordsViewController.swift
//  Fleeting
//
//  Created by Zhao on 2025/11/20.
//

import UIKit

class RecordsViewController: UIViewController {
    
    // MARK: - Properties
    var gameRecordsArray: [GameRecordEntity] = []
    
    // MARK: - UI Components
    let backgroundVisualLayer = UIImageView()
    let overlayDimmingLayer = UIView()
    let customBackButton = UIButton(type: .custom)
    let titleLabelElement = UILabel()
    let tableViewDisplay = UITableView(frame: .zero, style: .insetGrouped)
    let emptyStateLabel = UILabel()
    let clearAllButton = UIButton(type: .system)
    
    // MARK: - Lifecycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        configureViewHierarchy()
        applyVisualStyling()
        establishConstraints()
        loadGameRecords()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        loadGameRecords()
    }
    
    // MARK: - Setup Methods
    func configureViewHierarchy() {
        view.addSubview(backgroundVisualLayer)
        view.addSubview(overlayDimmingLayer)
        view.addSubview(customBackButton)
        view.addSubview(titleLabelElement)
        view.addSubview(tableViewDisplay)
        view.addSubview(emptyStateLabel)
        view.addSubview(clearAllButton)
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
        titleLabelElement.text = "Game Records"
        titleLabelElement.font = UIFont.boldSystemFont(ofSize: 32)
        titleLabelElement.textColor = .white
        titleLabelElement.textAlignment = .center
        titleLabelElement.layer.shadowColor = UIColor.black.cgColor
        titleLabelElement.layer.shadowOffset = CGSize(width: 0, height: 2)
        titleLabelElement.layer.shadowRadius = 4
        titleLabelElement.layer.shadowOpacity = 0.5
        
        // Table view configuration
        tableViewDisplay.backgroundColor = .clear
        tableViewDisplay.separatorStyle = .none
        tableViewDisplay.delegate = self
        tableViewDisplay.dataSource = self
        tableViewDisplay.register(RecordTableCell.self, forCellReuseIdentifier: "RecordCell")
        
        // Empty state label
        emptyStateLabel.text = "No game records yet.\nStart playing to create records!"
        emptyStateLabel.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        emptyStateLabel.textColor = .white
        emptyStateLabel.textAlignment = .center
        emptyStateLabel.numberOfLines = 0
        emptyStateLabel.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        emptyStateLabel.layer.cornerRadius = 15
        emptyStateLabel.layer.masksToBounds = true
        emptyStateLabel.isHidden = true
        
        // Clear all button
        clearAllButton.setTitle("Clear All Records", for: .normal)
        clearAllButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        clearAllButton.setTitleColor(.white, for: .normal)
        clearAllButton.backgroundColor = UIColor.red.withAlphaComponent(0.8)
        clearAllButton.layer.cornerRadius = 12
        clearAllButton.addTarget(self, action: #selector(clearAllButtonTapped), for: .touchUpInside)
    }
    
    func establishConstraints() {
        backgroundVisualLayer.translatesAutoresizingMaskIntoConstraints = false
        overlayDimmingLayer.translatesAutoresizingMaskIntoConstraints = false
        customBackButton.translatesAutoresizingMaskIntoConstraints = false
        titleLabelElement.translatesAutoresizingMaskIntoConstraints = false
        tableViewDisplay.translatesAutoresizingMaskIntoConstraints = false
        emptyStateLabel.translatesAutoresizingMaskIntoConstraints = false
        clearAllButton.translatesAutoresizingMaskIntoConstraints = false
        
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
            
            tableViewDisplay.topAnchor.constraint(equalTo: titleLabelElement.bottomAnchor, constant: 20),
            tableViewDisplay.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableViewDisplay.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableViewDisplay.bottomAnchor.constraint(equalTo: clearAllButton.topAnchor, constant: -16),
            
            emptyStateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyStateLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            emptyStateLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            emptyStateLabel.heightAnchor.constraint(greaterThanOrEqualToConstant: 100),
            
            clearAllButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            clearAllButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            clearAllButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            clearAllButton.heightAnchor.constraint(equalToConstant: 50),
        ])
    }
    
    // MARK: - Data Management
    func loadGameRecords() {
        gameRecordsArray = GameDataPersistenceManager.sharedInstance.retrieveAllRecords()
        tableViewDisplay.reloadData()
        
        emptyStateLabel.isHidden = !gameRecordsArray.isEmpty
        clearAllButton.isHidden = gameRecordsArray.isEmpty
    }
    
    // MARK: - Action Methods
    @objc func customBackButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    @objc func clearAllButtonTapped() {
        let alertController = UIAlertController(
            title: "Clear All Records",
            message: "Are you sure you want to delete all game records? This action cannot be undone.",
            preferredStyle: .alert
        )
        
        let deleteAction = UIAlertAction(title: "Delete All", style: .destructive) { [weak self] _ in
            GameDataPersistenceManager.sharedInstance.obliterateAllRecords()
            self?.loadGameRecords()
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        
        alertController.addAction(deleteAction)
        alertController.addAction(cancelAction)
        
        present(alertController, animated: true)
    }
}

