# Day 24 – Docker Hub and Image Registry

## Project Overview

This project demonstrates how to build, tag, push, pull and deploy custom Docker images using Docker Hub.

I created a custom Nginx web application, uploaded it to Docker Hub and successfully deployed two different application versions simultaneously.

## Technologies Used

- Docker
- Docker Hub
- Nginx
- Ubuntu (WSL2)
- HTML

## Docker Hub Repository

Repository: [cloudatgeetha/my-web-app](https://hub.docker.com/r/cloudatgeetha/my-web-app)

## Practical Implementation

### 1. Docker Hub Authentication

```bash
docker login
```

### 2. Tag the Docker Image

```bash
docker tag my-web-app:v3 cloudatgeetha/my-web-app:v3
```

### 3. Push Image to Docker Hub

```bash
docker push cloudatgeetha/my-web-app:v3
```

### 4. Pull Image from Docker Hub

```bash
docker pull cloudatgeetha/my-web-app:v3
```

### 5. Deploy Version 3

```bash
docker run -d \
--name docker-hub-demo \
-p 8083:80 \
cloudatgeetha/my-web-app:v3
```

### 6. Build Updated Version 4

```bash
docker build -t my-web-app:v4 .
```

### 7. Tag and Push Version 4

```bash
docker tag my-web-app:v4 cloudatgeetha/my-web-app:v4

docker push cloudatgeetha/my-web-app:v4
```

### 8. Deploy Version 4

```bash
docker pull cloudatgeetha/my-web-app:v4

docker run -d \
--name docker-hub-v4 \
-p 8084:80 \
cloudatgeetha/my-web-app:v4
```

## Deployment Results

| Application | Container | Port |
|---|---|---|
| Version 3 | docker-hub-demo | 8083 |
| Version 4 | docker-hub-v4 | 8084 |

Both application versions were successfully deployed and tested.

Version 3: http://localhost:8083

Version 4: http://localhost:8084

## Key Learnings

1. Docker Hub authentication.
2. Creating Docker Hub repositories.
3. Docker image tagging and versioning.
4. Pushing and pulling Docker images.
5. Deploying images from Docker Hub.
6. Managing multiple application versions.
7. Understanding image IDs and repository digests.

## Project Outcome

Successfully built, published and deployed two different versions of a custom Docker web application using Docker Hub.

This practical strengthened my understanding of container image management and application deployment workflows.
