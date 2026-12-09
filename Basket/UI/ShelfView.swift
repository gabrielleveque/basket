import SwiftUI

struct ShelfView: View {
    var dismiss: () -> Void

    var body: some View {
        VStack {
            DropView()
            // HStack {
            //     Button(action: dismiss) {
            //         Image(systemName: "xmark")
            //         .foregroundColor(.white)
            //         .font(.system(size: 14, weight: .medium))
            //         .frame(width: 20, height: 20, alignment: .center)
            //     }
            //     .buttonStyle(.bordered)
            //     .buttonBorderShape(.circle)
            //     .help("Close")
            //     .accessibilityLabel("Close")
            //     Spacer()
            // }
            // Spacer()
        }
        .frame(width: 200, height: 200)
        .glassEffect(in: .rect(cornerRadius: 10.0))
        .gesture(WindowDragGesture())
    }
}
