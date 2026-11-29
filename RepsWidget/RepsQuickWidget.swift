//
//  RepsQuickWidget.swift
//  RepsWidget
//
//  A minimal Home Screen widget. The small size shows the Reps mark and name;
//  the medium size also lists up to three routines on the right (read from the
//  shared App Group the app publishes to). Tapping a routine opens it, tapping
//  anywhere else opens the app.
//

import WidgetKit
import SwiftUI

// MARK: - Shared storage

private enum Shared {
    static let appGroup = "group.levo-studio.reps-lift-tracker"
    static let key = "routineNames"

    static func routineNames() -> [String] {
        UserDefaults(suiteName: appGroup)?.stringArray(forKey: key) ?? []
    }
}

// MARK: - Timeline

private struct RepsEntry: TimelineEntry {
    let date: Date
    let routines: [String]
}

private struct RepsProvider: TimelineProvider {
    func placeholder(in context: Context) -> RepsEntry {
        RepsEntry(date: .now, routines: ["Monday — Push", "Wednesday — Pull", "Friday — Legs"])
    }

    func getSnapshot(in context: Context, completion: @escaping (RepsEntry) -> Void) {
        completion(RepsEntry(date: .now, routines: Shared.routineNames()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<RepsEntry>) -> Void) {
        completion(Timeline(entries: [RepsEntry(date: .now, routines: Shared.routineNames())], policy: .never))
    }
}

// MARK: - Color helper

private extension Color {
    init(hex: UInt32) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8) & 0xFF) / 255.0
        let b = Double(hex & 0xFF) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: 1.0)
    }
}

private enum Palette {
    static let background = Color(hex: 0x141416)
    static let primary = Color.white
    static let secondary = Color(hex: 0x8E8E93)
    static let accent = Color(hex: 0x2EE59D)
    static let divider = Color.white.opacity(0.0824)
}

// MARK: - Views

/// The accent diagonal bar from the app icon.
private struct Mark: View {
    var height: CGFloat = 30
    var body: some View {
        Capsule()
            .fill(Palette.accent)
            .frame(width: height * 0.4, height: height)
            .rotationEffect(.degrees(20))
    }
}

private struct BrandingColumn: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Mark()
            Spacer(minLength: 8)
            Text("Reps")
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(Palette.primary)
        }
    }
}

private struct RepsQuickWidgetView: View {
    @Environment(\.widgetFamily) private var family
    let routines: [String]

    var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .containerBackground(for: .widget) { Palette.background }
    }

    @ViewBuilder
    private var content: some View {
        if family == .systemMedium {
            HStack(alignment: .top, spacing: 16) {
                BrandingColumn()
                    .frame(width: 84, alignment: .leading)
                routineList
            }
        } else {
            BrandingColumn()
        }
    }

    /// Up to three routines, each a divider-separated row (like the app's list)
    /// that deep-links into that routine when tapped.
    private var routineList: some View {
        VStack(alignment: .leading, spacing: 0) {
            if routines.isEmpty {
                Text("Open Reps to add routines")
                    .font(.system(size: 14))
                    .foregroundStyle(Palette.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            } else {
                ForEach(Array(routines.prefix(3).enumerated()), id: \.offset) { _, name in
                    Link(destination: Self.routineURL(name)) {
                        VStack(alignment: .leading, spacing: 0) {
                            Text(name)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(Palette.primary)
                                .lineLimit(1)
                                .truncationMode(.tail)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.vertical, 10)
                            Divider().overlay(Palette.divider)
                        }
                    }
                }
            }
            Spacer(minLength: 0)
        }
    }

    /// Deep link for a routine — handled by the app's `onOpenURL`. Widget links
    /// reach the owning app without a registered URL scheme.
    static func routineURL(_ name: String) -> URL {
        var components = URLComponents()
        components.scheme = "reps"
        components.host = "routine"
        components.queryItems = [URLQueryItem(name: "name", value: name)]
        return components.url ?? URL(string: "reps://routine")!
    }
}

// MARK: - Widget

/// A Home Screen widget that opens Reps; the medium size also lists routines.
struct RepsQuickWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "RepsQuickWidget", provider: RepsProvider()) { entry in
            RepsQuickWidgetView(routines: entry.routines)
        }
        .configurationDisplayName("Reps")
        .description("Open Reps and see your routines.")
        // Small = just the mark; medium = the routine list.
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
