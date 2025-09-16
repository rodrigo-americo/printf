NAME := libftprintf.a

# Diretórios
SRC_MANDATORY_DIR := src/mandatory
SRC_BONUS_DIR     := src/bonus
OBJ_MANDATORY_DIR := obj/mandatory
OBJ_BONUS_DIR     := obj/bonus
INCLUDE_DIR       := include
LIBFT_DIR         := libft
LIBFT_A           := $(LIBFT_DIR)/libft.a

# Compilador e flags
CC      := cc
CFLAGS  := -Wall -Wextra -Werror -I$(INCLUDE_DIR) -I$(LIBFT_DIR)

# Fontes obrigatórios completos (para 'all')
SRC_MANDATORY := \
	$(SRC_MANDATORY_DIR)/ft_printf.c \
	$(SRC_MANDATORY_DIR)/ft_handle_format.c \
	$(SRC_MANDATORY_DIR)/ft_handle_string.c \
	$(SRC_MANDATORY_DIR)/ft_puthex.c \
	$(SRC_MANDATORY_DIR)/ft_putpoint.c \
	$(SRC_MANDATORY_DIR)/ft_putul_base.c

# Fontes mandatórios para o 'bonus' (omitindo ft_printf.c e ft_handle_string.c)
SRC_MANDATORY_BONUS := \
	$(SRC_MANDATORY_DIR)/ft_handle_format.c \
	$(SRC_MANDATORY_DIR)/ft_puthex.c \
	$(SRC_MANDATORY_DIR)/ft_putpoint.c \
	$(SRC_MANDATORY_DIR)/ft_putul_base.c

# Fontes de bônus
SRC_BONUS := \
	$(SRC_BONUS_DIR)/ft_zero_pad_prefixed_bonus.c \
	$(SRC_BONUS_DIR)/ft_is_flag_bonus.c \
	$(SRC_BONUS_DIR)/ft_apply_sign_flag_bonus.c \
	$(SRC_BONUS_DIR)/ft_apply_flags_hex_bonus.c \
	$(SRC_BONUS_DIR)/ft_apply_str_precision_bonus.c \
	$(SRC_BONUS_DIR)/ft_utoa_base_bonus.c \
	$(SRC_BONUS_DIR)/ft_handle_signed_bonus.c \
	$(SRC_BONUS_DIR)/ft_handle_unsigned_bonus.c \
	$(SRC_BONUS_DIR)/ft_handle_hex_bonus.c \
	$(SRC_BONUS_DIR)/ft_handle_flags_bonus.c \
	$(SRC_BONUS_DIR)/ft_handle_percent_bonus.c \
	$(SRC_BONUS_DIR)/ft_printf_bonus.c \
	$(SRC_BONUS_DIR)/ft_apply_width_bonus.c \
	$(SRC_BONUS_DIR)/ft_strdup_safe_bonus.c \
	$(SRC_BONUS_DIR)/ft_zero_pad_bonus.c \
	$(SRC_BONUS_DIR)/ft_handle_precission_bonus.c \
	$(SRC_BONUS_DIR)/ft_handle_string_bonus.c \
	$(SRC_BONUS_DIR)/ft_strjoin_free_bonus.c \
	$(SRC_BONUS_DIR)/ft_handle_char_bonus.c \
	$(SRC_BONUS_DIR)/ft_apply_int_precision_bonus.c \
	$(SRC_BONUS_DIR)/ft_handle_format_bonus.c \
	$(SRC_BONUS_DIR)/ft_handle_pointer_bonus.c \
	$(SRC_BONUS_DIR)/ft_start_flags_bonus.c

# Objetos
OBJ_MANDATORY       := $(SRC_MANDATORY:$(SRC_MANDATORY_DIR)/%.c=$(OBJ_MANDATORY_DIR)/%.o)
OBJ_MANDATORY_BONUS := $(SRC_MANDATORY_BONUS:$(SRC_MANDATORY_DIR)/%.c=$(OBJ_MANDATORY_DIR)/%.o)
OBJ_BONUS           := $(SRC_BONUS:$(SRC_BONUS_DIR)/%.c=$(OBJ_BONUS_DIR)/%.o)

# Targets
.PHONY: all clean fclean re bonus

all: $(NAME)

$(NAME): $(LIBFT_A) $(OBJ_MANDATORY)
	@cp $(LIBFT_A) $(NAME)
	@ar rcs $(NAME) $(OBJ_MANDATORY)
	@echo "✨ Mandatório: $(NAME) gerado"

# força sub-make da libft a rodar o all, sem herdar VARs do pai
$(LIBFT_A):
	@$(MAKE) -C $(LIBFT_DIR) all --no-print-directory

# compilação de objetos mandatório
$(OBJ_MANDATORY_DIR)/%.o: $(SRC_MANDATORY_DIR)/%.c | $(OBJ_MANDATORY_DIR)
	@mkdir -p $(@D)
	@$(CC) $(CFLAGS) -c $< -o $@

# compilação de objetos bônus
$(OBJ_BONUS_DIR)/%.o: $(SRC_BONUS_DIR)/%.c | $(OBJ_BONUS_DIR)
	@mkdir -p $(@D)
	@$(CC) $(CFLAGS) -c $< -o $@

# diretórios
$(OBJ_MANDATORY_DIR) $(OBJ_BONUS_DIR):
	@mkdir -p $@

# target de bônus: usa SOMENTE os mandatórios reduzidos + bônus
bonus: $(LIBFT_A) $(OBJ_MANDATORY_BONUS) $(OBJ_BONUS)
	@cp $(LIBFT_A) $(NAME)
	@ar rcs $(NAME) $(OBJ_MANDATORY_BONUS) $(OBJ_BONUS)
	@echo "✨ Bônus:     $(NAME) gerado"

clean:
	@rm -rf $(OBJ_MANDATORY_DIR) $(OBJ_BONUS_DIR)
	@$(MAKE) -C $(LIBFT_DIR) clean --no-print-directory
	@echo "🧹 Objetos limpos."

fclean: clean
	@rm -f $(NAME)
	@$(MAKE) -C $(LIBFT_DIR) fclean --no-print-directory
	@echo "🧼 Tudo limpo (incluindo lib)."

re: fclean all
