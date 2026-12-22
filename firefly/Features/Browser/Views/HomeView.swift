import SwiftUI

struct HomeView: View {
    @Environment(\.theme) var theme
    @EnvironmentObject private var sidebarManager: SidebarManager

    var body: some View {
        ZStack(alignment: .top) {
            Color.clear
                .ignoresSafeArea(.all)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .contentShape(Rectangle())
                .background(theme.background.opacity(0.85))
                .background(
                    BlurEffectView(material: .underWindowBackground, blendingMode: .behindWindow)
                )

            HStack {
                URLBarButton(
                    systemName: "sidebar.left",
                    isEnabled: true,
                    foregroundColor: theme.foreground.opacity(0.3),
                    action: { sidebarManager.toggleSidebar() }
                )
                .fireflyShortcut(KeyboardShortcuts.App.toggleSidebar)
            }
            .zIndex(3)
            .frame(maxWidth: .infinity, alignment: sidebarManager.sidebarPosition == .primary ? .leading : .trailing)
            .padding(.vertical, 10)
            .padding(.horizontal, 4)
            .ignoresSafeArea(.all)
            .opacity(sidebarManager.isSidebarHidden ? 1 : 0)

            VStack(alignment: .center, spacing: 16) {
                Image("firefly-logo-plain")
                    .resizable()
                    .renderingMode(.original)
                    .scaledToFit()
                    .frame(width: 80, height: 80)

                Text("Less noise, more browsing.")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(theme.foreground.opacity(0.2))
            }
            .offset(x: -10, y: 120)
            .zIndex(2)

            LauncherView(clearOverlay: true)
        }
    }
}
