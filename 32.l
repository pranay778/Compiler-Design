%{
#include<stdio.h>
int pos=0, neg=0;
%}

%%
[-][0-9]+     { neg++; }
[+]?([0-9]+)  { pos++; }

\n {
     printf("Positive Numbers = %d\n", pos);
     printf("Negative Numbers = %d\n", neg);
   }

[ \t]+ ;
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