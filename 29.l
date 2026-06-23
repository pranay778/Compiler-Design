%{
#include<stdio.h>
%}

%%
int|float|char|double
        { printf("Keyword : %s\n",yytext); }

[a-zA-Z_][a-zA-Z0-9_]*
        { printf("Identifier : %s\n",yytext); }

[0-9]+
        { printf("Number : %s\n",yytext); }

[+\-*/=]
        { printf("Operator : %s\n",yytext); }

[(){};,]
        { printf("Separator : %s\n",yytext); }

[ \t\n]+ ;

.       ;
%%

int yywrap()
{
    return 1;
}

int main()
{
    yyin=fopen("sample.c","r");
    yylex();
    return 0;
}