import SwiftUICore
import SwiftUI
struct ContentView:
    View {
    
    init() {
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = .white
            
            // 將原生的分隔線設為透明，加上自己的漸層線
            appearance.shadowColor = .clear
            
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
    
    var body: some
    View {
        
        ZStack(alignment: .bottom) {
        
        TabView {
            HomeView()
                .tabItem {
                    Image("icon_home")
                        .renderingMode(.template)
                        .frame(width: 24, height: 24)
                    Text("Home")
                }
            Text("Wishlist")
                .tabItem {
                    Image("icon_nav_bookmark")
                        .renderingMode(.template)
                    Text("Wishlist") }
            Text("My Books")
                .tabItem {
                    Image("icon_mybook")
                        .renderingMode(.template)
                    Text("My books") } }
        .tint(Color(hex: "#6200EE"))
            
            VStack(spacing: 0) {
                            Rectangle()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            .clear,
                                            .gray.opacity(0.3),
                                            .clear
                                        ]),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .frame(height: 1.5)
                            
                            Color.clear.frame(height: 49)
                        }
                        .allowsHitTesting(false)
                    }
            
        .onAppear {
                    UITabBar.appearance().unselectedItemTintColor = UIColor.gray
                }
    }
}
