# Neovim, vim.pack, and Tree-sitter


[TJ DeVries: tree-sitter explained](https://www.youtube.com/watch?v=09-9LltqWLY)


Treesitter is not an LSP. LSPs understand code semantics at the project level.


Treesitter is a parser generator. The parsers it generates are then used by the application using Treesitter.
It's an incremental parser, which means it can gracefully handle errors in a file's code.


Treesitter can also be used to generate an AST for a file. It can then be used to query that AST.


[TJ DeVries: Treesitter Basics and Installation](https://www.youtube.com/watch?v=MpnjYb-t12A)



