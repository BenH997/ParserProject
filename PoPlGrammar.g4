grammar PoPLGrammar;

start: 
    statment+
    EOF
;

statment:
    ID evaluation expression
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

WS:     //whitespace
    [ \t\r\n]+ -> skip
;