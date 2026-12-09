import Runestone
import TreeSitterKotlin
import TreeSitterKotlinQueries

public extension TreeSitterLanguage {
    static var kotlin: TreeSitterLanguage {
        let highlightsQuery = TreeSitterKotlinQueries.Query.highlightsFileURL.flatMap(TreeSitterLanguage.Query.init(contentsOf:))
        return TreeSitterLanguage(tree_sitter_kotlin(), highlightsQuery: highlightsQuery)
    }
}
