%{
#include<stdio.h>
int count=0;
%}

%%
compiler      { count++; }

[a-zA-Z]+     ;

\n            { printf("Frequency = %d\n",count); }

. ;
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