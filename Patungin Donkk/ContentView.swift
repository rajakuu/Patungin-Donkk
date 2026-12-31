import SwiftUI
import UIKit
import PhotosUI

// MARK: - Event Category & Theme

enum EventCategory: String, CaseIterable, Identifiable, Codable {
    case makan = "Makan-Makan"
    case nongkrong = "Ngopi"
    case kuliah = "Kuliah"
    case liburan = "Liburan"
    case belanja = "Belanja"

    var id: String { rawValue }

    var tagline: String {
        switch self {
        case .makan:
            return "Berbagi meja, berbagi cerita, tanpa pusing menghitung di akhir."
        case .nongkrong:
            return "Luangkan waktumu untuk berbicara dengan orang terdekat."
        case .kuliah:
            return "Fokus berkarya dan berkolaborasi, urusan patungan biar rapi."
        case .liburan:
            return "Simpan kenangan perjalanannya, bukan catatan utangnya."
        case .belanja:
            return "Belanja bersama lebih ringan saat semua tercatat transparan."
        }
    }

    var shortLabel: String {
        switch self {
        case .makan: return "KULINER & MEJA MAKAN"
        case .nongkrong: return "KAFE & OBROLAN SANTAI"
        case .kuliah: return "TUGAS & KAMPUS"
        case .liburan: return "PERJALANAN & LIBURAN"
        case .belanja: return "KEBUTUHAN BERSAMA"
        }
    }

    var icon: String {
        switch self {
        case .makan: return "fork.knife"
        case .nongkrong: return "cup.and.saucer.fill"
        case .kuliah: return "graduationcap.fill"
        case .liburan: return "airplane"
        case .belanja: return "bag.fill"
        }
    }

    var badgeIcons: [String] {
        switch self {
        case .makan: return ["fork.knife", "takeoutbag.and.cup.and.straw.fill", "flame.fill"]
        case .nongkrong: return ["cup.and.saucer.fill", "music.note", "sparkles"]
        case .kuliah: return ["graduationcap.fill", "book.fill", "pencil"]
        case .liburan: return ["airplane", "sun.max.fill", "camera.fill"]
        case .belanja: return ["bag.fill", "cart.fill", "tag.fill"]
        }
    }

    var borderColors: [Color] {
        switch self {
        case .makan:
            return [Color(red: 0.78, green: 0.34, blue: 0.22), Color(red: 0.90, green: 0.60, blue: 0.34), Color(red: 0.60, green: 0.22, blue: 0.16)]
        case .nongkrong:
            return [Color(red: 0.44, green: 0.30, blue: 0.22), Color(red: 0.76, green: 0.61, blue: 0.46), Color(red: 0.28, green: 0.18, blue: 0.13)]
        case .kuliah:
            return [Color(red: 0.18, green: 0.34, blue: 0.58), Color(red: 0.36, green: 0.54, blue: 0.78), Color(red: 0.12, green: 0.20, blue: 0.38)]
        case .liburan:
            return [Color(red: 0.10, green: 0.52, blue: 0.50), Color(red: 0.28, green: 0.70, blue: 0.66), Color(red: 0.08, green: 0.34, blue: 0.44)]
        case .belanja:
            return [Color(red: 0.40, green: 0.30, blue: 0.56), Color(red: 0.62, green: 0.48, blue: 0.76), Color(red: 0.24, green: 0.18, blue: 0.38)]
        }
    }

    var ambientBackground: [Color] {
        switch self {
        case .makan:
            return [Color(red: 0.98, green: 0.94, blue: 0.91), Color(red: 0.96, green: 0.89, blue: 0.84)]
        case .nongkrong:
            return [Color(red: 0.96, green: 0.94, blue: 0.91), Color(red: 0.91, green: 0.87, blue: 0.82)]
        case .kuliah:
            return [Color(red: 0.92, green: 0.95, blue: 0.98), Color(red: 0.86, green: 0.91, blue: 0.96)]
        case .liburan:
            return [Color(red: 0.91, green: 0.96, blue: 0.96), Color(red: 0.84, green: 0.93, blue: 0.92)]
        case .belanja:
            return [Color(red: 0.95, green: 0.93, blue: 0.97), Color(red: 0.90, green: 0.87, blue: 0.94)]
        }
    }

    var deepSurfaceGradient: [Color] {
        switch self {
        case .makan:
            return [Color(red: 0.36, green: 0.14, blue: 0.10), Color(red: 0.62, green: 0.26, blue: 0.16)]
        case .nongkrong:
            return [Color(red: 0.20, green: 0.13, blue: 0.10), Color(red: 0.38, green: 0.26, blue: 0.19)]
        case .kuliah:
            return [Color(red: 0.08, green: 0.15, blue: 0.28), Color(red: 0.16, green: 0.30, blue: 0.50)]
        case .liburan:
            return [Color(red: 0.06, green: 0.24, blue: 0.26), Color(red: 0.12, green: 0.44, blue: 0.44)]
        case .belanja:
            return [Color(red: 0.18, green: 0.13, blue: 0.28), Color(red: 0.34, green: 0.25, blue: 0.48)]
        }
    }

    var accentColor: Color {
        borderColors.first ?? AppTheme.accent
    }

    static func detect(from title: String) -> EventCategory {
        let lower = title.lowercased()
        if lower.contains("makan") || lower.contains("bukber") || lower.contains("dinner") || lower.contains("lunch") || lower.contains("bakso") || lower.contains("mie") || lower.contains("ayam") || lower.contains("pizza") {
            return .makan
        } else if lower.contains("ngopi") || lower.contains("kopi") || lower.contains("cafe") || lower.contains("nongkrong") || lower.contains("kafe") {
            return .nongkrong
        } else if lower.contains("kuliah") || lower.contains("tugas") || lower.contains("tubes") || lower.contains("kelas") || lower.contains("lab") || lower.contains("praktikum") {
            return .kuliah
        } else if lower.contains("liburan") || lower.contains("trip") || lower.contains("jalan") || lower.contains("pantai") || lower.contains("healing") {
            return .liburan
        } else {
            return .belanja
        }
    }
}

// MARK: - Models

struct Person: Identifiable, Hashable, Codable {
    var id = UUID()
    var name: String
    var isPaid: Bool = false
    var transferProofData: Data? = nil
    var transferNote: String = ""
    var transferDate: Date? = nil

    var hasProof: Bool {
        transferProofData != nil
    }
}

struct BillItem: Identifiable, Equatable, Codable {
    var id = UUID()
    var name: String
    var price: Double
    var quantity: Int = 1
    var assignedPersonIDs: Set<UUID> = []

    var totalPrice: Double {
        price * Double(max(1, quantity))
    }
}

struct PersonItemShare: Identifiable {
    let id = UUID()
    let itemName: String
    let originalPrice: Double
    let quantity: Int
    let splitCount: Int
    let shareAmount: Double
}

struct PatunginEvent: Identifiable, Equatable, Codable {
    var id = UUID()
    var title: String
    var category: EventCategory = .makan
    var dateCreated: Date = Date()
    var adminName: String
    var adminPhone: String = ""
    var adminPin: String
    var paymentNote: String = ""
    var qrisImageData: Data? = nil
    var people: [Person] = []
    var items: [BillItem] = []
    var taxPercent: Double = 10
    var servicePercent: Double = 5
    var discountAmount: Double = 0
    var shippingFee: Double = 0

    var subtotal: Double {
        items.reduce(0) { $0 + $1.totalPrice }
    }

    var totalTaxAndService: Double {
        subtotal * ((taxPercent + servicePercent) / 100.0)
    }

    var grandTotal: Double {
        max(0, subtotal + totalTaxAndService + shippingFee - discountAmount)
    }

    var isAllPaid: Bool {
        !people.isEmpty && people.allSatisfy { $0.isPaid }
    }

    var pendingProofCount: Int {
        people.filter { $0.hasProof && !$0.isPaid }.count
    }

    var formattedAdminWhatsApp: String {
        let digits = adminPhone.filter { $0.isNumber }
        if digits.hasPrefix("0") {
            return "62" + digits.dropFirst()
        } else if digits.hasPrefix("62") {
            return digits
        } else if digits.hasPrefix("8") {
            return "62" + digits
        }
        return digits
    }

    func itemShares(for person: Person) -> [PersonItemShare] {
        items.compactMap { item in
            guard item.assignedPersonIDs.contains(person.id) else { return nil }
            let count = max(1, item.assignedPersonIDs.count)
            return PersonItemShare(
                itemName: item.name,
                originalPrice: item.totalPrice,
                quantity: max(1, item.quantity),
                splitCount: count,
                shareAmount: item.totalPrice / Double(count)
            )
        }
    }

    func subtotalFor(person: Person) -> Double {
        itemShares(for: person).reduce(0) { $0 + $1.shareAmount }
    }

    func taxServiceFor(person: Person) -> Double {
        let personSub = subtotalFor(person: person)
        guard subtotal > 0 else { return 0 }
        return totalTaxAndService * (personSub / subtotal)
    }

    func adjustmentFor(person: Person) -> Double {
        let personSub = subtotalFor(person: person)
        guard subtotal > 0 else { return 0 }
        let ratio = personSub / subtotal
        return (shippingFee - discountAmount) * ratio
    }

    func grandTotalFor(person: Person) -> Double {
        max(0, subtotalFor(person: person) + taxServiceFor(person: person) + adjustmentFor(person: person))
    }

    var collectedAmount: Double {
        people.filter { $0.isPaid }.reduce(0) { $0 + grandTotalFor(person: $1) }
    }

    var remainingAmount: Double {
        max(0, grandTotal - collectedAmount)
    }

    var paidRatio: Double {
        guard grandTotal > 0 else { return 0 }
        return min(1.0, collectedAmount / grandTotal)
    }

    var paidPeopleCount: Int {
        people.filter { $0.isPaid }.count
    }
}

enum EventDetailTab: String, CaseIterable, Identifiable {
    case dashboard = "Dashboard"
    case items = "Pesanan"
    case split = "Per Orang"
    case proofs = "Bukti TF"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .dashboard: return "square.grid.2x2.fill"
        case .items: return "list.bullet.rectangle.fill"
        case .split: return "person.2.fill"
        case .proofs: return "photo.on.rectangle.angled"
        }
    }
}

// MARK: - Theme & Helpers

private enum AppTheme {
    static let primary = Color(red: 0.08, green: 0.14, blue: 0.22)
    static let primaryLight = Color(red: 0.16, green: 0.25, blue: 0.38)
    static let accent = Color(red: 0.12, green: 0.58, blue: 0.48)
    static let bgCanvas = Color(red: 0.96, green: 0.96, blue: 0.95)
    static let textDark = Color(red: 0.10, green: 0.12, blue: 0.15)
    static let textMuted = Color(red: 0.42, green: 0.45, blue: 0.50)
}

private let rupiahFormatter: NumberFormatter = {
    let formatter = NumberFormatter()
    formatter.numberStyle = .currency
    formatter.locale = Locale(identifier: "id_ID")
    formatter.maximumFractionDigits = 0
    return formatter
}()

private func formatRupiah(_ value: Double) -> String {
    rupiahFormatter.string(from: NSNumber(value: value)) ?? "Rp0"
}

private func formatDateShort(_ date: Date) -> String {
    let df = DateFormatter()
    df.locale = Locale(identifier: "id_ID")
    df.dateFormat = "d MMM yyyy"
    return df.string(from: date)
}

