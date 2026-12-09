import SwiftUI

struct DropView: View {
    @State private var isTargeted = false

    var body: some View {
        Text("Drop Your Files Here")
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .strokeBorder(
                        isTargeted ? Color.blue : .clear,
                        style: StrokeStyle(lineWidth: 2, dash: [6])
                    )
            )
            .onDrop(of: [.fileURL], isTargeted: $isTargeted) { providers in
                print(providers)
                return true
            }
    }
}
