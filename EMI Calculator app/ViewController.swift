//
//  ViewController.swift
//  EMI Calculator app
//
//  Created by apple on 24/09/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var principalAmount: UITextField!
    @IBOutlet weak var intrestRate: UITextField!
    @IBOutlet weak var tenureField: UITextField!
    @IBOutlet weak var tenureSegment: UISegmentedControl!
    @IBOutlet weak var amountWords: UILabel!
    @IBOutlet weak var emiTitle: UILabel!
    @IBOutlet weak var labelEmi: UILabel!
    @IBOutlet weak var principleLabel: UILabel!
    @IBOutlet weak var intrestPayable: UILabel!
    @IBOutlet weak var totalPayment: UILabel!
    @IBOutlet weak var labelAmount: UILabel!
    @IBOutlet weak var labelIntrest: UILabel!
    @IBOutlet weak var labelTotal: UILabel!
    @IBOutlet weak var plusBtn: UILabel!
    @IBOutlet weak var equalBtn: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        hideOutput()
    }
    @IBAction func calculateBtn(_ sender: UIButton) {
        guard let principalText = principalAmount.text,
              let interestText = intrestRate.text,
              let tenureText = tenureField.text,
              let principal = Double(principalText),
              let annualRate = Double(interestText),
              let tenureValue = Int(tenureText) else {
            showAlert(title: "Invalid Input", message: "Please enter valid numbers.")
            return
        }
        
        let months: Double
        if tenureSegment.selectedSegmentIndex == 0 {
            months = Double(tenureValue) * 12
        } else {
            months = Double(tenureValue)
        }
        
        let monthlyRate = annualRate / 12 / 100
        let emi = (principal * monthlyRate * pow(1 + monthlyRate, months)) / (pow(1 + monthlyRate, months) - 1)
        let totalPaymentAmount = emi * months
        let interestPayable = totalPaymentAmount - principal
        
        showOutput()
        labelEmi.text = "₹\(String(format: "%.0f", emi))"
        principleLabel.text = "₹\(String(format: "%.0f", principal))"
        intrestPayable.text = "₹\(String(format: "%.0f", interestPayable))"
        totalPayment.text = "₹\(String(format: "%.0f", totalPaymentAmount))"
        
        amountWords.text = numberToWords(Int(principal))
        labelAmount.text = "Principal Amount"
        labelIntrest.text = "Interest Payable"
        labelTotal.text = "Total Payment"
    }
    
    
    @IBAction func resetBtn(_ sender: UIButton) {
        principalAmount.text = ""
        intrestRate.text = ""
        tenureField.text = ""
        tenureSegment.selectedSegmentIndex = 0
        hideOutput()
        
    }
    
    @IBAction func tenureSegmentChanged(_ sender: UISegmentedControl) {
        switch sender.selectedSegmentIndex {
        case 0:
            tenureField.placeholder = "Years"
        case 1:
            tenureField.placeholder = "Months"
        default:
            break
        }
    }
        
        func hideOutput() {
            amountWords.isHidden = true
            principleLabel.isHidden = true
            intrestPayable.isHidden = true
            totalPayment.isHidden = true
            emiTitle.isHidden = true
            labelEmi.isHidden = true
            labelAmount.isHidden = true
            labelIntrest.isHidden = true
            labelTotal.isHidden = true
            plusBtn.isHidden = true
            equalBtn.isHidden = true
            
        }
        
        func showOutput() {
            amountWords.isHidden = false
            principleLabel.isHidden = false
            intrestPayable.isHidden = false
            totalPayment.isHidden = false
            emiTitle.isHidden = false
            labelEmi.isHidden = false
            labelAmount.isHidden = false
            labelIntrest.isHidden = false
            labelTotal.isHidden = false
            plusBtn.isHidden = false
            equalBtn.isHidden = false
        }
        
        func showAlert(title: String, message: String) {
            let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(alert, animated: true)
        }
        
        func numberToWords(_ number: Int) -> String {
            let formatter = NumberFormatter()
            formatter.numberStyle = .spellOut
            return formatter.string(from: NSNumber(value: number))?.capitalized ?? ""
        }
        
        
    }
    
    
    
    

