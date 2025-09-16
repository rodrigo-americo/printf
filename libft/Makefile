# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: rgregori <rgregori@student.42sp.org.br>    +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/07/14 14:31:49 by rgregori          #+#    #+#              #
#    Updated: 2025/08/04 16:38:23 by rgregori         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

# Compilador e flags
CC      = cc
CFLAGS  = -Wall -Wextra -Werror

# Biblioteca
NAME    = libft.a
AR      = ar
ARFLAGS = rcs

# Lista dos arquivos fonte e objetos
SRCS    = ft_atoi.c ft_bzero.c ft_calloc.c ft_memchr.c ft_isalpha.c\
          ft_memcmp.c ft_memcpy.c ft_memmove.c ft_memset.c ft_strchr.c \
          ft_strdup.c ft_strlcat.c ft_strlcpy.c ft_strlen.c ft_strncmp.c \
          ft_strnstr.c ft_strrchr.c ft_isalnum.c ft_isdigit.c ft_substr.c \
		  ft_isprint.c ft_split.c ft_strjoin.c ft_tolower.c ft_isascii.c \
		  ft_strtrim.c ft_toupper.c ft_itoa.c ft_strmapi.c ft_striteri.c \
		  ft_putchar_fd.c ft_putstr_fd.c ft_putendl_fd.c ft_putnbr_fd.c \
		  ft_strcpy.c
		  
OBJS    = $(SRCS:.c=.o)

BONUS			=	ft_lstadd_back_bonus.c ft_lstadd_front_bonus.c ft_lstclear_bonus.c \
					ft_lstdelone_bonus.c ft_lstiter_bonus.c ft_lstlast_bonus.c \
					ft_lstmap_bonus.c ft_lstnew_bonus.c ft_lstsize_bonus.c
BONUS_OBJS		= $(BONUS:.c=.o)
# Regras

.PHONY: all clean fclean re

all: $(NAME)

$(NAME): $(OBJS)
	$(AR) $(ARFLAGS) $(NAME) $(OBJS)

%.o: %.c libft.h
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(BONUS_OBJS)

fclean: clean
	rm -f $(NAME) $(BONUS_OBJS)

bonus: 
	@$(MAKE) OBJS="$(OBJS) $(BONUS_OBJS)" 
	
re: fclean all
