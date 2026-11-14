grammar PoPLGrammar;

start: 
    statement+
    EOF
;

statement:
    ID EVALUATION expression
    | ifStatement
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
    'if' condition ':' suite ('elif' condition ':' suite)* ('else' ':' suite)?
;

suite: '\n' '\t' statement+
;


condition:
    condition 'and' condition
    | condition 'or' condition
    | item COMPARATOR item
    | '(' condition ')'
;

item:
    NUMBER
    | ID
    | BOOLEAN
    | STRING
    | CHARACTER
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

// whitespace
WS:
    [ \r\n]+ -> skip
;
