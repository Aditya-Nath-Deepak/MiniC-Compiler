%{
#include <stdio.h>
void yyerror(const char *s);
int yylex();
%}

%token INT IF ELSE NUMBER ID

/* THE OPTIMIZATION: Resolving the Dangling Else Problem */
/* We tell Bison: ELSE has higher priority than the 'IF without ELSE' */
%nonassoc LOWER_THAN_ELSE
%nonassoc ELSE

%%
/* This describes the '3-Pass' structure logic */
program: 
    | program statement
    ;

statement:
    INT ID ';'                      { printf("Pass 1: Found Variable Declaration\n"); }
    | IF '(' ID ')' statement %prec LOWER_THAN_ELSE { printf("Pass 1: Found IF statement\n"); }
    | IF '(' ID ')' statement ELSE statement        { printf("Pass 1: Found IF-ELSE statement\n"); }
    ;

%%

void yyerror(const char *s) { fprintf(stderr, "Error: %s\n", s); }
int main() { printf("Mini-C Compiler Starting...\n"); yyparse(); return 0; }