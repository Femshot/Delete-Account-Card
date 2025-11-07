//
//  AlternateViewController.swift
//  Delete Account Card
//
//  Created by MAC on 14/07/2025.
//

import UIKit

class AlternateViewController: TemplateViewController {
    
    @IBOutlet weak var deleteCard: UIView!
    @IBOutlet weak var cancelButton: UIButton!
    @IBOutlet weak var holdToDelete: UIView!
    @IBOutlet weak var accountDeleted: UIView!
    @IBOutlet weak var deleteProgress: UIView!
    @IBOutlet weak var progress: NSLayoutConstraint!
    @IBOutlet weak var deletelabel: UILabel!
    private var proTimer: Timer!
    private var progressCompleted = false
    
    override func loadView() {
        super.loadView()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
        
        let deleteHold = UILongPressGestureRecognizer(target: self, action: #selector(deleteAction(_:)))
        deleteHold.minimumPressDuration = 0.3
        holdToDelete.addGestureRecognizer(deleteHold)
        progress.constant = 0
    }
    
    func setup() {
        deleteCard.layer.cornerRadius = 30
        holdToDelete.layer.cornerRadius = 15
        deleteProgress.layer.cornerRadius = 15
        accountDeleted.layer.cornerRadius = 15
        deleteCard.backgroundColor = .appDarkGray
        deletelabel.text = "Are you sure you want to delete our account? All data will be wiped off."
    }
    
    @IBAction func dismiss(_ sender: Any) {
        dismiss(animated: true)
    }
    
    @objc func deleteAction(_ gesture: UILongPressGestureRecognizer) {

        switch gesture.state {
        case .began:
            self.timeit()
        case .ended, .failed, .cancelled:
            proTimer?.invalidate()
            proTimer = nil
            if !progressCompleted {
                resetProgress()
            }
        default:
            break
        }
        
    }
    
    func timeit() {
        let maxWidth = Double(holdToDelete.bounds.width)
        let increment = maxWidth / 6.0
        var movedWidth = 0.0 // Reset at start

        proTimer = Timer(timeInterval: 0.5, repeats: true, block: { [weak self] timer in
            guard let self = self else { return }

            movedWidth += increment
            self.progress.constant = movedWidth
            self.view.layoutIfNeeded() // reset layout in view
//            print(self.movedWidth, "of", maxWidth)

            if movedWidth > maxWidth {
                progressCompleted = true
                accountDeleted.isHidden = false
                holdToDelete.isHidden = true
                timer.invalidate()
            }
        })

        RunLoop.current.add(proTimer!, forMode: .common) // add, to run loop
    }
    
    
    func resetProgress() {
        UIView.animate(withDuration: 0.3) {
            self.progress.constant = 0.0
            self.view.layoutIfNeeded()
        }
        
    }
    
    //    func timeit() {
    //
    //        let maxWidth = Double(holdToDelete.bounds.width)
    //        let increment = maxWidth/5.0
    //        movedWidth = 0.0
    //
    ////        for i in 1...Int(maxWidth) {
    ////            self.progress.constant = Double(i)
    ////        }
    //
    //        proTimer = Timer(timeInterval: 1, repeats: true, block: { [self]timer in
    //            movedWidth += increment
    //            self.progress.constant = movedWidth
    //            print("Okay")
    //
    //            if movedWidth >= maxWidth {
    //                print("Ended")
    //                timer.invalidate()
    //            }
    //        })
    //    }
        
}
