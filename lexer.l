%{
#include <stdio.h>
#include <stdlib.h>

FILE *out;
%}

%option noyywrap

%%

"entero"                { fprintf(out, "PALABRA RESERVADA: entero\n"); }
"float"                 { fprintf(out, "PALABRA RESERVADA: float\n"); }
"if"                    { fprintf(out, "PALABRA RESERVADA: if\n"); }
"else"                  { fprintf(out, "PALABRA RESERVADA: else\n"); }

[0-9]+                  { fprintf(out, "NUMERO: %s\n", yytext); }
[a-zA-Z_][a-zA-Z0-9_]*  { fprintf(out, "IDENTIFICADOR: %s\n", yytext); }

"="                     { fprintf(out, "SIMBOLO: =\n"); }
";"                     { fprintf(out, "SIMBOLO: ;\n"); }
"+"                     { fprintf(out, "SIMBOLO: +\n"); }
"-"                     { fprintf(out, "SIMBOLO: -\n"); }
"*"                     { fprintf(out, "SIMBOLO: *\n"); }
"/"                     { fprintf(out, "SIMBOLO: /\n"); }

[ \t\n]+                { /* ignorar espacios */ }

.                       { fprintf(out, "SIMBOLO DESCONOCIDO: %s\n", yytext); }

%%

int main() {
    FILE *in = fopen("entrada.txt", "r");
    out = fopen("salida.txt", "w");

    if (!in || !out) {
        return 1;
    }

    yyin = in;   // 🔥 CLAVE: evita que se quede esperando teclado
    yylex();

    fclose(in);
    fclose(out);
    return 0;
}
