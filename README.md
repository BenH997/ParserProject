# PoPL1

### My Understanding of the Assignment:
Youre building a program that takes a source file containing Python-like code and determines whether that code follows the grammar rules we make
*JUST TO CHECK THE STATMENTS ARE VALID*

## Reloading the ANTLR Lexer's and Generating Lexer and Parser files
```
antlr4 -Dlanguage=Python3 PoPLGrammar.g4
```

# NOTES TO TEAM:
- I don't know what to do with the actual python code thats running this parser
    - I used Antlr Lab to test the grammar. I copied the grammar into the Parser tab, top right, and removed everything from the Lexer tab, next to Parser tab, then I pasted everything from the python file into the input, or just parts at a time. This is also where we can get our parse tree.
    - IMPORTANT: Next to the run button there is a start rule, change it to our grammar's start rule: start. This might be obvious but it took me an annoying amount of time to realize this
    - IMPORTANT: Use HTTP not HTTPS in the URL, http://lab.antlr.org/
- The whitespace skip no longer includes tabs as they were needed for if scopes
- If and else are done, still need elif and support for "(not flag)"
