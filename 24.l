%{
int count=0;
FILE *fp;
%}

%%
"//".*              { count++; }

"/*"([^*]|\n|(\*+([^*/]|\n)))*"*/"
                    { count++; }

.|\n                { fprintf(fp,"%s",yytext); }
%%

int yywrap()
{
    return 1;
}

int main()
{
    fp=fopen("output.c","w");
    yyin=fopen("input.c","r");

    yylex();

    printf("Comments = %d\n",count);

    fclose(fp);
    return 0;
}