%{
#include <stdio.h>
#include <math.h>

void print_all_formats(int n);
int yylex();
void yyerror(const char *s);
%}

%union {
    double dval;
}

%token <dval> NUMBER
%token SEN COS
%type <dval> expr

%left '+' '-'
%left '*' '/'
%right '^'

%%
input:
      expr { print_all_formats((int)$1); }
    ;

expr:
      expr '+' expr { $$ = $1 + $3; }
    | expr '-' expr { $$ = $1 - $3; }
    | expr '*' expr { $$ = $1 * $3; }
    | expr '/' expr { $$ = $1 / $3; }
    | expr '^' expr { $$ = pow($1, $3); }
    | SEN '(' expr ')' { $$ = sin($3); }
    | COS '(' expr ')' { $$ = cos($3); }
    | '(' expr ')' { $$ = $2; }
    | NUMBER { $$ = $1; }
    ;
%%
void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

/* Conversión a romano */
void to_roman(int n) {
    struct { int val; char *sym; } romans[] = {
        {1000,"M"},{900,"CM"},{500,"D"},{400,"CD"},
        {100,"C"},{90,"XC"},{50,"L"},{40,"XL"},
        {10,"X"},{9,"IX"},{5,"V"},{4,"IV"},{1,"I"}
    };
    for (int i = 0; i < 13; i++) {
        while (n >= romans[i].val) {
            printf("%s", romans[i].sym);
            n -= romans[i].val;
        }
    }
}

void print_all_formats(int n) {
    printf("\nResultado:\n");
    printf("Decimal: %d d\n", n);
    printf("Binario: ");
    for (int i = 31; i >= 0; i--)
        if ((n >> i) & 1) { 
            for (; i >= 0; i--) printf("%d", (n >> i) & 1);
            break;
        }
    printf(" b\n");

    printf("Octal: %o o\n", n);
    printf("Hexadecimal: %X h\n", n);
    printf("Romano: ");
    to_roman(n);
    printf(" r\n");
}

int main() {
    printf("Calculadora (ej: 5d + Ah + 01b)\n ctrl+d ");
    yyparse();
    return 0;
}
