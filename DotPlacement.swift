import Foundation

enum DotPlacement {
    static func prepare(_ defaults: UserDefaults) {
        guard !defaults.bool(forKey: "didRepairDotPosition") else { return }
        let position = "NSStatusItem Preferred Position dot"
        // Earlier releases seeded zero. Let AppKit choose an available slot.
        if (defaults.object(forKey: position) as? NSNumber)?.doubleValue == 0 {
            defaults.removeObject(forKey: position)
        }
        if !defaults.bool(forKey: "dotPlaced") {
            defaults.removeObject(forKey: "NSStatusItem Visible dot")
        }
        defaults.set(true, forKey: "didRepairDotPosition")
    }
}
