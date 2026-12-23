//
//  RouletteView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 23..
//

import SwiftUI

@MainActor
struct RouletteView: View {
    @State private var angle: Double = 0
    @State private var isSpinning = false
    @State private var result: String?

    private let money = "20€"
    private let person = "Sofiia Ellanska"
    private let wheelSize: CGFloat = 320

    var body: some View {
        VStack(spacing: 40) {
            Text(result.map { "Выпало: \($0)" } ?? (isSpinning ? "Крутим…" : "Что выпадет?"))
                .font(.system(.title, design: .rounded, weight: .bold))
                .multilineTextAlignment(.center)
                .frame(height: 80)

            wheel

            Button(action: spin) {
                Text("Крутить")
                    .font(.title2.bold())
                    .frame(maxWidth: 220)
                    .padding(.vertical, 8)
            }
            .buttonStyle(.borderedProminent)
            .disabled(isSpinning)
        }
        .padding()
    }

    private var wheel: some View {
        ZStack {
            // Левая половина: Соня
            HalfCircle(isRight: false).fill(Color.pink)
            // Правая половина: 20 евро
            HalfCircle(isRight: true).fill(Color.green)

            HStack(spacing: 0) {
                Text(person)
                    .frame(width: wheelSize / 2)
                Text(money)
                    .font(.system(size: 34, weight: .heavy, design: .rounded))
                    .frame(width: wheelSize / 2)
            }
            .font(.system(size: 22, weight: .bold, design: .rounded))
            .multilineTextAlignment(.center)
            .foregroundStyle(.white)
            .offset(y: 50)

            Arrow()
                .fill(Color.primary)
                .rotationEffect(.degrees(angle))

            Circle()
                .fill(Color.primary)
                .frame(width: 24, height: 24)
        }
        .frame(width: wheelSize, height: wheelSize)
    }

    private func spin() {
        isSpinning = true
        result = nil

        // Честный выбор 50/50
        let moneyWins = Bool.random()

        // 0° — стрелка вверх, 0...180° — правая половина, 180...360° — левая.
        // Отступ 10° от границ, чтобы стрелка не останавливалась на стыке.
        let target = Double.random(in: 10...170) + (moneyWins ? 0 : 180)

        // Минимум 5 полных оборотов от текущего положения
        let fullTurns = (angle / 360).rounded(.up) + 5

        withAnimation(.timingCurve(0.15, 0.7, 0.1, 1, duration: 4)) {
            angle = fullTurns * 360 + target
        } completion: {
            result = moneyWins ? money : person
            isSpinning = false
        }
    }
}

// Половина круга
nonisolated struct HalfCircle: Shape {
    let isRight: Bool

    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        var path = Path()
        path.move(to: center)
        path.addArc(
            center: center,
            radius: rect.width / 2,
            startAngle: .degrees(isRight ? -90 : 90),
            endAngle: .degrees(isRight ? 90 : 270),
            clockwise: false
        )
        path.closeSubpath()
        return path
    }
}

// Стрелка из центра, изначально смотрит вверх
nonisolated struct Arrow: Shape {
    func path(in rect: CGRect) -> Path {
        let cx = rect.midX
        let cy = rect.midY
        let tip = cy - rect.height * 0.42

        var path = Path()
        path.move(to: CGPoint(x: cx, y: tip))
        path.addLine(to: CGPoint(x: cx + 16, y: tip + 30))
        path.addLine(to: CGPoint(x: cx + 5, y: tip + 30))
        path.addLine(to: CGPoint(x: cx + 5, y: cy))
        path.addLine(to: CGPoint(x: cx - 5, y: cy))
        path.addLine(to: CGPoint(x: cx - 5, y: tip + 30))
        path.addLine(to: CGPoint(x: cx - 16, y: tip + 30))
        path.closeSubpath()
        return path
    }
}

#Preview {
    RouletteView()
}
