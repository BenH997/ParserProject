grammar PoPLGrammar;

start: 
    statement+
    EOF
;

statement:
    ID EVALUATION expression
    | if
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

if:
    'if' condition ':' ('\t' statement)+ ('elif' condition ':' ('\t' statement)+)* ('else:' ('\t' statement)+)?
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

// whitespace
WS:
    [ \r\n]+ -> skip
;
