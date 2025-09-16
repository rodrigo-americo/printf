# 🖨️ ft_printf – Reimplementação do printf

Este projeto implementa a função **ft_printf**, uma versão própria da função `printf` da libc.  
Ele permite formatar e imprimir strings, números, caracteres e ponteiros, respeitando flags, largura e precisão.

---

## 📦 Estrutura

### Função principal
- `ft_printf(const char *format, ...)`  
  → Analisa a string de formatação e imprime os valores passados como argumentos.

---

### ⚙️ Handles (tratadores de conversão)
- `ft_handle_format` → Identifica e encaminha o tipo de formatação.
- `ft_handle_precision` → Aplica precisão nos valores.
- `ft_handle_char` → Trata `%c`.
- `ft_handle_string` → Trata `%s`.
- `ft_handle_signed` → Trata `%d` e `%i`.
- `ft_handle_unsigned` → Trata `%u`.
- `ft_handle_hex` → Trata `%x` e `%X`.
- `ft_handle_pointer` → Trata `%p`.
- `ft_handle_percent` → Trata `%%`.

---

### 🔧 Utils
- `ft_strdup_safe` → Duplica string com proteção.
- `ft_apply_str_precision` → Aplica precisão em strings.
- `ft_apply_int_precision` → Aplica precisão em inteiros.
- `ft_apply_width` → Aplica largura e alinhamento.
- `ft_apply_sign_flag` → Aplica sinais `+` e ` `.
- `ft_apply_flags_hex` → Aplica prefixo `0x`/`0X` em hexadecimais.
- `ft_zero_pad` → Preenche com zeros valores numéricos.
- `ft_zero_pad_prefixed` → Zero padding preservando prefixos (`0x`, etc.).
- `ft_utoa_base` → Converte `unsigned long` em string com base customizada.
- `ft_strjoin_free` → Concatena strings liberando memória antiga.

---

### 🚩 Flags
Estrutura utilizada:
```c
typedef struct s_flags
{
    int minus;      // '-'
    int zero;       // '0'
    int plus;       // '+'
    int space;      // ' '
    int hash;       // '#'
    int width;      // largura
    int precision;  // precisão
    int dot;        // se '.' foi usado
}   t_flags;
```

Funções auxiliares:
- `ft_init_flags` → Inicializa a struct de flags.
- `ft_handle_flags` → Interpreta flags na string de formatação.
- `ft_is_flag` → Verifica se o caractere é uma flag válida.

---

### 📜 Funções mandatórias
- `ft_puthex` → Imprime número em hexadecimal.
- `ft_putpoint` → Imprime ponteiro (`%p`).
- `ft_putul_base` → Imprime `unsigned long` em base customizada.

---

## ⚙️ Como compilar

```sh
make            # Compila libftprintf.a
make clean      # Remove objetos
make fclean     # Remove objetos e libftprintf.a
make re         # Recompila tudo
```

Inclua no seu projeto:

```c
#include "ft_printf.h"
```

E compile com:

```sh
cc main.c -L. -lftprintf -o main
```

---

## ✅ Normas

- Compatível com a **Norma 42**.  
- Funções próprias prefixadas com `ft_`.  
- Livre de leaks e comportamentos indefinidos.  

---

## 🧪 Testes

Sugestão: use testers da comunidade como:
- [printfTester](https://github.com/Tripouille/printfTester)  
---

## 👨‍💻 Autor
Implementado por **[Seu Nome]** como parte do projeto **ft_printf** da 42.