private func formatDateTime(_ date: Date) -> String {
    let df = DateFormatter()
    df.locale = Locale(identifier: "id_ID")
    df.dateFormat = "d MMM yyyy, HH:mm"
    return df.string(from: date)
}

private func triggerHaptic(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
    let generator = UIImpactFeedbackGenerator(style: style)
    generator.impactOccurred()
}

// MARK: - Share Sheet Helper

struct ActivityShareSheet: UIViewControllerRepresentable {
    let items: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

// MARK: - Reusable Ambient Background

struct AmbientCategoryBackground: View {
    let category: EventCategory
    @State private var drift = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: category.ambientBackground,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            Circle()
                .fill(category.borderColors[0].opacity(0.18))
                .frame(width: 340, height: 340)
                .blur(radius: 75)
                .offset(x: drift ? 110 : -90, y: drift ? -260 : -190)

            Circle()
                .fill(category.borderColors[1].opacity(0.20))
                .frame(width: 280, height: 280)
                .blur(radius: 65)
                .offset(x: drift ? -120 : 100, y: drift ? 280 : 210)
        }
        .animation(.easeInOut(duration: 0.65), value: category)
        .onAppear {
            withAnimation(.easeInOut(duration: 7.5).repeatForever(autoreverses: true)) {
                drift.toggle()
            }
        }
    }
}

// MARK: - Subtle Celebration Badge

struct AllPaidCelebrationBanner: View {
    let category: EventCategory
    @State private var shimmer = false

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(category.accentColor.opacity(0.18))
                    .frame(width: 40, height: 40)
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(category.accentColor)
                    .scaleEffect(shimmer ? 1.12 : 0.94)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text("Semua Sudah Lunas!")
                    .font(.system(size: 14, weight: .heavy, design: .rounded))
                    .foregroundStyle(AppTheme.textDark)
                Text("Terima kasih, seluruh tagihan event ini telah terkumpul.")
                    .font(.system(size: 11.5, weight: .medium, design: .rounded))
                    .foregroundStyle(AppTheme.textMuted)
            }
            Spacer()
        }
        .padding(14)
        .background(Color.white.opacity(0.92))
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(category.accentColor.opacity(0.35), lineWidth: 1.2)
        )
        .shadow(color: category.accentColor.opacity(0.14), radius: 10, y: 4)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.4).repeatForever(autoreverses: true)) {
                shimmer.toggle()
            }
        }
    }
}

// MARK: - Swipeable Category Showcase

struct CategoryShowcaseCarousel: View {
    @Binding var selectedCategory: EventCategory
    var onSelectAction: ((EventCategory) -> Void)? = nil

    @State private var iconFloat = false

    var body: some View {
        VStack(spacing: 12) {
            TabView(selection: $selectedCategory) {
                ForEach(EventCategory.allCases) { cat in
                    categorySlide(for: cat)
                        .tag(cat)
                        .padding(.horizontal, 16)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(height: 186)
            .onChange(of: selectedCategory) { _, _ in
                triggerHaptic(.light)
            }

            HStack(spacing: 7) {
                ForEach(EventCategory.allCases) { cat in
                    Capsule()
                        .fill(selectedCategory == cat ? cat.accentColor : Color.black.opacity(0.12))
                        .frame(width: selectedCategory == cat ? 24 : 7, height: 7)
                        .animation(.spring(response: 0.35, dampingFraction: 0.72), value: selectedCategory)
                        .onTapGesture {
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                selectedCategory = cat
                            }
                        }
                }
            }
        }
    }

    private func categorySlide(for cat: EventCategory) -> some View {
        let isSelected = selectedCategory == cat

        return ZStack(alignment: .leading) {
            LinearGradient(
                colors: cat.deepSurfaceGradient,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Circle()
                .fill(cat.borderColors[1].opacity(0.28))
                .frame(width: 170, height: 170)
                .blur(radius: 28)
                .offset(x: isSelected ? 210 : 250, y: isSelected ? -26 : 10)

            HStack(spacing: 14) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(cat.shortLabel)
                        .font(.system(size: 10, weight: .heavy, design: .rounded))
                        .tracking(1.6)
                        .foregroundStyle(Color.white.opacity(0.75))

                    Text(cat.rawValue)
                        .font(.system(size: 24, weight: .heavy, design: .rounded))
                        .foregroundStyle(.white)

                    Text(cat.tagline)
                        .font(.system(size: 12.5, weight: .medium, design: .rounded))
                        .foregroundStyle(Color.white.opacity(0.86))
                        .lineLimit(3)
                        .fixedSize(horizontal: false, vertical: true)

                    if let onSelectAction = onSelectAction {
                        Button {
                            triggerHaptic(.medium)
                            onSelectAction(cat)
                        } label: {
                            HStack(spacing: 5) {
                                Text("Buat Event Ini")
                                Image(systemName: "arrow.right")
                            }
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundStyle(cat.deepSurfaceGradient[0])
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.white.opacity(0.92))
                            .clipShape(Capsule())
                        }
                        .padding(.top, 2)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.10))
                        .frame(width: 82, height: 82)

                    Circle()
                        .stroke(Color.white.opacity(0.22), lineWidth: 1.2)
                        .frame(width: 96, height: 96)
                        .scaleEffect(isSelected && iconFloat ? 1.06 : 0.96)

                    Image(systemName: cat.icon)
                        .font(.system(size: 34, weight: .semibold))
                        .foregroundStyle(.white)
                        .offset(y: isSelected && iconFloat ? -4 : 4)
                        .rotationEffect(.degrees(isSelected ? 0 : -14))
                }
                .animation(.easeInOut(duration: 2.4).repeatForever(autoreverses: true), value: iconFloat)
            }
            .padding(20)
        }
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(Color.white.opacity(0.18), lineWidth: 1)
        )
        .shadow(color: cat.accentColor.opacity(0.26), radius: 14, y: 8)
        .scaleEffect(isSelected ? 1.0 : 0.95)
        .animation(.spring(response: 0.45, dampingFraction: 0.78), value: isSelected)
        .onAppear {
            iconFloat = true
        }
    }
}

// MARK: - Root Entry

struct ContentView: View {
    @State private var showIntro = true

    var body: some View {
        ZStack {
            if showIntro {
                PatunginIntroView {
                    withAnimation(.spring(response: 0.55, dampingFraction: 0.85)) {
                        showIntro = false
                    }
                }
                .transition(.opacity.combined(with: .scale(scale: 1.04)))
            } else {
                EventListView(onReplayIntro: {
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.85)) {
                        showIntro = true
                    }
                })
                .transition(.opacity)
            }
        }
        .preferredColorScheme(.light)
    }
}

// MARK: - Intro View

struct PatunginIntroView: View {
    var onFinished: () -> Void

    @State private var cardAppear = false
    @State private var linesAppear = false
    @State private var badgePop = false
    @State private var textAppear = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [AppTheme.primary, AppTheme.primaryLight],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            Circle()
                .fill(AppTheme.accent.opacity(0.24))
                .frame(width: 320, height: 320)
                .blur(radius: 65)
                .offset(x: 110, y: -220)

            VStack(spacing: 28) {
                Spacer()

                ZStack(alignment: .topTrailing) {
                    VStack(alignment: .leading, spacing: 14) {
                        HStack {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(AppTheme.accent.opacity(0.15))
                                .frame(width: 32, height: 32)
                                .overlay(
                                    Image(systemName: "doc.text.fill")
                                        .font(.caption.bold())
                                        .foregroundStyle(AppTheme.accent)
                                )
                            Text("PATUNGIN EVENT")
                                .font(.system(size: 12, weight: .heavy, design: .rounded))
                                .tracking(1.4)
                                .foregroundStyle(AppTheme.primary)
                            Spacer()
                        }

                        Divider()

                        ForEach(0..<3, id: \.self) { index in
                            HStack(spacing: 10) {
                                Circle()
                                    .fill(index == 0 ? AppTheme.accent : AppTheme.primary.opacity(0.18))
                                    .frame(width: 10, height: 10)
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(Color(white: 0.88))
                                    .frame(width: index == 1 ? 85 : 112, height: 10)
                                Spacer()
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(AppTheme.accent.opacity(0.35))
                                    .frame(width: 44, height: 10)
                            }
                            .opacity(linesAppear ? 1 : 0)
                            .offset(x: linesAppear ? 0 : -14)
                            .animation(.easeOut(duration: 0.45).delay(0.3 + Double(index) * 0.14), value: linesAppear)
                        }
                    }
                    .padding(20)
                    .frame(width: 256)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .shadow(color: .black.opacity(0.28), radius: 24, y: 14)
                    .scaleEffect(cardAppear ? 1.0 : 0.72)
                    .rotationEffect(.degrees(cardAppear ? -2 : -10))
                    .opacity(cardAppear ? 1 : 0)

                    ZStack {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 52, height: 52)
                            .shadow(color: .black.opacity(0.2), radius: 10, y: 4)
                        Image(systemName: "qrcode")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundStyle(AppTheme.accent)
                    }
                    .offset(x: 16, y: -16)
                    .scaleEffect(badgePop ? 1.0 : 0.2)
                    .opacity(badgePop ? 1 : 0)
                }

                VStack(spacing: 8) {
                    Text("Patungin")
                        .font(.system(size: 40, weight: .heavy, design: .rounded))
                        .foregroundStyle(.white)
                    Text("Atur admin, nomor WA, QRIS, struk gambar,\ndan bukti transfer dalam satu aplikasi.")
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white.opacity(0.82))
                }
                .opacity(textAppear ? 1 : 0)
                .offset(y: textAppear ? 0 : 14)

                Spacer()

                Button {
                    triggerHaptic(.medium)
                    onFinished()
                } label: {
                    HStack(spacing: 8) {
                        Text("Mulai Sekarang")
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                        Image(systemName: "arrow.right")
                            .font(.subheadline.bold())
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(AppTheme.accent)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .shadow(color: AppTheme.accent.opacity(0.35), radius: 14, y: 6)
                }
                .padding(.horizontal, 28)
                .padding(.bottom, 36)
                .opacity(textAppear ? 1 : 0)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.65, dampingFraction: 0.75)) {
                cardAppear = true
            }
            linesAppear = true
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6).delay(0.7)) {
                badgePop = true
            }
            withAnimation(.easeOut(duration: 0.55).delay(0.4)) {
                textAppear = true
            }
        }
    }
}

struct PatunganIllustrationView: View {
    @State private var zoomIn = false

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image("Membagi Tagihan di Kafe")
                .resizable()
                .scaledToFill()
                .frame(height: 165)
                .scaleEffect(zoomIn ? 1.06 : 1.0)
                .offset(x: zoomIn ? -5 : 5, y: zoomIn ? -3 : 3)
                .clipped()

            LinearGradient(
                colors: [
                    Color.black.opacity(0.0),
                    AppTheme.primary.opacity(0.78)
                ],
                startPoint: .center,
                endPoint: .bottom
            )

            VStack(alignment: .leading, spacing: 3) {
                Text("PATUNGAN BARENG")
                    .font(.system(size: 10, weight: .heavy, design: .rounded))
                    .tracking(1.6)
                    .foregroundStyle(Color(red: 0.36, green: 0.88, blue: 0.76))

                Text("Patungin aja, biar adil & rapi.")
                    .font(.system(size: 17, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
            }
            .padding(16)
        }
        .frame(height: 165)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .shadow(color: AppTheme.primary.opacity(0.14), radius: 12, y: 6)
        .onAppear {
            withAnimation(.easeInOut(duration: 7.0).repeatForever(autoreverses: true)) {
                zoomIn = true
            }
        }
    }
}

