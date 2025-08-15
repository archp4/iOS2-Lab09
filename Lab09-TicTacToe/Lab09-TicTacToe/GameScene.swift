//
//  GameScene.swift
//  Lab09-TicTacToe
//
//  Created by Arch Umeshbhai Patel on 2025-08-15.
//

import SpriteKit

class GameScene: SKScene {
    var startAgainButton: SKLabelNode?
    var board: [[String]] = Array(repeating: Array(repeating: "", count: 3), count: 3)
    var isXTurn = true
    var cells: [[SKLabelNode]] = []

    override func didMove(to view: SKView) {
        backgroundColor = .cyan
        drawBoard()
    }

    func drawBoard() {
        let cellSize: CGFloat = 100
        let spacing: CGFloat = 10
        let totalSize = cellSize * 3 + spacing * 2

        let startX = (size.width - totalSize) / 2
        let startY = (size.height + totalSize) / 2

        for row in 0..<3 {
            var rowCells: [SKLabelNode] = []
            for col in 0..<3 {
                let x = startX + CGFloat(col) * (cellSize + spacing)
                let y = startY - CGFloat(row + 1) * (cellSize + spacing)

                // Background Square
                let square = SKShapeNode(rectOf: CGSize(width: cellSize, height: cellSize), cornerRadius: 8)
                square.fillColor = .blue
                square.strokeColor = .darkGray
                square.position = CGPoint(x: x + cellSize / 2, y: y + cellSize / 2)
                square.name = "\(row)-\(col)"
                addChild(square)

                // Label on top
                let label = SKLabelNode(text: "")
                label.fontSize = 50
                label.fontColor = .white
                label.position = square.position
                label.fontName = "OpenSans-Bold"
                label.name = "label-\(row)-\(col)"
                addChild(label)

                rowCells.append(label)
            }
            cells.append(rowCells)
        }
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        let tappedNodes = nodes(at: location)

        for node in tappedNodes {
            if node.name == "startAgainButton" {
                resetGame()
                return
            }

            if let name = node.name, name.contains("-"), !name.contains("label") {
                let parts = name.split(separator: "-").compactMap { Int($0) }
                if parts.count == 2 {
                    let row = parts[0]
                    let col = parts[1]
                    makeMove(row: row, col: col)
                }
            }
        }
    }
    
    func resetGame() {
        // Clear board state
        board = Array(repeating: Array(repeating: "", count: 3), count: 3)
        isXTurn = true

        // Reset all cell labels
        for row in 0..<3 {
            for col in 0..<3 {
                cells[row][col].text = ""
            }
        }

        // Remove game over label and start button
        childNode(withName: "gameOverLabel")?.removeFromParent()
        childNode(withName: "startAgainButton")?.removeFromParent()
        startAgainButton = nil
    }


    func makeMove(row: Int, col: Int) {
        guard board[row][col] == "" else { return }

        let symbol = isXTurn ? "X" : "O"
        board[row][col] = symbol
        cells[row][col].text = symbol
        
        if let winner = checkWinner() {
            showGameOver("\(winner) wins!")
        } else if isBoardFull() {
            showGameOver("Draw!")
        } else {
            isXTurn.toggle()
        }
    }

    func isBoardFull() -> Bool {
        return board.flatMap { $0 }.allSatisfy { !$0.isEmpty }
    }

    func checkWinner() -> String? {
        let lines = [
            [(0,0),(0,1),(0,2)],
            [(1,0),(1,1),(1,2)],
            [(2,0),(2,1),(2,2)],
            [(0,0),(1,0),(2,0)],
            [(0,1),(1,1),(2,1)],
            [(0,2),(1,2),(2,2)],
            [(0,0),(1,1),(2,2)],
            [(0,2),(1,1),(2,0)],
        ]
        for line in lines {
            let symbols = line.map { board[$0.0][$0.1] }
            if symbols[0] != "", symbols.allSatisfy({ $0 == symbols[0] }) {
                return symbols[0]
            }
        }
        return nil
    }

    func showGameOver(_ message: String) {
        let label = SKLabelNode(text: message)
        label.fontSize = 40
        label.fontColor = .red
        label.fontName = "OpenSans-Bold"
        label.position = CGPoint(x: size.width / 2, y: size.height - 80)
        label.name = "gameOverLabel"
        addChild(label)

        let button = SKLabelNode(text: "Start Again")
        button.fontSize = 30
        button.fontColor = .black
        button.fontName = "OpenSans-Bold"
        button.position = CGPoint(x: size.width / 2, y: size.height - 130)
        button.name = "startAgainButton"
        addChild(button)

        startAgainButton = button
    }

}

