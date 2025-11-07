//
//  TemplateViewController.swift
//  Delete Account Card
//
//  Created by MAC on 14/07/2025.
//

import UIKit

class TemplateViewController: UIViewController {
    
    override func loadView() {
        super.loadView()
        
        var name = String(describing: type(of: self))
        name.removeLast("controller".count)
        let nib = UINib(nibName: name, bundle: nil)
        let views = nib.instantiate(withOwner: self)
        
        if let firstView = views.first as? UIView {
            self.view = firstView
        }

    }
}
