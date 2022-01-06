##
## EPITECH PROJECT, 2021
## makefile
## File description:
## makefile
##

SRC	=	DoOp.hs	\

OBJ = DoOp.hi	\
	DoOp.o

NAME = doop

CC = ghci

$(NAME):
		$(CC) $(SRC)

all:	$(NAME)

clean:
	rm -f $(OBJ)

fclean: clean
	rm -f $(NAME)

re:	fclean all

.PHONY: all clean fclean re
