%{
#include "y.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%%
[ \t\n]+           ;

"sen"              return SEN;
"cos"              return COS;

[0-9]+d            { yylval.dval = strtol(yytext, NULL, 10); return NUMBER; }
[01]+b             { yylval.dval = strtol(yytext, NULL, 2); return NUMBER; }
[0-7]+o            { yylval.dval = strtol(yytext, NULL, 8); return NUMBER; }
[0-9A-Fa-f]+h      { yylval.dval = strtol(yytext, NULL, 16); return NUMBER; }

[IVXLCDM]+r        {
                    int val = 0, prev = 0;
                    for (int i = strlen(yytext)-2; i >= 0; i--) {
                        int cur;
                        switch (yytext[i]) {
                            case 'I': cur = 1; break;
                            case 'V': cur = 5; break;
                            case 'X': cur = 10; break;
                            case 'L': cur = 50; break;
                            case 'C': cur = 100; break;
                            case 'D': cur = 500; break;
                            case 'M': cur = 1000; break;
                            default: cur = 0;
                        }
                        if (cur < prev) val -= cur;
                        else val += cur;
                        prev = cur;
                    }
                    yylval.dval = val;
                    return NUMBER;
                  }

"+"                return '+';
"-"                return '-';
"*"                return '*';
"/"                return '/';
"^"                return '^';
"("                return '(';
")"                return ')';

.                  { printf("Caracter inválido: %s\n", yytext); }

%%
