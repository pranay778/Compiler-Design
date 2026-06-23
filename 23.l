%{
int line=1;
%}

%%
^      { printf("%d ",line); }

\n     {
          line++;
          printf("\n");
       }

.      { printf("%s",yytext); }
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