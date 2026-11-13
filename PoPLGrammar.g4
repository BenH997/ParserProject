grammar PoPLGrammar;

start: 
    statment+
    EOF
;

statment:
    ID EVALUATION expression
;

expression:
    NUMBER
    | ID
    | BOOLEAN
    | STRING
    | CHARACTER
    | expression OPERATOR expression
    | '(' expression ')'
    | '[' listItem ']'
    | '[]'
;


listItem:
    listItem ',' listItem
    | NUMBER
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

// whitespace
WS:
    [ \t\r\n]+ -> skip
;