// MARK: - Animated Category Event Card

struct AnimatedEventCard: View {
    let event: PatunginEvent
    @State private var spinAngle: Double = 0
    @State private var pulse = false

    var body: some View {
        let cat = event.category

        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                HStack(spacing: 10) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(cat.accentColor.opacity(0.12))
                            .frame(width: 42, height: 42)
                        Image(systemName: cat.icon)
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(cat.accentColor)
                            .scaleEffect(pulse ? 1.08 : 0.96)
                    }

                    VStack(alignment: .leading, spacing: 3) {
                        Text(event.title)
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                            .foregroundStyle(AppTheme.textDark)
                        HStack(spacing: 6) {
                            Text(cat.rawValue)
                                .font(.system(size: 11, weight: .bold, design: .rounded))
                                .foregroundStyle(cat.accentColor)
                            Text("• Admin: \(event.adminName)")
                                .font(.system(size: 11, weight: .medium, design: .rounded))
                                .foregroundStyle(AppTheme.textMuted)
                        }
                    }
                }

                Spacer()

                if event.isAllPaid {
                    HStack(spacing: 3) {
                        Image(systemName: "checkmark.seal.fill")
                        Text("Lunas")
                    }
                    .font(.system(size: 10, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(cat.accentColor)
                    .clipShape(Capsule())
                } else if event.pendingProofCount > 0 {
                    HStack(spacing: 3) {
                        Image(systemName: "photo.badge.exclamationmark")
                        Text("\(event.pendingProofCount) Bukti")
                    }
                    .font(.system(size: 10, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.orange)
                    .clipShape(Capsule())
                } else if event.qrisImageData != nil {
                    HStack(spacing: 3) {
                        Image(systemName: "qrcode")
                        Text("QRIS")
                    }
                    .font(.system(size: 10, weight: .bold, design: .rounded))
                    .foregroundStyle(cat.accentColor)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(cat.accentColor.opacity(0.12))
                    .clipShape(Capsule())
                } else {
                    HStack(spacing: 4) {
                        ForEach(cat.badgeIcons, id: \.self) { iconName in
                            Image(systemName: iconName)
                                .font(.system(size: 10))
                                .foregroundStyle(cat.accentColor.opacity(0.75))
                        }
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 5)
                    .background(cat.accentColor.opacity(0.08))
                    .clipShape(Capsule())
                }
            }

            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Total Tagihan")
                        .font(.system(size: 10, weight: .semibold, design: .rounded))
                        .foregroundStyle(AppTheme.textMuted)
                    Text(formatRupiah(event.grandTotal))
                        .font(.system(size: 20, weight: .heavy, design: .rounded))
                        .foregroundStyle(AppTheme.primary)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 2) {
                    Text("\(event.people.count) orang • \(event.items.count) menu")
                        .font(.system(size: 11, weight: .medium, design: .rounded))
                        .foregroundStyle(AppTheme.textMuted)
                    Text("\(event.paidPeopleCount)/\(event.people.count) lunas")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(cat.accentColor)
                }
            }

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.black.opacity(0.05))
                    Capsule()
                        .fill(LinearGradient(colors: cat.borderColors, startPoint: .leading, endPoint: .trailing))
                        .frame(width: max(0, geo.size.width * event.paidRatio))
                }
            }
            .frame(height: 6)
        }
        .padding(16)
        .background(Color.white.opacity(0.88))
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(
                    AngularGradient(
                        gradient: Gradient(colors: cat.borderColors + [cat.borderColors.first ?? .clear]),
                        center: .center,
                        angle: .degrees(spinAngle)
                    ),
                    lineWidth: 1.6
                )
                .opacity(0.7)
        )
        .shadow(color: cat.accentColor.opacity(0.10), radius: 10, y: 5)
        .onAppear {
            withAnimation(.linear(duration: 6.5).repeatForever(autoreverses: false)) {
                spinAngle = 360
            }
            withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) {
                pulse = true
            }
        }
    }
}

// MARK: - Event List (Beranda Utama)

struct EventListView: View {
    var onReplayIntro: () -> Void

    @State private var events: [PatunginEvent] = []
    @State private var hasLoaded = false

    @State private var showcaseCategory: EventCategory = .nongkrong
    @State private var presetCategoryForNewEvent: EventCategory = .nongkrong
    @State private var searchText = ""
    @State private var filterCategory: EventCategory? = nil

    @State private var showCreateEventSheet = false
    @State private var showImportSheet = false
    @State private var importCodeText = ""
    @State private var toastMessage: String?

    private let storageKey = "patungin_events_v4"

    private var totalRemainingGlobal: Double {
        events.reduce(0) { $0 + $1.remainingAmount }
    }

    private var totalPendingProofsGlobal: Int {
        events.reduce(0) { $0 + $1.pendingProofCount }
    }

    private var filteredEventIDs: Set<UUID> {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let matches = events.filter { event in
            let matchesCat = filterCategory == nil || event.category == filterCategory
            let matchesQuery = query.isEmpty ||
                event.title.lowercased().contains(query) ||
                event.adminName.lowercased().contains(query) ||
                event.adminPhone.lowercased().contains(query)
            return matchesCat && matchesQuery
        }
        return Set(matches.map { $0.id })
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                AmbientCategoryBackground(category: showcaseCategory)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        HStack {
                            VStack(alignment: .leading, spacing: 3) {
                                Text("Daftar Event")
                                    .font(.system(size: 26, weight: .heavy, design: .rounded))
                                    .foregroundStyle(AppTheme.textDark)
                                Text("\(events.count) event tersimpan • geser tema di bawah")
                                    .font(.system(size: 12, weight: .medium, design: .rounded))
                                    .foregroundStyle(AppTheme.textMuted)
                            }
                            Spacer()
                            Button {
                                triggerHaptic(.light)
                                showImportSheet = true
                            } label: {
                                HStack(spacing: 4) {
                                    Image(systemName: "square.and.arrow.down")
                                    Text("Impor")
                                }
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundStyle(showcaseCategory.accentColor)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(Color.white.opacity(0.85))
                                .clipShape(Capsule())
                                .shadow(color: .black.opacity(0.05), radius: 6, y: 2)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 8)

                        CategoryShowcaseCarousel(
                            selectedCategory: $showcaseCategory,
                            onSelectAction: { chosen in
                                presetCategoryForNewEvent = chosen
                                showCreateEventSheet = true
                            }
                        )

                        if !events.isEmpty {
                            globalStatsBar
                        }

                        PatunganIllustrationView()
                            .padding(.horizontal)

                        if !events.isEmpty {
                            searchAndFilterBar
                        }

                        if events.isEmpty {
                            VStack(spacing: 10) {
                                Text("Belum Ada Event")
                                    .font(.system(size: 18, weight: .bold, design: .rounded))
                                    .foregroundStyle(AppTheme.textDark)
                                Text("Pilih suasana di atas atau buat event pertama\nuntuk menentukan admin, nomor WA, & QRIS.")
                                    .font(.system(size: 13, weight: .medium, design: .rounded))
                                    .multilineTextAlignment(.center)
                                    .foregroundStyle(AppTheme.textMuted)
                            }
                            .padding(.vertical, 24)
                            .padding(.horizontal, 24)
                            .frame(maxWidth: .infinity)
                            .background(Color.white.opacity(0.65))
                            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                            .padding(.horizontal)
                        } else if filteredEventIDs.isEmpty {
                            VStack(spacing: 8) {
                                Image(systemName: "magnifyingglass")
                                    .font(.title2)
                                    .foregroundStyle(AppTheme.textMuted)
                                Text("Tidak ada event yang cocok")
                                    .font(.system(size: 14, weight: .bold, design: .rounded))
                                    .foregroundStyle(AppTheme.textDark)
                            }
                            .padding(.vertical, 28)
                        } else {
                            VStack(spacing: 14) {
                                ForEach($events) { $event in
                                    if filteredEventIDs.contains(event.id) {
                                        NavigationLink {
                                            EventDetailView(
                                                event: $event,
                                                onDelete: { deleteEvent(event) }
                                            )
                                        } label: {
                                            AnimatedEventCard(event: event)
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    .padding(.bottom, 100)
                }

                Button {
                    triggerHaptic(.medium)
                    presetCategoryForNewEvent = showcaseCategory
                    showCreateEventSheet = true
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "plus")
                            .font(.subheadline.bold())
                        Text("Buat Event Baru")
                            .font(.system(size: 14, weight: .bold, design: .rounded))
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal, 22)
                    .padding(.vertical, 14)
                    .background(showcaseCategory.deepSurfaceGradient[1])
                    .clipShape(Capsule())
                    .shadow(color: showcaseCategory.accentColor.opacity(0.32), radius: 14, y: 6)
                }
                .animation(.easeInOut(duration: 0.4), value: showcaseCategory)
                .padding(.bottom, 18)

                if let toast = toastMessage {
                    Text(toast)
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(AppTheme.primary)
                        .clipShape(Capsule())
                        .padding(.bottom, 76)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: onReplayIntro) {
                        Image(systemName: "doc.text.fill")
                            .foregroundStyle(showcaseCategory.accentColor)
                    }
                }
                ToolbarItem(placement: .principal) {
                    Text("Patungin")
                        .font(.system(size: 18, weight: .heavy, design: .rounded))
                        .foregroundStyle(AppTheme.textDark)
                }
            }
            .sheet(isPresented: $showCreateEventSheet) {
                CreateEventSheet(initialCategory: presetCategoryForNewEvent) { newEvent in
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                        events.insert(newEvent, at: 0)
                        showcaseCategory = newEvent.category
                    }
                    showToast("Event '\(newEvent.title)' berhasil dibuat!")
                }
            }
            .sheet(isPresented: $showImportSheet) {
                importEventSheet
            }
            .onAppear {
                if !hasLoaded {
                    loadEvents()
                    hasLoaded = true
                }
            }
            .onChange(of: events) { _, _ in
                if hasLoaded { saveEvents() }
            }
        }
    }

    private var globalStatsBar: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Belum Terkumpul")
                    .font(.system(size: 10.5, weight: .semibold, design: .rounded))
                    .foregroundStyle(AppTheme.textMuted)
                Text(formatRupiah(totalRemainingGlobal))
                    .font(.system(size: 17, weight: .heavy, design: .rounded))
                    .foregroundStyle(AppTheme.textDark)
                    .contentTransition(.numericText())
            }
            Spacer()
            if totalPendingProofsGlobal > 0 {
                VStack(alignment: .center, spacing: 2) {
                    Text("Perlu Dicek")
                        .font(.system(size: 10.5, weight: .semibold, design: .rounded))
                        .foregroundStyle(.orange)
                    Text("\(totalPendingProofsGlobal) Bukti TF")
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundStyle(.orange)
                }
                Spacer()
            }
            VStack(alignment: .trailing, spacing: 2) {
                Text("Event Lunas")
                    .font(.system(size: 10.5, weight: .semibold, design: .rounded))
                    .foregroundStyle(AppTheme.textMuted)
                Text("\(events.filter { $0.isAllPaid }.count) / \(events.count)")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundStyle(showcaseCategory.accentColor)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.white.opacity(0.80))
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .padding(.horizontal)
    }

    private var searchAndFilterBar: some View {
        VStack(spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.textMuted)
                TextField("Cari event, admin, atau nomor WA...", text: $searchText)
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                if !searchText.isEmpty {
                    Button {
                        searchText = ""
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(AppTheme.textMuted)
                    }
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(Color.white.opacity(0.84))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    filterChip(title: "Semua", isSelected: filterCategory == nil, color: AppTheme.primary) {
                        filterCategory = nil
                    }
                    ForEach(EventCategory.allCases) { cat in
                        filterChip(title: cat.rawValue, isSelected: filterCategory == cat, color: cat.accentColor) {
                            filterCategory = (filterCategory == cat) ? nil : cat
                            showcaseCategory = cat
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
    }

    private func filterChip(title: String, isSelected: Bool, color: Color, action: @escaping () -> Void) -> some View {
        Button {
            triggerHaptic(.light)
            withAnimation(.spring(response: 0.3, dampingFraction: 0.78)) {
                action()
            }
        } label: {
            Text(title)
                .font(.system(size: 11.5, weight: .bold, design: .rounded))
                .foregroundStyle(isSelected ? .white : AppTheme.textDark)
                .padding(.horizontal, 13)
                .padding(.vertical, 7)
                .background(isSelected ? color : Color.white.opacity(0.78))
                .clipShape(Capsule())
        }
    }

    private var importEventSheet: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 14) {
                Text("Tempel Kode Event Bersama")
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(AppTheme.textDark)
                Text("Minta kode event yang dibagikan Admin dari grup WhatsApp, lalu tempel di bawah ini.")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(AppTheme.textMuted)

                TextEditor(text: $importCodeText)
                    .font(.caption.monospaced())
                    .padding(10)
                    .frame(minHeight: 160)
                    .background(AppTheme.bgCanvas)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                Spacer()

                Button {
                    importEventFromCode()
                } label: {
                    Text("Impor Event")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(importCodeText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? Color.gray.opacity(0.4) : AppTheme.accent)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .disabled(importCodeText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .padding(20)
            .navigationTitle("Impor Event")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Tutup") { showImportSheet = false }
                }
            }
        }
    }

    private func importEventFromCode() {
        let trimmed = importCodeText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let data = Data(base64Encoded: trimmed),
              var decoded = try? JSONDecoder().decode(PatunginEvent.self, from: data) else {
            showToast("Kode event tidak valid!")
            return
        }
        decoded.id = UUID()
        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            events.insert(decoded, at: 0)
        }
        importCodeText = ""
        showImportSheet = false
        showToast("Event '\(decoded.title)' berhasil diimpor!")
    }

    private func deleteEvent(_ event: PatunginEvent) {
        withAnimation {
            events.removeAll { $0.id == event.id }
        }
    }

    private func saveEvents() {
        if let encoded = try? JSONEncoder().encode(events) {
            UserDefaults.standard.set(encoded, forKey: storageKey)
        }
    }

    private func loadEvents() {
        if let data = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode([PatunginEvent].self, from: data) {
            events = decoded
        }
    }

    private func showToast(_ text: String) {
        withAnimation { toastMessage = text }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.2) {
            withAnimation { toastMessage = nil }
        }
    }
}

