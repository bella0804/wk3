import SwiftUI

// MARK: - BookCardView
struct BookCardView:
    View {
    let title: String
    let author: String
    let image: String
    let rating: Int
    
    var showRating: Bool = false

    @State private var isFavorite = false
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(width: 140, height: 200)
                .cornerRadius(8)
                .padding(.bottom, 4) //  額外增加圖片下方的間距，讓它跟文字分開一點
            
            if showRating {
                            HStack(spacing: 2) {
                                ForEach(0..<5) { index in
                                    Image(index < rating ? "star1" : "star2")
                                        .resizable()
                                        .frame(width: 12, height: 12)
                                }
                            }
                            .padding(.top, 4) // 跟圖片留一點點間距
                        }

            Text(title)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(Color(hex: "#131313"))
                .frame(width: 140, height: 18, alignment: .leading)
                .lineLimit(1)
                .tracking(0.5)

            Text(author)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(Color.black.opacity(0.5))
                .frame(width: 140, height: 14, alignment: .leading)
                .lineLimit(1)

        }
                }
            }
        


// MARK: - HomeView
struct HomeView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                // Header
                HStack {
                    Image(systemName: "line.3.horizontal")
                        .font(.title2)

                    Spacer()

                    Image(systemName: "magnifyingglass")
                        .font(.title2)
                }
                .padding()

                // Popular Books
                Text("Popular Books")
                    .font(.title2)
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .padding(.top)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        BookCardView(title: "Fashionopolis", author: "Dana Thomas", image: "book1", rating: 4)
                        BookCardView(title: "Chanel", author: "Patrick Mauriès", image: "book2", rating: 5)
                        BookCardView(title: "Calligraphy", author: "June & Lucy", image: "book3", rating: 3)
                    }
                    .padding(.horizontal)
                }

                // Newest Books
                Text("Newest")
                    .font(.title2)
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .padding(.top)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {

                        
                        NavigationLink(destination: BookDetailView(
                            title: "Yves Saint Laurent",
                            author: "Suzy Menkes",
                            image: "book4",
                            rating: 4
                        )) {
                            BookCardView(
                                title: "Yves Saint Laurent",
                                author: "Suzy Menkes",
                                image: "book4",
                                rating: 4,
                                showRating: true
                            )
                        }

                        BookCardView(title: "The Book of Signs", author: "Rudolf Koch", image: "book5", rating: 3, showRating: true)
                        BookCardView(title: "Syiyched Up", author: "Tansy E. Hoskins", image: "book6", rating: 3, showRating: true)
                    }
                    .padding(.horizontal)
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - BookDetailView
struct BookDetailView: View {
    let title: String
    let author: String
    let image: String
    let rating: Int

    @Environment(\.presentationMode) var presentationMode
    @State private var isFavorite = false // ✅ 收藏狀態

    var body: some View {
        VStack {
            
            // 🔝 上方導覽列
            HStack {
                // 返回鍵
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Image("icon1")
                        .resizable()
                        .frame(width: 24, height: 24)
                }

                Spacer()

                //  收藏鍵
                Button(action: {
                    withAnimation {
                        isFavorite.toggle() // ✅ 點擊切換
                    }
                }) {
                    Image(isFavorite ? "icon3" : "icon2") // ✅ 圖片切換
                        .resizable()
                        .frame(width: 24, height: 24)
                }
            }
            .padding(.horizontal, 8)
            .padding(.top, 8)

            ScrollView {
                VStack(spacing: 16) {

                    Image(image)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 310)
                        .cornerRadius(5)
                        .padding(.top)

                    Text(title)
                        .font(.title)
                        .bold()

                    Text(author)
                        .font(.subheadline)
                        .foregroundColor(.gray)

                    HStack(spacing: 4) {
                        ForEach(0..<5) { index in
                            Image(index < rating ? "star1" : "star2")
                                .resizable()
                                .frame(width: 18, height: 18)
                        }

                        Text("\(Double(rating), specifier: "%.1f") / 5.0")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }

                    Text("A spectacular visual journey through 40 years of haute couture from one of the best-known and most trend-setting brands in fashion.")
                        .lineSpacing(10)
                        .tracking(0.168)
                        .font(.custom("Roboto-Regular", size: 17))
                        .frame(width: 375)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    Spacer()
                        .frame(height: 20)

                    Button(action: {
                        print("購買 \(title)")
                    }) {
                        Text("BUY NOW FOR $46.99")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 230, height: 40)
                            .background(Color(hex: "#6200EE"))
                            .cornerRadius(4)
                    }
                    .frame(maxWidth: .infinity)

                    Spacer(minLength: 20)
                }
            }
        }
        .background(Color(hex: "#FFFFFF"))
        .navigationBarHidden(true)
    }
}

// MARK: - Color Hex Helper
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8)*17, (int >> 4 & 0xF)*17, (int & 0xF)*17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(.sRGB, red: Double(r)/255, green: Double(g)/255, blue: Double(b)/255, opacity: Double(a)/255)
    }
}
