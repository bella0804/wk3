import SwiftUI

struct BookCard: View {
    var title: String
    var image: String

    var body: some View {
        VStack {
            Image(image)
                .resizable()
                .frame(width: 120, height: 180)
                .cornerRadius(12)

            Text(title)
                .font(.caption)
                .fontWeight(.medium)
        }
        .padding(.leading)
    }
}
