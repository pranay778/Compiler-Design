%{
#include<stdio.h>
%}

%%
[0-9]
        { printf("Digit\n"); }

.
        { printf("Not a Digit\n"); }
%%

int yywrap()
{
    return 1;
}

int main()
{
    yylex();
    return 0;
}