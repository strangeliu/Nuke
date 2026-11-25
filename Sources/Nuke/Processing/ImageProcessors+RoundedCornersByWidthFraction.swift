import Foundation

extension ImageProcessing where Self == ImageProcessors.RoundedCornersByWidthFraction {
    public static func roundedCorners(widthFraction: CGFloat, border: ImageProcessingOptions.Border? = nil) -> ImageProcessors.RoundedCornersByWidthFraction {
        ImageProcessors.RoundedCornersByWidthFraction(widthFraction: widthFraction, border: border)
    }
}

extension ImageProcessors {
    /// Rounds the corners of an image to a radius proportional to its width.
    ///
    /// - important: In order for the corners to be displayed correctly, the image must exactly match the size
    /// of the image view in which it will be displayed. See ``ImageProcessors/Resize`` for more info.
    public struct RoundedCornersByWidthFraction: ImageProcessing, Hashable, CustomStringConvertible {
        private let widthFraction: CGFloat
        private let style: RoundedCorners.Style
        private let border: ImageProcessingOptions.Border?

        /// Initializes the processor with the given fraction of the image width.
        ///
        /// - parameters:
        ///   - widthFraction: Corner radius as a fraction of the processed image width.
        ///   - style: Corner curve. Continuous by default.
        ///   - border: An optional border drawn around the image.
        public init(widthFraction: CGFloat, style: RoundedCorners.Style = .continuous, border: ImageProcessingOptions.Border? = nil) {
            self.widthFraction = widthFraction
            self.style = style
            self.border = border
        }

        public func process(_ image: PlatformImage) -> PlatformImage? {
            RoundedCorners(radius: ceil(image.size.width * widthFraction), unit: .pixels, style: style, border: border).process(image)
        }

        public var identifier: String {
            let suffix = border.map { ",border=\($0)" }
            return "com.github.kean/nuke/rounded_corners_by_width_fraction?width_fraction=\(widthFraction)&style=\(style.rawValue)" + (suffix ?? "")
        }

        public var description: String {
            "RoundedCornersByWidthFraction(widthFraction: \(widthFraction) pixels, style: \(style.rawValue), border: \(border?.description ?? "nil"))"
        }
    }
}
