%{
#include <stdio.h>
#include <iostream>
#include <string>
#include <vector>
using namespace std;

void yyerror(const char *s);
int yylex();

struct Node {
    virtual ~Node() {}
};

struct ExprNode : Node {
    string name;
    ExprNode(string n) : name(n) {}
};

struct VarDeclNode : Node {
    string id;
    VarDeclNode(string i) : id(i) {}
};

struct IfNode : Node {
    Node *condition;
    Node *then_part;
    Node *else_part;
    IfNode(Node* c, Node* t, Node* e = nullptr) 
        : condition(c), then_part(t), else_part(e) {}
};
%}

%union {
    char* sval;
    struct Node* nval;
}

%token <sval> ID
%token INT IF ELSE NUMBER
%type <nval> statement expression

%nonassoc LOWER_THAN_ELSE
%nonassoc ELSE

%%

program: 
    | program statement
    ;

statement:
    INT ID ';' { 
        $$ = new VarDeclNode($2);
        printf("Pass 1: AST Node for Variable Declaration created.\n"); 
    }
    | IF '(' expression ')' statement %prec LOWER_THAN_ELSE { 
        $$ = new IfNode($3, $5);
        printf("Pass 1: AST Node for IF statement created.\n"); 
    }
    | IF '(' expression ')' statement ELSE statement { 
        $$ = new IfNode($3, $5, $7);
        printf("Pass 1: AST Node for IF-ELSE statement created.\n"); 
    }
    ;

expression:
    ID { $$ = new ExprNode($1); }
    ;

%%

void yyerror(const char *s) { fprintf(stderr, "Error: %s\n", s); }
int main() { 
    printf("Mini-C Compiler Starting...\n"); 
    yyparse(); 
    return 0; 
}