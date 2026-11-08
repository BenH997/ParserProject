grammar PoPLGrammar;

start: 
    statment+
    EOF
;

statment:
    ID evaluation expression
;

ID:
    [a-zA-Z_] [a-zA-Z_0-9]*
;

evaluation:
    '='
    | '+='
    | '-='
    | '*='
    | '/='
;


expression:
    NUMBER
    | ID
    | BOOLEAN
    | expression '*' expression
    | expression '/' expression
    | expression '+' expression
    | expression '-' expression
    | expression '%' expression
    | '(' expression ')'
;

NUMBER:
    '-'? [0-9]+ ('.' [0-9]+)?
;

BOOLEAN:
    'True'
    | 'False'
;

WS:     //whitespace
    [ \t\r\n]+ -> skip
;