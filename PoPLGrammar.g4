grammar PoPLGrammar;

start: 
    statement+
    EOF
;

statement:
    ID EVALUATION expression '\n'
    | ifStatement
    | whileLoop
    | '\n'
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
    'if' condition ':\n' ('\t' statement)+ ('elif' condition ':\n' suite)* ('else:\n' suite)?
;

suite: ('\t' statement)+
;

whileLoop:
    'while' condition ':\n' ('\t' statement)+ 
;

condition:
    condition 'and' condition
    | condition 'or' condition
    | item (COMPARATOR item)?
    | '(' condition ')'
    | 'not' condition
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

// skip comments
LINE_COMMENT:
    '#' .*? '\n' -> skip
;

MULTI_LINE:
    '\'\'\'' .*? '\'\'\'' -> skip
;

// whitespace
WS:
    [ \r]+ -> skip
;
