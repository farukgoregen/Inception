all: prepare up

prepare:
	@mkdir -p /home/omgorege/data/wordpress
	@mkdir -p /home/omgorege/data/mariadb

up:
	docker compose -f srcs/docker-compose.yml up -d --build

down:
	docker compose -f srcs/docker-compose.yml down

clean: down
	docker system prune -a --volumes -f

fclean: clean
	@sudo rm -rf /home/omgorege/data

re: fclean all

.PHONY: all prepare up down clean fclean re