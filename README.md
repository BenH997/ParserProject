# PoPL1

### My Understanding of the Assignment:
Youre building a program that takes a source file containing Python-like code and determines whether that code follows the grammar rules we make
*JUST TO CHECK THE STATMENTS ARE VALID*

## Reloading the ANTLR Lexer's and Generating Lexer and Parser files
```
antlr4 -Dlanguage=Python3 PoPLGrammar.g4
```

# NOTES TO TEAM:
- I could not for the life of me figure out how to get the Expression to not throw this error
`error(119): PoPLGrammar.g4::: The following sets of rules are mutually left-recursive [Expression]`
    - Fixed: Had to do with naming conventions, Expression, as well as Statement and Evaluation, were being read as lexer rules and not parser rules because they were capitalized
- Added WS rule to skip whitespace between tokens rather than count is as an error
- Filled in some more grammar rules for evaluation and expression
- I didn't how how to add lists or anything
- I don't know what to do with the actual python code thats running this parser
    - I used Antlr Lab to test the grammar. I copied the grammar into the Parser tab, top right, and removed everything from the Lexer tab, next to Parser tab, then I pasted everything from the python file into the input, or just parts at a time. This is also where we can get our parse tree.
    - IMPORTANT: Next to the run button there is a start rule, change it to our grammar's start rule: start. This might be obvious but it took me an annoying amount of time to realize this
    - IMPORTANT: Use HTTP not HTTPS in the URL, http://lab.antlr.org/
