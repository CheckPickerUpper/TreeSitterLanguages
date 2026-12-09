import Runestone
import TreeSitterINI
import TreeSitterINIQueries

public extension TreeSitterLanguage {
    static var ini: TreeSitterLanguage {
        let foldsQuery = TreeSitterINIQueries.Query.foldsFileURL.flatMap(TreeSitterLanguage.Query.init(contentsOf:))
        let highlightsQuery = TreeSitterINIQueries.Query.highlightsFileURL.flatMap(TreeSitterLanguage.Query.init(contentsOf:))
        return TreeSitterLanguage(tree_sitter_ini(), highlightsQuery: highlightsQuery, foldsQuery: foldsQuery)
    }
}
