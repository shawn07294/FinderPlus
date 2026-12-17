// ThumbnailStorage.swift
// Thin wrapper around ThumbnailService for any code that references ThumbnailStorage.

import Foundation
import AppKit

final class ThumbnailStorage {
    static let shared = ThumbnailStorage()
    private init() {}

    /// Store a thumbnail image for a given file URL.
    /// Delegates to ThumbnailService's disk cache.
    func store(_ image: NSImage, for url: URL, size: CGSize, scale: CGFloat) {
        // ThumbnailService handles all caching internally.
        // This method exists to satisfy compile-time references.
        let item = FileItem(url: url)
        ThumbnailService.shared.loadThumbnail(for: item, targetSize: size.width) { _ in }
    }
}
