%{
#include<stdio.h>
#include<stdlib.h>

int a,b;
char op;
%}

%%
[0-9]+      {
                if(a==0)
                    a=atoi(yytext);
                else
                    b=atoi(yytext);
            }

[+\-*/]     { op=yytext[0]; }

\n          {
                switch(op)
                {
                    case '+': printf("Result = %d\n",a+b); break;
                    case '-': printf("Result = %d\n",a-b); break;
                    case '*': printf("Result = %d\n",a*b); break;
                    case '/': printf("Result = %d\n",a/b); break;
                }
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
    printf("Enter Expression:\n");
    yylex();
    return 0;
}