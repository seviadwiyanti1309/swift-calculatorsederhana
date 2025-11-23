import SwiftUI

struct ContentView: View {
    @State private var display = "0"          // Tampilan angka
    @State private var currentNumber = ""     // Angka yang sedang diketik
    @State private var previousNumber = ""    // Angka sebelumnya
    @State private var operation: String?     // Operasi: + - × ÷

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 20) {

                // Tampilan angka
                HStack {
                    Spacer()
                    Text(display)
                        .font(.system(size: 60, weight: .light))
                        .foregroundColor(.white)
                        .lineLimit(1)
                        .padding()
                }
                .padding(.top, 70)

                // Grid tombol
                VStack(spacing: 15) {
                    
                    // Baris 1
                    HStack(spacing: 15) {
                        calcButton("7")
                        calcButton("8")
                        calcButton("9")
                        calcButton("÷", color: .orange)
                    }

                    // Baris 2
                    HStack(spacing: 15) {
                        calcButton("4")
                        calcButton("5")
                        calcButton("6")
                        calcButton("×", color: .orange)
                    }

                    // Baris 3
                    HStack(spacing: 15) {
                        calcButton("1")
                        calcButton("2")
                        calcButton("3")
                        calcButton("-", color: .orange)
                    }

                    // Baris 4
                    HStack(spacing: 15) {
                        calcButton("0")
                        calcButton("C", color: .gray)
                        calcButton("=", color: .green)
                        calcButton("+", color: .orange)
                    }
                }
                .padding()
            }
        }
    }

    // MARK: - BUTTON BUILDER
    func calcButton(_ label: String, color: Color = Color(.darkGray)) -> some View {
        Button(action: {
            buttonPressed(label)
        }) {
            Text(label)
                .font(.system(size: 32, weight: .medium))
                .frame(width: 80, height: 80)
                .background(color)
                .foregroundColor(.white)
                .cornerRadius(20)
        }
    }

    // MARK: - LOGIC
    func buttonPressed(_ label: String) {
        switch label {
        case "0"..."9":
            // Mengetik angka
            currentNumber += label
            display = currentNumber

        case "+", "-", "×", "÷":
            // Simpan angka sebelumnya dan operasi
            previousNumber = currentNumber
            currentNumber = ""
            operation = label

        case "=":
            calculateResult()

        case "C":
            // Reset kalkulator
            display = "0"
            currentNumber = ""
            previousNumber = ""
            operation = nil

        default:
            break
        }
    }

    // MARK: - PERHITUNGAN
    func calculateResult() {
        guard let op = operation,
              let prev = Double(previousNumber),
              let curr = Double(currentNumber) else { return }

        var result: Double = 0

        switch op {
        case "+": result = prev + curr
        case "-": result = prev - curr
        case "×": result = prev * curr
        case "÷": result = curr == 0 ? 0 : prev / curr
        default: break
        }

        display = result == floor(result) ? "\(Int(result))" : "\(result)"
        currentNumber = display
    }
}

#Preview {
    ContentView()
}
