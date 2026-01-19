NAME = libasm.so
CC = clang

DIRSRCS = srcs
DIROBJS = .objs

SRCS =	$(DIRSRCS)/ft_strlen.s \
		$(DIRSRCS)/ft_strcmp.s \
		$(DIRSRCS)/ft_strcpy.s \
		$(DIRSRCS)/ft_write.s \
		$(DIRSRCS)/ft_read.s \
		$(DIRSRCS)/ft_strdup.s \

OBJS = $(SRCS:$(DIRSRCS)/%.s=$(DIROBJS)/%.o)
FLAGS = -Wall -Wextra -Werror -fPIC

$(NAME): $(OBJS)
	$(CC) $(FLAGS) -shared -o $@ $(OBJS)

$(DIROBJS)/%.o: $(DIRSRCS)/%.s
	@mkdir -p $(@D)
	$(CC) $(FLAGS) -c $< -o $@

all: $(NAME)

clean:
	rm -rf $(DIROBJS)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re
