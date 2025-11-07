//
//  RootViewController.swift
//  Delete Account Card
//
//  Created by MAC on 14/07/2025.
//

import UIKit

class RootViewController: TemplateViewController {
    
    override func loadView() {
        super.loadView()
    }
    
    @IBAction func goToDelete(_ sender: UIButton) {
        let AVC = AlternateViewController()
        present(AVC, animated: true)
    }
    
}
