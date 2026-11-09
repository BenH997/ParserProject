from antlr4 import *
from PoPLGrammarLexer import PoPLGrammarLexer
from PoPLGrammarParser import PoPLGrammarParser

# Run grammar against a test file
def getParserTree(testCodeFileName):
    input = FileStream(testCodeFileName)

    lexer = PoPLGrammarLexer(input)
    tokens = CommonTokenStream(lexer)
    parser = PoPLGrammarParser(tokens)
    tree = parser.start()

    return parser, tree

def main():
    parser, tree = getParserTree("project_deliverable_1.py")

    with open("stringTree.txt", "w") as f:
        f.write(tree.toStringTree())

main()