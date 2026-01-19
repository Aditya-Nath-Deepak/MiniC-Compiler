%{
#include "parser.tab.h" // This connects Flex to Bison
%}

%%
"int"       { return INT; }    /* Found the word 'int' */
"if"        { return IF; }     /* Found the word 'if' */
"else"      { return ELSE; }   /* Found the word 'else' */
[0-9]+      { return NUMBER; } /* Found a digit */
[a-zA-Z]+   { return ID; }     /* Found a variable name */
[ \t\n]     ;                  /* Skip spaces and tabs */
.           { return yytext[0]; } /* Return symbols like ';' or '=' */
%%

int yywrap() { return 1; }