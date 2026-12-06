grammar PoPLGrammar;

start: 
    statement+
    EOF
;

statement:
    ID EVALUATION expression NEWLINE*
    | ifStatement
    | whileLoop
    | forLoop
    | NEWLINE
;

expression:
    item
    | expression OPERATOR expression
    | '(' expression ')'
    | '[' listItem ']'
    | '[]'
;

listItem:
    listItem ',' listItem
    | item
;

ifStatement:
    'if' condition ':' NEWLINE suite ('elif' condition ':' NEWLINE suite)* ('else' ':' NEWLINE suite)?
;

suite: 
    (TAB+ statement)+ TAB*
;

whileLoop:
    'while' condition ':' NEWLINE suite
;

forLoop:
    'for' ID 'in' expression ':' NEWLINE suite
;

condition:
    condition 'and' condition
    | condition 'or' condition
    | item (COMPARATOR item)?
    | '(' condition ')'
    | 'not' condition
    | item 'in' expression
;

item:
    NUMBER
    | ID ('(' argumentList? ')')?
    | BOOLEAN
    | STRING
    | CHARACTER
;

argumentList:
    expression (',' expression)*
;

BOOLEAN:
    'True'
    | 'False'
;

NUMBER:
    '-'? [0-9]+ ('.' [0-9]+)?
;

ID:
    [a-zA-Z_] [a-zA-Z_0-9]*
;

STRING:
    '"'.*?'"'
;

CHARACTER:
    '\''.'\''
;

EVALUATION:
    '='
    | '+='
    | '-='
    | '*='
    | '/='
;

OPERATOR:
    '*'
    | '/'
    | '+'
    | '-'
    | '%'
;

COMPARATOR:
    '=='
    | '<'
    | '>'
    | '<='
    | '>='
    | '!='
;

LINE_COMMENT:
    '#' ~[\r\n]* -> skip
;

MULTI_LINE:
    '\'\'\'' .*? '\'\'\'' -> skip
;

NEWLINE:
    '\r'? '\n'
;

TAB:
    '\t'
;

// whitespace
WS:
    [ ]+ -> skip
;
