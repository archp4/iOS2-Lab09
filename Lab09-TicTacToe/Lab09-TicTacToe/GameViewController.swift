//
//  GameViewController.swift
//  Lab09-TicTacToe
//
//  Created by Arch Umeshbhai Patel on 2025-08-15.
//

import UIKit
import SpriteKit

class GameViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()

        if let view = self.view as? SKView {
            // Load the SKScene from GameScene.swift
            let scene = GameScene(size: view.bounds.size)
            scene.scaleMode = .resizeFill

            // Present the scene
            view.presentScene(scene)

            view.ignoresSiblingOrder = true
            view.showsFPS = true
            view.showsNodeCount = true
        }
    }

    override var prefersStatusBarHidden: Bool {
        return true
    }
}