// MARK: - Create Event Sheet (Admin & No. WA Setup)

struct CreateEventSheet: View {
    @Environment(\.dismiss) private var dismiss
    var initialCategory: EventCategory = .nongkrong
    var onCreate: (PatunginEvent) -> Void

    @State private var title = ""
    @State private var selectedCategory: EventCategory = .nongkrong
    @State private var userPickedCategory = false
    @State private var adminName = ""
    @State private var adminPhone = ""
    @State private var adminPin = ""
    @State private var paymentNote = ""
    @State private var includeAdminAsMember = true

    init(initialCategory: EventCategory = .nongkrong, onCreate: @escaping (PatunginEvent) -> Void) {
        self.initialCategory = initialCategory
        self.onCreate = onCreate
        _selectedCategory = State(initialValue: initialCategory)
    }

    private var canSave: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty &&
        !adminName.trimmingCharacters(in: .whitespaces).isEmpty &&
        adminPhone.filter({ $0.isNumber }).count >= 9 &&
        adminPin.trimmingCharacters(in: .whitespaces).count >= 4
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AmbientCategoryBackground(category: selectedCategory)

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 18) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("PILIH SUASANA EVENT")
                                .font(.system(size: 11, weight: .heavy, design: .rounded))
                                .tracking(1.4)
                                .foregroundStyle(selectedCategory.accentColor)
                                .padding(.horizontal, 20)

                            CategoryShowcaseCarousel(selectedCategory: $selectedCategory)
                                .onChange(of: selectedCategory) { _, _ in
                                    userPickedCategory = true
                                }
                        }
                        .padding(.top, 8)

                        VStack(alignment: .leading, spacing: 12) {
                            Text("Informasi Event")
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                                .foregroundStyle(AppTheme.textDark)

                            TextField("Nama Event (mis: Ngopi Sore / Bukber)", text: $title)
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .padding(13)
                                .background(Color.white.opacity(0.85))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                                .onChange(of: title) { _, newValue in
                                    if !userPickedCategory && !newValue.isEmpty {
                                        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                            selectedCategory = EventCategory.detect(from: newValue)
                                        }
                                    }
                                }
                        }
                        .padding(.horizontal, 20)

                        VStack(alignment: .leading, spacing: 12) {
                            HStack(spacing: 6) {
                                Image(systemName: "person.badge.shield.checkmark.fill")
                                    .foregroundStyle(selectedCategory.accentColor)
                                Text("Tentukan Admin / Bendahara")
                                    .font(.system(size: 13, weight: .bold, design: .rounded))
                                    .foregroundStyle(AppTheme.textDark)
                            }

                            TextField("Nama Admin (mis: Rangga)", text: $adminName)
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .padding(13)
                                .background(Color.white.opacity(0.85))
                                .clipShape(RoundedRectangle(cornerRadius: 14))

                            TextField("Nomor WhatsApp Admin (mis: 081234567890)", text: $adminPhone)
                                .keyboardType(.phonePad)
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .padding(13)
                                .background(Color.white.opacity(0.85))
                                .clipShape(RoundedRectangle(cornerRadius: 14))

                            SecureField("PIN Admin (minimal 4 angka)", text: $adminPin)
                                .keyboardType(.numberPad)
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .padding(13)
                                .background(Color.white.opacity(0.85))
                                .clipShape(RoundedRectangle(cornerRadius: 14))

                            Toggle(isOn: $includeAdminAsMember) {
                                Text("Masukkan Admin otomatis sebagai anggota")
                                    .font(.system(size: 12.5, weight: .medium, design: .rounded))
                                    .foregroundStyle(AppTheme.textDark)
                            }
                            .tint(selectedCategory.accentColor)

                            Text("Nomor WA Admin dipakai agar anggota bisa langsung mengirim konfirmasi & bukti transfer ke WhatsApp Admin.")
                                .font(.system(size: 11, weight: .medium, design: .rounded))
                                .foregroundStyle(AppTheme.textMuted)
                        }
                        .padding(.horizontal, 20)

                        VStack(alignment: .leading, spacing: 12) {
                            Text("Keterangan Pembayaran (Opsional)")
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                                .foregroundStyle(AppTheme.textDark)

                            TextField("Mis: QRIS a.n. Rangga / No. DANA / BCA", text: $paymentNote)
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .padding(13)
                                .background(Color.white.opacity(0.85))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .padding(.horizontal, 20)

                        Button {
                            let cleanAdmin = adminName.trimmingCharacters(in: .whitespaces)
                            let cleanPhone = adminPhone.trimmingCharacters(in: .whitespaces)
                            let initialPeople = includeAdminAsMember ? [Person(name: cleanAdmin)] : []
                            let newEvent = PatunginEvent(
                                title: title.trimmingCharacters(in: .whitespaces),
                                category: selectedCategory,
                                adminName: cleanAdmin,
                                adminPhone: cleanPhone,
                                adminPin: adminPin.trimmingCharacters(in: .whitespaces),
                                paymentNote: paymentNote.trimmingCharacters(in: .whitespaces),
                                people: initialPeople
                            )
                            triggerHaptic(.medium)
                            onCreate(newEvent)
                            dismiss()
                        } label: {
                            Text("Buat Event \(selectedCategory.rawValue)")
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 15)
                                .background(canSave ? selectedCategory.deepSurfaceGradient[1] : Color.gray.opacity(0.35))
                                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                                .shadow(color: canSave ? selectedCategory.accentColor.opacity(0.3) : .clear, radius: 10, y: 5)
                        }
                        .disabled(!canSave)
                        .padding(.horizontal, 20)
                        .padding(.top, 6)
                        .padding(.bottom, 28)
                    }
                }
            }
            .navigationTitle("Event Baru")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Batal") { dismiss() }
                        .foregroundStyle(AppTheme.textDark)
                }
            }
        }
    }
}

// MARK: - Receipt Card & Shareable Preview Sheet

struct ReceiptCardView: View {
    let event: PatunginEvent
    let person: Person

    var body: some View {
        let shares = event.itemShares(for: person)
        let sub = event.subtotalFor(person: person)
        let tax = event.taxServiceFor(person: person)
        let adj = event.adjustmentFor(person: person)
        let total = event.grandTotalFor(person: person)

        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    Text(event.category.shortLabel)
                        .font(.system(size: 9.5, weight: .heavy, design: .rounded))
                        .tracking(1.4)
                        .foregroundStyle(event.category.accentColor)
                    Text(event.title)
                        .font(.system(size: 20, weight: .heavy, design: .rounded))
                        .foregroundStyle(AppTheme.textDark)
                    Text(formatDateShort(event.dateCreated))
                        .font(.system(size: 11, weight: .medium, design: .rounded))
                        .foregroundStyle(AppTheme.textMuted)
                }
                Spacer()
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(event.category.accentColor.opacity(0.12))
                        .frame(width: 44, height: 44)
                    Image(systemName: event.category.icon)
                        .font(.system(size: 19, weight: .semibold))
                        .foregroundStyle(event.category.accentColor)
                }
            }

            Divider()

            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("ATAS NAMA")
                        .font(.system(size: 9, weight: .heavy, design: .rounded))
                        .tracking(1.2)
                        .foregroundStyle(AppTheme.textMuted)
                    Text(person.name)
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(AppTheme.textDark)
                }
                Spacer()
                Text(person.isPaid ? "LUNAS" : (person.hasProof ? "MENUNGGU CEK" : "BELUM BAYAR"))
                    .font(.system(size: 10, weight: .heavy, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(person.isPaid ? event.category.accentColor : Color.orange)
                    .clipShape(Capsule())
            }

            Divider()

            VStack(spacing: 10) {
                ForEach(shares) { share in
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(share.quantity > 1 ? "\(share.itemName) (x\(share.quantity))" : share.itemName)
                                .font(.system(size: 13, weight: .semibold, design: .rounded))
                                .foregroundStyle(AppTheme.textDark)
                            Text(share.splitCount > 1 ? "Dibagi \(share.splitCount) orang" : "Pesanan pribadi")
                                .font(.system(size: 10.5, weight: .medium, design: .rounded))
                                .foregroundStyle(AppTheme.textMuted)
                        }
                        Spacer()
                        Text(formatRupiah(share.shareAmount))
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundStyle(AppTheme.textDark)
                    }
                }
            }

            Divider()

            VStack(spacing: 6) {
                HStack {
                    Text("Subtotal")
                    Spacer()
                    Text(formatRupiah(sub))
                }
                HStack {
                    Text("Pajak & Service (\(Int(event.taxPercent + event.servicePercent))%)")
                    Spacer()
                    Text(formatRupiah(tax))
                }
                if abs(adj) > 0 {
                    HStack {
                        Text(adj >= 0 ? "Ongkir / Penyesuaian" : "Diskon / Promo")
                        Spacer()
                        Text(formatRupiah(adj))
                            .foregroundStyle(adj < 0 ? event.category.accentColor : AppTheme.textDark)
                    }
                }
            }
            .font(.system(size: 12, weight: .medium, design: .rounded))
            .foregroundStyle(AppTheme.textMuted)

            Divider()

            HStack {
                Text("Total Bayar")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundStyle(AppTheme.textDark)
                Spacer()
                Text(formatRupiah(total))
                    .font(.system(size: 22, weight: .heavy, design: .rounded))
                    .foregroundStyle(event.category.deepSurfaceGradient[0])
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("Admin: \(event.adminName)\(event.adminPhone.isEmpty ? "" : " (\(event.adminPhone))")")
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .foregroundStyle(AppTheme.textDark)
                if !event.paymentNote.isEmpty {
                    Text("Info Pembayaran: \(event.paymentNote)")
                        .font(.system(size: 11, weight: .medium, design: .rounded))
                        .foregroundStyle(AppTheme.textMuted)
                }
            }
            .padding(10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.black.opacity(0.03))
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .padding(22)
        .frame(width: 340)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }
}

