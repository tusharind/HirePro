import SwiftUI

// MARK: - Stage Progress
struct StageProgressView: View {
    let stages = ["GD", "L1", "L2", "FitCheck", "Final"]
    let currentStage: String
    
    var body: some View {
        HStack(spacing: 10) {
            ForEach(stages, id: \.self) { stage in
                VStack {
                    Circle()
                        .fill(stageReached(stage) ? Color.blue : Color.gray.opacity(0.3))
                        .frame(width: 20, height: 20)
                    Text(stage)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
        }
    }
    
    private func stageReached(_ stage: String) -> Bool {
        guard let currentIndex = stages.firstIndex(of: currentStage),
              let stageIndex = stages.firstIndex(of: stage) else { return false }
        return stageIndex <= currentIndex
    }
}
