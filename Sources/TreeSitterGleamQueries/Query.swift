import Foundation

public enum Query {
    public static var highlightsFileURL: URL? {
        return Bundle.module.url(forResource: "highlights", withExtension: "scm")
    }

    public static var injectionsFileURL: URL? {
        return Bundle.module.url(forResource: "injections", withExtension: "scm")
    }
}