struct ReceiptPreviewSheet: View {
    @Environment(\.dismiss) private var dismiss
    let event: PatunginEvent
    let person: Person

    @State private var renderedImage: UIImage? = nil
    @State private var showShareSheet = false

    var body: some View {
        NavigationStack {
            ZStack {
                AmbientCategoryBackground(category: event.category)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        ReceiptCardView(event: event, person: person)
                            .shadow(color: event.category.accentColor.opacity(0.18), radius: 18, y: 8)
                            .padding(.top, 12)

                        Button {
                            renderAndShare()
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "square.and.arrow.up")
                                Text("Bagikan Gambar Struk ke WA")
                            }
                            .font(.system(size: 14, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(event.category.deepSurfaceGradient[1])
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .padding(.horizontal, 24)
                    }
                    .padding(.bottom, 30)
                }
            }
            .navigationTitle("Struk \(person.name)")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Tutup") { dismiss() }
                }
            }
            .sheet(isPresented: $showShareSheet) {
                if let img = renderedImage {
                    ActivityShareSheet(items: [img])
                }
            }
        }
    }

    @MainActor
    private func renderAndShare() {
        let renderer = ImageRenderer(content: ReceiptCardView(event: event, person: person))
        renderer.scale = UIScreen.main.scale
        if let image = renderer.uiImage {
            renderedImage = image
            showShareSheet = true
        }
    }
}

// MARK: - Transfer Proof Sheet (Upload & Verify Bukti TF)

struct TransferProofSheet: View {
    @Environment(\.dismiss) private var dismiss
    let event: PatunginEvent
    @Binding var person: Person
    let isAdminUnlocked: Bool
    var onNotifyAdminWA: (Person) -> Void

    @State private var selectedPhoto: PhotosPickerItem? = nil
    @State private var noteText = ""
    @State private var showFullImage = false

    var body: some View {
        NavigationStack {
            ZStack {
                AmbientCategoryBackground(category: event.category)

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("TAGIHAN \(person.name.uppercased())")
                                    .font(.system(size: 10, weight: .heavy, design: .rounded))
                                    .tracking(1.2)
                                    .foregroundStyle(AppTheme.textMuted)
                                Text(formatRupiah(event.grandTotalFor(person: person)))
                                    .font(.system(size: 24, weight: .heavy, design: .rounded))
                                    .foregroundStyle(event.category.deepSurfaceGradient[0])
                            }
                            Spacer()
                            Text(person.isPaid ? "LUNAS" : (person.hasProof ? "MENUNGGU CEK" : "BELUM ADA BUKTI"))
                                .font(.system(size: 10, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(person.isPaid ? event.category.accentColor : Color.orange)
                                .clipShape(Capsule())
                        }
                        .padding(16)
                        .background(Color.white.opacity(0.9))
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))

                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text("Foto Bukti Transfer")
                                    .font(.system(size: 14, weight: .bold, design: .rounded))
                                    .foregroundStyle(AppTheme.textDark)
                                Spacer()
                                PhotosPicker(selection: $selectedPhoto, matching: .images) {
                                    Text(person.hasProof ? "Ganti Foto" : "+ Upload Bukti")
                                        .font(.system(size: 12, weight: .bold, design: .rounded))
                                        .foregroundStyle(event.category.accentColor)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(event.category.accentColor.opacity(0.12))
                                        .clipShape(Capsule())
                                }
                            }

                            if let data = person.transferProofData, let uiImage = UIImage(data: data) {
                                Button {
                                    showFullImage = true
                                } label: {
                                    Image(uiImage: uiImage)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(maxWidth: .infinity, maxHeight: 320)
                                        .clipShape(RoundedRectangle(cornerRadius: 14))
                                }
                                if let date = person.transferDate {
                                    Text("Diunggah pada \(formatDateTime(date))")
                                        .font(.system(size: 11, weight: .medium, design: .rounded))
                                        .foregroundStyle(AppTheme.textMuted)
                                }
                            } else {
                                VStack(spacing: 8) {
                                    Image(systemName: "photo.badge.plus")
                                        .font(.system(size: 36, weight: .light))
                                        .foregroundStyle(AppTheme.textMuted)
                                    Text("Belum ada foto bukti transfer.\nKetuk '+ Upload Bukti' di atas.")
                                        .font(.system(size: 12, weight: .medium, design: .rounded))
                                        .multilineTextAlignment(.center)
                                        .foregroundStyle(AppTheme.textMuted)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 36)
                                .background(Color.black.opacity(0.03))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                            }

                            VStack(alignment: .leading, spacing: 6) {
                                Text("Catatan Transfer (Opsional)")
                                    .font(.system(size: 12, weight: .bold, design: .rounded))
                                    .foregroundStyle(AppTheme.textMuted)
                                TextField("Mis: Transfer via DANA / BCA a.n. \(person.name)", text: $noteText)
                                    .font(.system(size: 13, weight: .medium, design: .rounded))
                                    .padding(11)
                                    .background(Color.black.opacity(0.04))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                    .onChange(of: noteText) { _, val in
                                        person.transferNote = val
                                    }
                            }
                        }
                        .padding(16)
                        .background(Color.white.opacity(0.9))
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))

                        Button {
                            onNotifyAdminWA(person)
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "paperplane.fill")
                                Text("Kirim Konfirmasi ke WA Admin (\(event.adminName))")
                            }
                            .font(.system(size: 13.5, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color(red: 0.07, green: 0.55, blue: 0.34))
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }

                        if isAdminUnlocked {
                            Button {
                                triggerHaptic(.medium)
                                withAnimation { person.isPaid.toggle() }
                            } label: {
                                HStack(spacing: 8) {
                                    Image(systemName: person.isPaid ? "xmark.circle" : "checkmark.seal.fill")
                                    Text(person.isPaid ? "Batalkan Status Lunas" : "Verifikasi & Tandai Lunas")
                                }
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(person.isPaid ? Color.red.opacity(0.85) : event.category.deepSurfaceGradient[1])
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                            }

                            if person.hasProof {
                                Button(role: .destructive) {
                                    person.transferProofData = nil
                                    person.transferDate = nil
                                } label: {
                                    Text("Hapus Foto Bukti Transfer")
                                        .font(.system(size: 12.5, weight: .bold, design: .rounded))
                                        .foregroundStyle(.red)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 10)
                                }
                            }
                        }
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Bukti TF - \(person.name)")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Selesai") { dismiss() }
                }
            }
            .onAppear {
                noteText = person.transferNote
            }
            .onChange(of: selectedPhoto) { _, newItem in
                Task {
                    if let data = try? await newItem?.loadTransferable(type: Data.self) {
                        person.transferProofData = data
                        person.transferDate = Date()
                    }
                }
            }
            .sheet(isPresented: $showFullImage) {
                NavigationStack {
                    if let data = person.transferProofData, let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .padding()
                            .navigationTitle("Bukti \(person.name)")
                            .navigationBarTitleDisplayMode(.inline)
                            .toolbar {
                                ToolbarItem(placement: .topBarTrailing) {
                                    Button("Tutup") { showFullImage = false }
                                }
                            }
                    }
                }
            }
        }
    }
}

// MARK: - Event Detail View

