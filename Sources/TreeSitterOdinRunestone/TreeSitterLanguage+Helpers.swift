import Runestone
import TreeSitterOdin
import TreeSitterOdinQueries

public extension TreeSitterLanguage {
    static var odin: TreeSitterLanguage {
        let foldsQuery = TreeSitterOdinQueries.Query.foldsFileURL.flatMap(TreeSitterLanguage.Query.init(contentsOf:))
        let highlightsQuery = TreeSitterOdinQueries.Query.highlightsFileURL.flatMap(TreeSitterLanguage.Query.init(contentsOf:))
        let injectionsQuery = TreeSitterOdinQueries.Query.injectionsFileURL.flatMap(TreeSitterLanguage.Query.init(contentsOf:))
        return TreeSitterLanguage(tree_sitter_odin(), highlightsQuery: highlightsQuery, injectionsQuery: injectionsQuery, foldsQuery: foldsQuery)
    }
}
