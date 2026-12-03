//
//  ViewController.swift
//  EggTimer
//
//  Created by Angela Yu on 08/07/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit
import AVFAudio

class ViewController: UIViewController {
    
    let eggTimes = ["Soft": 3, "Medium": 4, "Hard": 7]
    var secondsRemaining = 60
    var startingSeconds = 60
    var timer = Timer()
    var player: AVAudioPlayer!

    @IBOutlet weak var cookingProgress: UIProgressView!
    @IBOutlet weak var titleLabel: UILabel!
    
    @IBAction func hardnessSelected(_ sender: UIButton) {
        
        timer.invalidate()
        
        let hardness = sender.currentTitle!
        secondsRemaining = eggTimes[hardness]!
        startingSeconds = secondsRemaining
        cookingProgress.progress = 0
        titleLabel.text = hardness
        
        timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(updateTimer), userInfo: nil, repeats: true)
    }

    @objc func updateTimer() {
        if (secondsRemaining > 0) {
            //titleLabel.text = "\(secondsRemaining) seconds."
            secondsRemaining -= 1
            cookingProgress.progress = Float(startingSeconds - secondsRemaining) / Float(startingSeconds)
        }
        else {
            timer.invalidate()
            titleLabel.text = "DONE!"
            playAlarm()
        }
    }
    
    func playAlarm() {
        let url = Bundle.main.url(forResource: "alarm_sound", withExtension:"mp3")
        player = try! AVAudioPlayer(contentsOf: url!)
        player.play()
    }
}