struct EventDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var event: PatunginEvent
    var onDelete: () -> Void

    @State private var selectedTab: EventDetailTab = .dashboard
    @Namespace private var tabNamespace

    @State private var isAdminUnlocked = false
    @State private var showAdminLoginSheet = false
    @State private var pinInput = ""
    @State private var pinError = false

    @State private var newPersonName = ""
    @State private var newItemName = ""
    @State private var newItemPrice = ""
    @State private var newItemQty = 1
    @State private var editingItemID: UUID? = nil
    @State private var selectedPayers: Set<UUID> = []
    @State private var expandedPersonIDs: Set<UUID> = []

    @State private var discountText = ""
    @State private var shippingText = ""

    @State private var showAddItemSheet = false
    @State private var selectedQRISPhoto: PhotosPickerItem? = nil
    @State private var showFullQRIS = false
    @State private var receiptPerson: Person? = nil
    @State private var proofPersonID: UUID? = nil
    @State private var showCopiedToast = false
    @State private var toastText = ""
    @State private var showDeleteConfirm = false

    var body: some View {
        ZStack(alignment: .bottom) {
            AmbientCategoryBackground(category: event.category)

            ScrollView(showsIndicators: false) {
                VStack(spacing: 14) {
                    adminStatusBanner

                    if event.isAllPaid {
                        AllPaidCelebrationBanner(category: event.category)
                            .padding(.horizontal)
                    }

                    switch selectedTab {
                    case .dashboard:
                        dashboardContent
                    case .items:
                        itemsTabContent
                    case .split:
                        splitTabContent
                    case .proofs:
                        proofsTabContent
                    }
                }
                .padding(.top, 8)
                .padding(.bottom, 108)
            }

            VStack(spacing: 10) {
                if showCopiedToast {
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(event.category.borderColors[1])
                        Text(toastText)
                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                            .foregroundStyle(.white)
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 11)
                    .background(event.category.deepSurfaceGradient[0])
                    .clipShape(Capsule())
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }

                floatingTabBar
            }
        }
        .navigationTitle(event.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    if isAdminUnlocked {
                        Menu("Ganti Tema Kategori") {
                            ForEach(EventCategory.allCases) { cat in
                                Button {
                                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                        event.category = cat
                                    }
                                    showToast("Tema diubah ke \(cat.rawValue)")
                                } label: {
                                    Label(cat.rawValue, systemImage: cat.icon)
                                }
                            }
                        }
                    }
                    Button {
                        shareEventCode()
                    } label: {
                        Label("Salin Kode Event Bersama", systemImage: "square.and.arrow.up")
                    }
                    Button {
                        copySummaryToClipboard()
                    } label: {
                        Label("Salin Ringkasan Tagihan", systemImage: "doc.on.doc")
                    }
                    if isAdminUnlocked {
                        Divider()
                        Button(role: .destructive) {
                            showDeleteConfirm = true
                        } label: {
                            Label("Hapus Event", systemImage: "trash")
                        }
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                        .foregroundStyle(event.category.accentColor)
                }
            }
        }
        .alert("Hapus Event?", isPresented: $showDeleteConfirm) {
            Button("Batal", role: .cancel) {}
            Button("Hapus", role: .destructive) {
                onDelete()
                dismiss()
            }
        } message: {
            Text("Event '\(event.title)' beserta semua datanya akan dihapus permanen.")
        }
        .sheet(isPresented: $showAdminLoginSheet) {
            adminLoginSheet
                .presentationDetents([.fraction(0.38)])
        }
        .sheet(isPresented: $showAddItemSheet) {
            addItemSheetView
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $showFullQRIS) {
            fullQRISViewer
        }
        .sheet(item: $receiptPerson) { person in
            ReceiptPreviewSheet(event: event, person: person)
        }
        .sheet(isPresented: Binding(
            get: { proofPersonID != nil },
            set: { if !$0 { proofPersonID = nil } }
        )) {
            if let pid = proofPersonID, let idx = event.people.firstIndex(where: { $0.id == pid }) {
                TransferProofSheet(
                    event: event,
                    person: $event.people[idx],
                    isAdminUnlocked: isAdminUnlocked,
                    onNotifyAdminWA: { target in
                        openWhatsAppToAdmin(for: target)
                    }
                )
            }
        }
        .onAppear {
            discountText = event.discountAmount > 0 ? "\(Int(event.discountAmount))" : ""
            shippingText = event.shippingFee > 0 ? "\(Int(event.shippingFee))" : ""
        }
        .onChange(of: selectedQRISPhoto) { _, newItem in
            Task {
                if let data = try? await newItem?.loadTransferable(type: Data.self) {
                    event.qrisImageData = data
                    showToast("Barcode QRIS berhasil disimpan!")
                }
            }
        }
    }

    private var adminStatusBanner: some View {
        HStack {
            HStack(spacing: 8) {
                Image(systemName: isAdminUnlocked ? "lock.open.fill" : "lock.fill")
                    .font(.caption.bold())
                    .foregroundStyle(isAdminUnlocked ? event.category.accentColor : AppTheme.textMuted)
                VStack(alignment: .leading, spacing: 1) {
                    Text(isAdminUnlocked ? "Mode Admin Aktif (\(event.adminName))" : "Admin: \(event.adminName)")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(AppTheme.textDark)
                    if !event.adminPhone.isEmpty {
                        Text("WA: \(event.adminPhone)")
                            .font(.system(size: 10.5, weight: .medium, design: .rounded))
                            .foregroundStyle(AppTheme.textMuted)
                    }
                }
            }
            Spacer()
            Button {
                triggerHaptic(.light)
                if isAdminUnlocked {
                    withAnimation { isAdminUnlocked = false }
                    showToast("Keluar dari Mode Admin")
                } else {
                    pinInput = ""
                    pinError = false
                    showAdminLoginSheet = true
                }
            } label: {
                Text(isAdminUnlocked ? "Kunci" : "Masuk Admin")
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .foregroundStyle(isAdminUnlocked ? .red : .white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(isAdminUnlocked ? Color.red.opacity(0.1) : event.category.deepSurfaceGradient[1])
                    .clipShape(Capsule())
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(Color.white.opacity(0.84))
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .padding(.horizontal)
    }

    private var dashboardContent: some View {
        VStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 14) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(event.category.shortLabel)
                            .font(.system(size: 10, weight: .heavy, design: .rounded))
                            .tracking(1.4)
                            .foregroundStyle(.white.opacity(0.72))
                        Text(formatRupiah(event.grandTotal))
                            .font(.system(size: 32, weight: .heavy, design: .rounded))
                            .foregroundStyle(.white)
                            .contentTransition(.numericText())
                    }
                    Spacer()
                    Text("\(Int(event.paidRatio * 100))% Lunas")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(event.category.deepSurfaceGradient[0])
                        .padding(.horizontal, 11)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.92))
                        .clipShape(Capsule())
                }

                Text(event.category.tagline)
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(.white.opacity(0.82))

                VStack(spacing: 6) {
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule()
                                .fill(Color.white.opacity(0.18))
                            Capsule()
                                .fill(event.category.borderColors[1])
                                .frame(width: max(0, geo.size.width * event.paidRatio))
                                .animation(.spring(response: 0.5, dampingFraction: 0.78), value: event.paidRatio)
                        }
                    }
                    .frame(height: 8)

                    HStack {
                        Text("Terkumpul: \(formatRupiah(event.collectedAmount))")
                        Spacer()
                        Text("Sisa: \(formatRupiah(event.remainingAmount))")
                    }
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white.opacity(0.86))
                }
            }
            .padding(20)
            .background(
                LinearGradient(
                    colors: event.category.deepSurfaceGradient,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .shadow(color: event.category.accentColor.opacity(0.24), radius: 14, y: 8)
            .padding(.horizontal)

            qrisBarcodeCard
            peopleCard
            taxServiceCard
        }
    }

    private var qrisBarcodeCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                HStack(spacing: 6) {
                    Image(systemName: "qrcode")
                        .foregroundStyle(event.category.accentColor)
                    Text("Admin, QRIS & Pembayaran")
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundStyle(AppTheme.textDark)
                }
                Spacer()
                if isAdminUnlocked {
                    PhotosPicker(selection: $selectedQRISPhoto, matching: .images) {
                        Text(event.qrisImageData == nil ? "+ Upload QRIS" : "Ganti QRIS")
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundStyle(event.category.accentColor)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(event.category.accentColor.opacity(0.12))
                            .clipShape(Capsule())
                    }
                }
            }

            if isAdminUnlocked {
                TextField("Nomor WhatsApp Admin", text: $event.adminPhone)
                    .keyboardType(.phonePad)
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .padding(10)
                    .background(Color.black.opacity(0.04))
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                TextField("Tambahkan keterangan bayar / No. Rekening / DANA...", text: $event.paymentNote)
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .padding(10)
                    .background(Color.black.opacity(0.04))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            } else if !event.paymentNote.isEmpty {
                Text(event.paymentNote)
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(AppTheme.textDark)
                    .padding(10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.black.opacity(0.04))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            } else {
                Text("Belum ada keterangan pembayaran dari Admin.")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(AppTheme.textMuted)
            }

            if let data = event.qrisImageData, let uiImage = UIImage(data: data) {
                Button {
                    showFullQRIS = true
                } label: {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity, maxHeight: 200)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                Text("Ketuk barcode untuk memperbesar")
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundStyle(AppTheme.textMuted)
                    .frame(maxWidth: .infinity, alignment: .center)
            } else {
                HStack(spacing: 8) {
                    Image(systemName: "photo")
                        .foregroundStyle(AppTheme.textMuted)
                    Text(isAdminUnlocked ? "Upload gambar QRIS/barcode agar anggota bisa scan." : "Admin belum mengunggah gambar QRIS.")
                        .font(.system(size: 11, weight: .medium, design: .rounded))
                        .foregroundStyle(AppTheme.textMuted)
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.vertical, 18)
                .background(Color.black.opacity(0.03))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .padding(16)
        .background(Color.white.opacity(0.86))
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .padding(.horizontal)
    }

    private var peopleCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Anggota Event (\(event.people.count))")
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .foregroundStyle(AppTheme.textDark)

            if isAdminUnlocked {
                HStack(spacing: 8) {
                    TextField("Tambah nama anggota...", text: $newPersonName)
                        .font(.system(size: 13, weight: .medium, design: .rounded))
                        .padding(10)
                        .background(Color.black.opacity(0.04))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .onSubmit(addPerson)

                    Button(action: addPerson) {
                        Image(systemName: "plus")
                            .font(.body.bold())
                            .foregroundStyle(.white)
                            .frame(width: 40, height: 40)
                            .background(event.category.deepSurfaceGradient[1])
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    .disabled(newPersonName.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }

            if event.people.isEmpty {
                Text(isAdminUnlocked ? "Belum ada anggota. Tambahkan nama temanmu di atas." : "Belum ada anggota yang ditambahkan Admin.")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(AppTheme.textMuted)
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(event.people) { person in
                            HStack(spacing: 6) {
                                Text(person.name)
                                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                                    .foregroundStyle(event.category.accentColor)
                                if isAdminUnlocked {
                                    Button {
                                        removePerson(person)
                                    } label: {
                                        Image(systemName: "xmark")
                                            .font(.system(size: 9, weight: .bold))
                                            .foregroundStyle(event.category.accentColor.opacity(0.6))
                                    }
                                }
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(event.category.accentColor.opacity(0.10))
                            .clipShape(Capsule())
                        }
                    }
                }
            }
        }
        .padding(16)
        .background(Color.white.opacity(0.86))
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .padding(.horizontal)
    }

    private var taxServiceCard: some View {
        VStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text("Pajak (PPN / PB1)")
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundStyle(AppTheme.textDark)
                    Spacer()
                    Text("\(Int(event.taxPercent))%")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(event.category.accentColor)
                }
                Slider(value: $event.taxPercent, in: 0...20, step: 1)
                    .tint(event.category.accentColor)
                    .disabled(!isAdminUnlocked)
            }

            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text("Service Charge")
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundStyle(AppTheme.textDark)
                    Spacer()
                    Text("\(Int(event.servicePercent))%")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(event.category.accentColor)
                }
                Slider(value: $event.servicePercent, in: 0...15, step: 1)
                    .tint(event.category.accentColor)
                    .disabled(!isAdminUnlocked)
            }

            Divider()

            HStack(spacing: 10) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Diskon / Promo (Rp)")
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .foregroundStyle(AppTheme.textMuted)
                    TextField("0", text: $discountText)
                        .keyboardType(.numberPad)
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .padding(9)
                        .background(Color.black.opacity(0.04))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .disabled(!isAdminUnlocked)
                        .onChange(of: discountText) { _, val in
                            event.discountAmount = Double(val.filter { $0.isNumber }) ?? 0
                        }
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text("Ongkir / Biaya Lain (Rp)")
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .foregroundStyle(AppTheme.textMuted)
                    TextField("0", text: $shippingText)
                        .keyboardType(.numberPad)
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .padding(9)
                        .background(Color.black.opacity(0.04))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .disabled(!isAdminUnlocked)
                        .onChange(of: shippingText) { _, val in
                            event.shippingFee = Double(val.filter { $0.isNumber }) ?? 0
                        }
                }
            }
        }
        .padding(16)
        .background(Color.white.opacity(0.86))
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .padding(.horizontal)
    }

    private var itemsTabContent: some View {
        VStack(spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Subtotal Pesanan")
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .foregroundStyle(AppTheme.textMuted)
                    Text(formatRupiah(event.subtotal))
                        .font(.system(size: 22, weight: .heavy, design: .rounded))
                        .foregroundStyle(AppTheme.textDark)
                }
                Spacer()
                if isAdminUnlocked {
                    Button {
                        editingItemID = nil
                        newItemName = ""
                        newItemPrice = ""
                        newItemQty = 1
                        selectedPayers = Set(event.people.map { $0.id })
                        showAddItemSheet = true
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "plus")
                            Text("Tambah Menu")
                        }
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 9)
                        .background(event.people.isEmpty ? Color.gray : event.category.deepSurfaceGradient[1])
                        .clipShape(Capsule())
                    }
                    .disabled(event.people.isEmpty)
                }
            }
            .padding(16)
            .background(Color.white.opacity(0.86))
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .padding(.horizontal)

            if event.items.isEmpty {
                VStack(spacing: 10) {
                    Image(systemName: "cart")
                        .font(.system(size: 40, weight: .light))
                        .foregroundStyle(AppTheme.textMuted.opacity(0.6))
                    Text("Belum ada pesanan")
                        .font(.system(size: 17, weight: .bold, design: .rounded))
                        .foregroundStyle(AppTheme.textDark)
                    Text(isAdminUnlocked ? "Tambahkan anggota dulu di Dashboard, lalu klik Tambah Menu." : "Menunggu Admin menambahkan daftar pesanan.")
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(AppTheme.textMuted)
                }
                .padding(.top, 48)
                .padding(.horizontal, 32)
            } else {
                VStack(spacing: 10) {
                    ForEach(event.items) { item in
                        HStack(spacing: 12) {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(event.category.accentColor.opacity(0.12))
                                .frame(width: 44, height: 44)
                                .overlay(
                                    Image(systemName: event.category.icon)
                                        .font(.subheadline)
                                        .foregroundStyle(event.category.accentColor)
                                )

                            VStack(alignment: .leading, spacing: 3) {
                                Text(item.quantity > 1 ? "\(item.name) (x\(item.quantity))" : item.name)
                                    .font(.system(size: 14, weight: .bold, design: .rounded))
                                    .foregroundStyle(AppTheme.textDark)
                                Text(payerNames(for: item))
                                    .font(.system(size: 11, weight: .medium, design: .rounded))
                                    .foregroundStyle(event.category.accentColor)
                            }
                            Spacer()
                            Text(formatRupiah(item.totalPrice))
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundStyle(AppTheme.textDark)
                            if isAdminUnlocked {
                                HStack(spacing: 6) {
                                    Button {
                                        startEditing(item)
                                    } label: {
                                        Image(systemName: "pencil")
                                            .font(.caption)
                                            .foregroundStyle(event.category.accentColor)
                                            .padding(8)
                                            .background(event.category.accentColor.opacity(0.10))
                                            .clipShape(Circle())
                                    }
                                    Button {
                                        triggerHaptic(.light)
                                        withAnimation(.spring(response: 0.35, dampingFraction: 0.78)) {
                                            event.items.removeAll { $0.id == item.id }
                                        }
                                    } label: {
                                        Image(systemName: "trash")
                                            .font(.caption)
                                            .foregroundStyle(.red)
                                            .padding(8)
                                            .background(Color.red.opacity(0.08))
                                            .clipShape(Circle())
                                    }
                                }
                            }
                        }
                        .padding(12)
                        .background(Color.white.opacity(0.86))
                        .background(.ultraThinMaterial)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    }
                }
                .padding(.horizontal)
            }
        }
    }

    private var splitTabContent: some View {
        VStack(spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Pengeluaran per Orang")
                        .font(.system(size: 17, weight: .bold, design: .rounded))
                        .foregroundStyle(AppTheme.textDark)
                    Text("Ketuk nama untuk lihat struk, bukti TF, & kirim WA.")
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundStyle(AppTheme.textMuted)
                }
                Spacer()
                Button(action: copySummaryToClipboard) {
                    HStack(spacing: 4) {
                        Image(systemName: "doc.on.doc")
                        Text("Salin")
                    }
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 7)
                    .background(event.category.deepSurfaceGradient[1])
                    .clipShape(Capsule())
                }
            }
            .padding(.horizontal)

            if event.people.isEmpty {
                Text("Belum ada anggota di event ini.")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(AppTheme.textMuted)
                    .padding(.top, 40)
            } else {
                VStack(spacing: 10) {
                    ForEach($event.people) { $person in
                        let personID = person.id
                        let currentPerson = person
                        let shares = event.itemShares(for: person)
                        let personTax = event.taxServiceFor(person: person)
                        let personAdj = event.adjustmentFor(person: person)
                        let personTotal = event.grandTotalFor(person: person)
                        let isExpanded = expandedPersonIDs.contains(personID)

                        VStack(spacing: 0) {
                            HStack(spacing: 12) {
                                Button {
                                    guard isAdminUnlocked else {
                                        showToast("Masuk Mode Admin untuk ubah status Lunas")
                                        return
                                    }
                                    triggerHaptic(.medium)
                                    withAnimation(.spring(response: 0.32, dampingFraction: 0.72)) {
                                        person.isPaid.toggle()
                                    }
                                } label: {
                                    Image(systemName: person.isPaid ? "checkmark.circle.fill" : "circle")
                                        .font(.title2)
                                        .foregroundStyle(person.isPaid ? event.category.accentColor : Color.gray.opacity(0.4))
                                }

                                Button {
                                    triggerHaptic(.light)
                                    withAnimation(.spring(response: 0.35, dampingFraction: 0.78)) {
                                        if isExpanded {
                                            expandedPersonIDs.remove(personID)
                                        } else {
                                            expandedPersonIDs.insert(personID)
                                        }
                                    }
                                } label: {
                                    HStack {
                                        VStack(alignment: .leading, spacing: 2) {
                                            HStack(spacing: 6) {
                                                Text(person.name)
                                                    .font(.system(size: 14, weight: .bold, design: .rounded))
                                                    .foregroundStyle(AppTheme.textDark)
                                                if person.hasProof && !person.isPaid {
                                                    Text("Bukti TF")
                                                        .font(.system(size: 9, weight: .heavy, design: .rounded))
                                                        .foregroundStyle(.white)
                                                        .padding(.horizontal, 6)
                                                        .padding(.vertical, 2)
                                                        .background(Color.orange)
                                                        .clipShape(Capsule())
                                                }
                                            }
                                            Text("\(shares.count) item • \(person.isPaid ? "Lunas" : "Belum bayar")")
                                                .font(.system(size: 11, weight: .medium, design: .rounded))
                                                .foregroundStyle(person.isPaid ? event.category.accentColor : AppTheme.textMuted)
                                        }
                                        Spacer()
                                        Text(formatRupiah(personTotal))
                                            .font(.system(size: 14, weight: .bold, design: .rounded))
                                            .foregroundStyle(person.isPaid ? event.category.accentColor : AppTheme.primary)
                                        Image(systemName: "chevron.down")
                                            .font(.caption2.bold())
                                            .foregroundStyle(AppTheme.textMuted)
                                            .rotationEffect(.degrees(isExpanded ? 180 : 0))
                                    }
                                }
                            }
                            .padding(14)

                            if isExpanded {
                                VStack(spacing: 8) {
                                    Divider()
                                    if shares.isEmpty {
                                        Text("Belum ada pesanan atas nama \(person.name).")
                                            .font(.system(size: 12, weight: .medium, design: .rounded))
                                            .foregroundStyle(AppTheme.textMuted)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                    } else {
                                        ForEach(shares) { share in
                                            HStack {
                                                VStack(alignment: .leading, spacing: 1) {
                                                    Text(share.quantity > 1 ? "\(share.itemName) (x\(share.quantity))" : share.itemName)
                                                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                                                        .foregroundStyle(AppTheme.textDark)
                                                    Text(share.splitCount > 1 ? "Patungan \(share.splitCount) orang" : "Pesan sendiri")
                                                        .font(.system(size: 10, weight: .medium, design: .rounded))
                                                        .foregroundStyle(share.splitCount > 1 ? event.category.accentColor : AppTheme.textMuted)
                                                }
                                                Spacer()
                                                Text(formatRupiah(share.shareAmount))
                                                    .font(.system(size: 12, weight: .bold, design: .rounded))
                                                    .foregroundStyle(AppTheme.textDark)
                                            }
                                        }
                                        Divider()
                                        HStack {
                                            Text("Pajak & Service (\(Int(event.taxPercent + event.servicePercent))%)")
                                                .font(.system(size: 11, weight: .medium, design: .rounded))
                                                .foregroundStyle(AppTheme.textMuted)
                                            Spacer()
                                            Text(formatRupiah(personTax))
                                                .font(.system(size: 11, weight: .bold, design: .rounded))
                                                .foregroundStyle(event.category.accentColor)
                                        }
                                        if abs(personAdj) > 0 {
                                            HStack {
                                                Text(personAdj >= 0 ? "Ongkir / Biaya Lain" : "Potongan Diskon")
                                                    .font(.system(size: 11, weight: .medium, design: .rounded))
                                                    .foregroundStyle(AppTheme.textMuted)
                                                Spacer()
                                                Text(formatRupiah(personAdj))
                                                    .font(.system(size: 11, weight: .bold, design: .rounded))
                                                    .foregroundStyle(personAdj < 0 ? event.category.accentColor : AppTheme.textDark)
                                            }
                                        }
                                        HStack {
                                            Text("Total Wajib Bayar")
                                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                                .foregroundStyle(AppTheme.textDark)
                                            Spacer()
                                            Text(formatRupiah(personTotal))
                                                .font(.system(size: 12, weight: .heavy, design: .rounded))
                                                .foregroundStyle(AppTheme.primary)
                                        }

                                        HStack(spacing: 8) {
                                            Button {
                                                receiptPerson = currentPerson
                                            } label: {
                                                HStack(spacing: 4) {
                                                    Image(systemName: "doc.text.image")
                                                    Text("Struk & WA")
                                                }
                                                .font(.system(size: 11.5, weight: .bold, design: .rounded))
                                                .foregroundStyle(event.category.accentColor)
                                                .frame(maxWidth: .infinity)
                                                .padding(.vertical, 9)
                                                .background(event.category.accentColor.opacity(0.10))
                                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                            }

                                            Button {
                                                proofPersonID = personID
                                            } label: {
                                                HStack(spacing: 4) {
                                                    Image(systemName: person.hasProof ? "photo.fill" : "arrow.up.doc.fill")
                                                    Text(person.hasProof ? "Lihat Bukti" : "Bukti TF")
                                                }
                                                .font(.system(size: 11.5, weight: .bold, design: .rounded))
                                                .foregroundStyle(.white)
                                                .frame(maxWidth: .infinity)
                                                .padding(.vertical, 9)
                                                .background(person.hasProof ? Color.orange : event.category.deepSurfaceGradient[1])
                                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                            }
                                        }
                                        .padding(.top, 4)
                                    }
                                }
                                .padding(.horizontal, 14)
                                .padding(.bottom, 14)
                            }
                        }
                        .background(Color.white.opacity(0.86))
                        .background(.ultraThinMaterial)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    }
                }
                .padding(.horizontal)
            }
        }
    }

    private var proofsTabContent: some View {
        VStack(spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Galeri Bukti Transfer")
                        .font(.system(size: 17, weight: .bold, design: .rounded))
                        .foregroundStyle(AppTheme.textDark)
                    Text("Semua bukti bayar anggota terkumpul rapi di sini.")
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundStyle(AppTheme.textMuted)
                }
                Spacer()
            }
            .padding(.horizontal)

            if event.people.isEmpty {
                Text("Belum ada anggota di event ini.")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(AppTheme.textMuted)
                    .padding(.top, 40)
            } else {
                VStack(spacing: 10) {
                    ForEach(event.people) { person in
                        Button {
                            proofPersonID = person.id
                        } label: {
                            HStack(spacing: 12) {
                                if let data = person.transferProofData, let uiImage = UIImage(data: data) {
                                    Image(uiImage: uiImage)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 56, height: 56)
                                        .clipShape(RoundedRectangle(cornerRadius: 12))
                                } else {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.black.opacity(0.05))
                                        .frame(width: 56, height: 56)
                                        .overlay(
                                            Image(systemName: "photo.badge.plus")
                                                .foregroundStyle(AppTheme.textMuted)
                                        )
                                }

                                VStack(alignment: .leading, spacing: 3) {
                                    Text(person.name)
                                        .font(.system(size: 14, weight: .bold, design: .rounded))
                                        .foregroundStyle(AppTheme.textDark)
                                    Text(formatRupiah(event.grandTotalFor(person: person)))
                                        .font(.system(size: 12, weight: .bold, design: .rounded))
                                        .foregroundStyle(event.category.accentColor)
                                    Text(person.hasProof ? (person.transferNote.isEmpty ? "Bukti transfer terunggah" : person.transferNote) : "Belum ada bukti transfer")
                                        .font(.system(size: 11, weight: .medium, design: .rounded))
                                        .foregroundStyle(AppTheme.textMuted)
                                        .lineLimit(1)
                                }

                                Spacer()

                                Text(person.isPaid ? "Lunas" : (person.hasProof ? "Cek" : "Upload"))
                                    .font(.system(size: 10.5, weight: .bold, design: .rounded))
                                    .foregroundStyle(.white)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 5)
                                    .background(person.isPaid ? event.category.accentColor : (person.hasProof ? Color.orange : event.category.deepSurfaceGradient[1]))
                                    .clipShape(Capsule())
                            }
                            .padding(12)
                            .background(Color.white.opacity(0.86))
                            .background(.ultraThinMaterial)
                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }
        }
    }

    private var floatingTabBar: some View {
        HStack(spacing: 0) {
            ForEach(EventDetailTab.allCases) { tab in
                Button {
                    triggerHaptic(.light)
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.78)) {
                        selectedTab = tab
                    }
                } label: {
                    VStack(spacing: 4) {
                        ZStack(alignment: .topTrailing) {
                            Image(systemName: tab.icon)
                                .font(.system(size: 15, weight: .semibold))
                            if tab == .proofs && event.pendingProofCount > 0 {
                                Circle()
                                    .fill(Color.orange)
                                    .frame(width: 8, height: 8)
                                    .offset(x: 6, y: -3)
                            }
                        }
                        Text(tab.rawValue)
                            .font(.system(size: 9.5, weight: .bold, design: .rounded))
                    }
                    .foregroundStyle(selectedTab == tab ? .white : AppTheme.textMuted)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 9)
                    .background {
                        if selectedTab == tab {
                            Capsule()
                                .fill(event.category.deepSurfaceGradient[1])
                                .matchedGeometryEffect(id: "DETAIL_TAB", in: tabNamespace)
                        }
                    }
                }
            }
        }
        .padding(5)
        .background(Color.white.opacity(0.92))
        .background(.ultraThinMaterial)
        .clipShape(Capsule())
        .shadow(color: .black.opacity(0.10), radius: 18, y: 8)
        .padding(.horizontal, 16)
        .padding(.bottom, 10)
    }

    private var adminLoginSheet: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("Masukkan PIN Admin untuk '\(event.title)'")
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundStyle(AppTheme.textMuted)

                SecureField("PIN Admin", text: $pinInput)
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.center)
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .padding(14)
                    .background(AppTheme.bgCanvas)
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                if pinError {
                    Text("PIN salah. Coba lagi.")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(.red)
                }

                Button {
                    if pinInput == event.adminPin {
                        triggerHaptic(.medium)
                        withAnimation { isAdminUnlocked = true }
                        showAdminLoginSheet = false
                        showToast("Mode Admin aktif!")
                    } else {
                        triggerHaptic(.heavy)
                        pinError = true
                    }
                } label: {
                    Text("Buka Akses Admin")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(event.category.deepSurfaceGradient[1])
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
            }
            .padding(20)
            .navigationTitle("Login Admin")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Batal") { showAdminLoginSheet = false }
                }
            }
        }
    }

    private var addItemSheetView: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Nama Menu / Item")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(AppTheme.textMuted)
                    TextField("Contoh: Ayam Geprek, Es Kopi...", text: $newItemName)
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .padding(12)
                        .background(AppTheme.bgCanvas)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Harga Satuan (Rp)")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundStyle(AppTheme.textMuted)
                        TextField("Contoh: 25000", text: $newItemPrice)
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .keyboardType(.numberPad)
                            .padding(12)
                            .background(AppTheme.bgCanvas)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Jumlah")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundStyle(AppTheme.textMuted)
                        Stepper("x\(newItemQty)", value: $newItemQty, in: 1...99)
                            .font(.system(size: 14, weight: .bold, design: .rounded))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(AppTheme.bgCanvas)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Siapa yang pesan?")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundStyle(AppTheme.textMuted)
                        Spacer()
                        Button("Pilih Semua") {
                            withAnimation { selectedPayers = Set(event.people.map { $0.id }) }
                        }
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(event.category.accentColor)
                    }

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(event.people) { person in
                                let isSelected = selectedPayers.contains(person.id)
                                Button {
                                    triggerHaptic(.light)
                                    withAnimation(.spring(response: 0.25, dampingFraction: 0.72)) {
                                        if isSelected {
                                            selectedPayers.remove(person.id)
                                        } else {
                                            selectedPayers.insert(person.id)
                                        }
                                    }
                                } label: {
                                    Text(person.name)
                                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 8)
                                        .background(isSelected ? event.category.deepSurfaceGradient[1] : AppTheme.bgCanvas)
                                        .foregroundStyle(isSelected ? .white : AppTheme.textDark)
                                        .clipShape(Capsule())
                                }
                            }
                        }
                    }
                }

                Spacer()

                Button {
                    saveItem()
                    showAddItemSheet = false
                } label: {
                    Text(editingItemID == nil ? "Simpan Pesanan" : "Perbarui Pesanan")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                        .background(canAddItem ? event.category.deepSurfaceGradient[1] : Color.gray.opacity(0.4))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .disabled(!canAddItem)
            }
            .padding(20)
            .navigationTitle(editingItemID == nil ? "Tambah Pesanan" : "Edit Pesanan")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Batal") { showAddItemSheet = false }
                }
            }
        }
    }

    private var fullQRISViewer: some View {
        NavigationStack {
            VStack(spacing: 16) {
                if let data = event.qrisImageData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .padding()
                }
                if !event.paymentNote.isEmpty {
                    Text(event.paymentNote)
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
            }
            .navigationTitle("QRIS / Barcode")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Tutup") { showFullQRIS = false }
                }
            }
        }
    }

    private var canAddItem: Bool {
        !newItemName.trimmingCharacters(in: .whitespaces).isEmpty &&
        (Double(newItemPrice) ?? 0) > 0 &&
        !selectedPayers.isEmpty
    }

    private func addPerson() {
        let trimmed = newPersonName.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        triggerHaptic(.light)
        withAnimation(.spring(response: 0.35, dampingFraction: 0.78)) {
            let newPerson = Person(name: trimmed)
            event.people.append(newPerson)
            selectedPayers.insert(newPerson.id)
            newPersonName = ""
        }
    }

    private func removePerson(_ person: Person) {
        triggerHaptic(.light)
        withAnimation(.spring(response: 0.35, dampingFraction: 0.78)) {
            event.people.removeAll { $0.id == person.id }
            selectedPayers.remove(person.id)
            expandedPersonIDs.remove(person.id)
            for idx in event.items.indices {
                event.items[idx].assignedPersonIDs.remove(person.id)
            }
        }
    }

    private func startEditing(_ item: BillItem) {
        editingItemID = item.id
        newItemName = item.name
        newItemPrice = "\(Int(item.price))"
        newItemQty = max(1, item.quantity)
        selectedPayers = item.assignedPersonIDs
        showAddItemSheet = true
    }

    private func saveItem() {
        let trimmed = newItemName.trimmingCharacters(in: .whitespaces)
        guard let price = Double(newItemPrice), price > 0, !trimmed.isEmpty, !selectedPayers.isEmpty else { return }
        triggerHaptic(.medium)
        withAnimation(.spring(response: 0.38, dampingFraction: 0.78)) {
            if let editID = editingItemID, let idx = event.items.firstIndex(where: { $0.id == editID }) {
                event.items[idx].name = trimmed
                event.items[idx].price = price
                event.items[idx].quantity = newItemQty
                event.items[idx].assignedPersonIDs = selectedPayers
            } else {
                event.items.insert(
                    BillItem(name: trimmed, price: price, quantity: newItemQty, assignedPersonIDs: selectedPayers),
                    at: 0
                )
            }
            editingItemID = nil
            newItemName = ""
            newItemPrice = ""
            newItemQty = 1
        }
    }

    private func payerNames(for item: BillItem) -> String {
        let names = event.people.filter { item.assignedPersonIDs.contains($0.id) }.map { $0.name }
        if names.count == event.people.count && !event.people.isEmpty {
            return "Dibagi rata (\(names.count) orang)"
        }
        return names.isEmpty ? "Belum ada orang" : names.joined(separator: ", ")
    }

    private func shareEventCode() {
        guard let data = try? JSONEncoder().encode(event) else { return }
        let code = data.base64EncodedString()
        UIPasteboard.general.string = code
        showToast("Kode event disalin! Tempel di WA/teman.")
    }

    private func openWhatsAppToAdmin(for person: Person) {
        let total = formatRupiah(event.grandTotalFor(person: person))
        var msg = "Halo Admin \(event.adminName), saya *\(person.name)* sudah transfer patungan untuk *\(event.title)* sebesar *\(total)*."
        if !person.transferNote.isEmpty {
            msg += "\nCatatan: \(person.transferNote)"
        }
        msg += "\n(Bukti transfer terlampir di chat ini)"
        let phone = event.formattedAdminWhatsApp
        let baseURL = phone.isEmpty ? "https://wa.me/?text=" : "https://wa.me/\(phone)?text="
        if let encoded = msg.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
           let url = URL(string: baseURL + encoded) {
            UIApplication.shared.open(url)
        } else {
            UIPasteboard.general.string = msg
            showToast("Pesan konfirmasi disalin!")
        }
    }

    private func copySummaryToClipboard() {
        var text = "Patungin - \(event.title)\n"
        text += "Admin: \(event.adminName)\(event.adminPhone.isEmpty ? "" : " (\(event.adminPhone))")\n"
        if !event.paymentNote.isEmpty {
            text += "Info Bayar: \(event.paymentNote)\n"
        }
        text += "Total Tagihan: \(formatRupiah(event.grandTotal))\n"
        text += "Sudah Terkumpul: \(formatRupiah(event.collectedAmount))\n"
        text += "Sisa Belum Bayar: \(formatRupiah(event.remainingAmount))\n"
        text += "----------------------------\n"
        for person in event.people {
            let status = person.isPaid ? "[LUNAS]" : (person.hasProof ? "[BUKTI TF]" : "[BELUM]")
            text += "\n\(person.name) \(status): \(formatRupiah(event.grandTotalFor(person: person)))\n"
        }
        UIPasteboard.general.string = text
        showToast("Ringkasan tagihan disalin!")
    }

    private func showToast(_ text: String) {
        triggerHaptic(.medium)
        toastText = text
        withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
            showCopiedToast = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.2) {
            withAnimation(.easeOut(duration: 0.3)) {
                showCopiedToast = false
            }
        }
    }
}

#Preview {
    ContentView()
}
