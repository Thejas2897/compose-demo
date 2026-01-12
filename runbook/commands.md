# Commands

## Setup / Build / Run
docker compose up --build -d

## Check status
docker compose ps
docker compose images
docker compose ls

## Logs
docker compose logs
docker compose logs web --tail=100
docker compose logs db --tail=100

## Validate app is reachable
curl -i http://localhost:8080

## Exec into containers (debug)
docker exec -it $(docker ps -qf "name=web") sh
docker exec -it db sh

## Networking checks
docker network ls
docker network inspect compose-demo_default

## Volumes (persistence proof)
docker volume ls
docker volume inspect compose-demo_db_data

## Scaling
docker compose up --scale web=3 -d
docker compose ps

## Stop / remove
docker compose down

## Stop + remove volumes (DESTROYS DB data)
docker compose down -v


---
