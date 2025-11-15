//
//  ViewController.swift
//  Counter
//
//  Created by Kirill Martemianov on 15.11.2025.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var counterLabel: UILabel!
    
    @IBOutlet weak var minusBotton: UIButton!
    
    @IBOutlet weak var plusButton: UIButton!
    
    @IBOutlet weak var restartButton: UIButton!
    
    @IBOutlet weak var historyTextView: UITextView!
    
    var counterValue: Int = 0
    
    let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
        return formatter
    } ()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateCounterLabel()
        logAction(message: "История изменений:")
        plusButton.tintColor = .red
        minusBotton.tintColor = .blue
    }
    
    
    @IBAction func didMinus(_ sender: UIButton) {
        if counterValue > 0 {
            counterValue -= 1
            updateCounterLabel()
            logAction(message: "Значение изменено на -1")
        } else {
            logAction(message: "Попытка уменьшить значение счетчика ниже 0")
        }
    }
    
    @IBAction func didPlus(_ sender: UIButton) {
        counterValue += 1
        updateCounterLabel()
        logAction(message: "Значение изменено на +1")
    }
    
    
   
    @IBAction func restartCounterValue(_ sender: UIButton) {
        counterValue = 0
        updateCounterLabel()
        logAction(message: "Значение сброшено")
    }
    
    private func logAction(message: String) {
        let timestamp = dateFormatter.string(from: Date())
        let logEntry = "[\(timestamp)]: \(message)\n"
        
        historyTextView.text += logEntry
        
        let bottom = NSRange(location: historyTextView.text.count - 1, length: 1)
        historyTextView.scrollRangeToVisible(bottom)
    }
    
   private func updateCounterLabel() {
        let prefixText = "Значение счётчика: \n"
        let counterText = "\(counterValue)"
        let fullText = prefixText + counterText
        
        let attribitedString = NSMutableAttributedString(string: fullText)
        if counterLabel.font != nil {
            let largeFont = UIFont.systemFont(ofSize: 150, weight: .bold)
            let counterRange = NSRange(location: prefixText.count, length: counterText.count)
            attribitedString.addAttribute(.font, value: largeFont, range: counterRange)
        }
        counterLabel.attributedText = attribitedString
    }
}

