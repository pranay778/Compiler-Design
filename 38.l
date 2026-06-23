%{
#include<stdio.h>
int max=0;
%}

%%
[a-zA-Z]+
{
    if(yyleng > max)
        max = yyleng;
}

\n
{
    printf("Longest Word Length = %d\n",max);
}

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