grammar PoPlGrammar;

start: 
    start 
    | start + start
    | start * start
    | (start) 
    | start
    EOF
;

E:
    q 'a' q 'a' q
    ;

q: 
    'b'*
    |
    ;
