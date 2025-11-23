//
//  RecordsViewController+TableView.swift
//  Fleeting
//
//  Created by Zhao on 2025/11/20.
//

import UIKit

// MARK: - Table View Delegate & DataSource
extension RecordsViewController: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return gameRecordsArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "RecordCell", for: indexPath) as? RecordTableCell else {
            return UITableViewCell()
        }
        
        let record = gameRecordsArray[indexPath.row]
        cell.configureWithRecord(record)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let record = gameRecordsArray[indexPath.row]
            GameDataPersistenceManager.sharedInstance.obliterateRecord(withIdentifier: record.recordIdentifier)
            loadGameRecords()
        }
    }
    
    func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "Delete"
    }
}

// MARK: - Custom Table View Cell
class RecordTableCell: UITableViewCell {
    
    let containerBackgroundView = UIView()
    let scoreLabel = UILabel()
    let modeLabel = UILabel()
    let dateLabel = UILabel()
    let durationLabel = UILabel()
    let rankIconImageView = UIImageView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureViewHierarchy()
        applyVisualStyling()
        establishConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureViewHierarchy() {
        backgroundColor = .clear
        selectionStyle = .none
        
        contentView.addSubview(containerBackgroundView)
        containerBackgroundView.addSubview(rankIconImageView)
        containerBackgroundView.addSubview(scoreLabel)
        containerBackgroundView.addSubview(modeLabel)
        containerBackgroundView.addSubview(dateLabel)
        containerBackgroundView.addSubview(durationLabel)
    }
    
    func applyVisualStyling() {
        containerBackgroundView.backgroundColor = UIColor.white.withAlphaComponent(0.15)
        containerBackgroundView.layer.cornerRadius = 12
        containerBackgroundView.layer.borderWidth = 1
        containerBackgroundView.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
        
        rankIconImageView.image = UIImage(systemName: "star.fill")
        rankIconImageView.tintColor = UIColor(red: 1.0, green: 0.8, blue: 0.2, alpha: 1.0)
        rankIconImageView.contentMode = .scaleAspectFit
        
        scoreLabel.font = UIFont.boldSystemFont(ofSize: 28)
        scoreLabel.textColor = .white
        scoreLabel.textAlignment = .left
        
        modeLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        modeLabel.textColor = UIColor(red: 0.8, green: 0.9, blue: 1.0, alpha: 1.0)
        modeLabel.textAlignment = .left
        
        dateLabel.font = UIFont.systemFont(ofSize: 14)
        dateLabel.textColor = UIColor.white.withAlphaComponent(0.8)
        dateLabel.textAlignment = .left
        
        durationLabel.font = UIFont.systemFont(ofSize: 14)
        durationLabel.textColor = UIColor.white.withAlphaComponent(0.8)
        durationLabel.textAlignment = .right
    }
    
    func establishConstraints() {
        containerBackgroundView.translatesAutoresizingMaskIntoConstraints = false
        rankIconImageView.translatesAutoresizingMaskIntoConstraints = false
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        modeLabel.translatesAutoresizingMaskIntoConstraints = false
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        durationLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            containerBackgroundView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            containerBackgroundView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerBackgroundView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            containerBackgroundView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            rankIconImageView.topAnchor.constraint(equalTo: containerBackgroundView.topAnchor, constant: 16),
            rankIconImageView.leadingAnchor.constraint(equalTo: containerBackgroundView.leadingAnchor, constant: 16),
            rankIconImageView.widthAnchor.constraint(equalToConstant: 30),
            rankIconImageView.heightAnchor.constraint(equalToConstant: 30),
            
            scoreLabel.centerYAnchor.constraint(equalTo: rankIconImageView.centerYAnchor),
            scoreLabel.leadingAnchor.constraint(equalTo: rankIconImageView.trailingAnchor, constant: 12),
            
            modeLabel.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 8),
            modeLabel.leadingAnchor.constraint(equalTo: containerBackgroundView.leadingAnchor, constant: 16),
            modeLabel.trailingAnchor.constraint(equalTo: containerBackgroundView.trailingAnchor, constant: -16),
            
            dateLabel.topAnchor.constraint(equalTo: modeLabel.bottomAnchor, constant: 4),
            dateLabel.leadingAnchor.constraint(equalTo: containerBackgroundView.leadingAnchor, constant: 16),
            
            durationLabel.centerYAnchor.constraint(equalTo: dateLabel.centerYAnchor),
            durationLabel.trailingAnchor.constraint(equalTo: containerBackgroundView.trailingAnchor, constant: -16),
        ])
    }
    
    func configureWithRecord(_ record: GameRecordEntity) {
        scoreLabel.text = "\(record.achievedScore) pts"
        modeLabel.text = "Mode: \(record.gameModeDescription)"
        dateLabel.text = record.formattedDateString
        durationLabel.text = "⏱ \(record.formattedDurationString)"
        
        // Set rank icon based on score
        if record.achievedScore >= 200 {
            rankIconImageView.tintColor = UIColor(red: 1.0, green: 0.8, blue: 0.2, alpha: 1.0) // Gold
        } else if record.achievedScore >= 100 {
            rankIconImageView.tintColor = UIColor(red: 0.8, green: 0.8, blue: 0.9, alpha: 1.0) // Silver
        } else {
            rankIconImageView.tintColor = UIColor(red: 0.8, green: 0.5, blue: 0.3, alpha: 1.0) // Bronze
        }
    }
}

