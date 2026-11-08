grammar PoPLGrammar;

start: 
    statment+
    EOF
;

statment:
    ID EVALUATION expression
    | ID EVALUATION list
;

expression:
    NUMBER
    | ID
    | BOOLEAN
    | STRING
    | CHARACTER
    | expression OPERATOR expression
    | '(' expression ')'
;

list:
    '[' listItem ']'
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

WS:     //whitespace
    [ \t\r\n]+ -> skip
;