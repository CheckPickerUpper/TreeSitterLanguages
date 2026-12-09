import Foundation

public enum Query {
    /// Optional folding rules; languages without a suitable source return nil.
    public static var foldsFileURL: URL? {
        return Bundle.module.url(forResource: "folds", withExtension: "scm")
    }

    public static var highlightsFileURL: URL? {
        return Bundle.module.url(forResource: "highlights", withExtension: "scm")
    }

    public static var injectionsFileURL: URL? {
        return Bundle.module.url(forResource: "injections", withExtension: "scm")
    }
}
