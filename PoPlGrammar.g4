grammar PoPLGrammar;

start: 
    Statment+
    EOF
;

Statment:
    ID Evaluation Expression
;

ID:
    [a-zA-Z_] [a-zA-Z_0-9]*
;

Evaluation:
    '='
    | '+='
    | '-='
;


Expression: 
    NUMBER
    | ID
    | BOOLEAN

    //| Expression '*' Expression
    //| Expression '/' Expression
    //| (Expression)
;

NUMBER:
    '-'? [0-9]+ ('.' [0-9+])?
;

BOOLEAN:
    'True'
    | 'False'
;

