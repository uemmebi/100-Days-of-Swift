import SwiftUI

struct ContentView: View {

    let moves = ["Rock", "Paper", "Scissors"]
    let emojis = ["🪨", "📄", "✂️"]

    @State private var computerChoice = Int.random(in: 0...2)
    @State private var shouldWin = Bool.random()
    @State private var score = 0
    @State private var questionNumber = 1
    @State private var gameOver = false

    var body: some View {
        VStack(spacing: 30) {

            Text("Rock, Paper, Scissors")
                .font(.largeTitle.bold())

            Spacer()

            Text("Computer chose:")
                .font(.headline)

            Text(emojis[computerChoice])
                .font(.system(size: 80))

            Text(moves[computerChoice])
                .font(.title)

            Text("You must \(shouldWin ? "WIN" : "LOSE")")
                .font(.title.bold())
                .foregroundStyle(shouldWin ? .green : .red)

            HStack(spacing: 20) {
                ForEach(0..<3) { number in
                    Button {
                        checkAnswer(number)
                    } label: {
                        VStack {
                            Text(emojis[number])
                                .font(.system(size: 50))

                            Text(moves[number])
                        }
                    }
                    .buttonStyle(.bordered)
                }
            }

            Spacer()

            Text("Score: \(score)")
                .font(.title2.bold())

            Text("Question \(questionNumber) of 10")
                .font(.headline)
        }
        .padding()
        .alert("Game Over!", isPresented: $gameOver) {
            Button("Play Again") {
                restartGame()
            }
        } message: {
            Text("Your final score is \(score).")
        }
    }

    func checkAnswer(_ playerChoice: Int) {

        let correctChoice = shouldWin
            ? (computerChoice + 1) % 3
            : (computerChoice + 2) % 3

        if playerChoice == correctChoice {
            score += 1
        } else {
            score -= 1
        }

        if questionNumber == 10 {
            gameOver = true
        } else {
            questionNumber += 1
            computerChoice = Int.random(in: 0...2)
            shouldWin.toggle()
        }
    }

    func restartGame() {
        score = 0
        questionNumber = 1
        computerChoice = Int.random(in: 0...2)
        shouldWin = Bool.random()
    }
}

#Preview {
    ContentView()
}
