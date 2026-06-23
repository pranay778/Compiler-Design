%{
int macro=0, header=0;
%}

%%
"#define".*        { macro++; }
"#include".*       { header++; }

[0-9]+(\.[0-9]+)? { printf("Constant: %s\n",yytext); }

.|\n ;
%%

int yywrap()
{
    return 1;
}

int main()
{
    yyin=fopen("sample.c","r");
    yylex();

    printf("Macros = %d\n",macro);
    printf("Header Files = %d\n",header);

    return 0;
}