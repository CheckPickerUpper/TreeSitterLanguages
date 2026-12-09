import Runestone
import TreeSitterGleam
import TreeSitterGleamQueries

public extension TreeSitterLanguage {
    static var gleam: TreeSitterLanguage {
        let highlightsQuery = TreeSitterGleamQueries.Query.highlightsFileURL.flatMap(TreeSitterLanguage.Query.init(contentsOf:))
        let injectionsQuery = TreeSitterGleamQueries.Query.injectionsFileURL.flatMap(TreeSitterLanguage.Query.init(contentsOf:))
        return TreeSitterLanguage(tree_sitter_gleam(), highlightsQuery: highlightsQuery, injectionsQuery: injectionsQuery)
    }
}
