# Day 15 – Custom Web Application Using Docker

## Project Overview
Built and deployed a custom web application using Docker and Nginx.

This project demonstrates how to create a Dockerfile, build custom Docker images, run containers, configure port mapping, and update applications using image versioning.

## Technologies Used
- Docker
- Dockerfile
- Nginx
- HTML
- Ubuntu (WSL2)

## Project Structure
```text
docker-day15/
├── Dockerfile
├── index.html
└── README.md
```

## Dockerfile Instructions

- FROM: Uses Nginx Alpine as the base image.
- WORKDIR: Sets the working directory.
- COPY: Copies the HTML application into the image.
- EXPOSE: Documents the application's port.

## Practical Implementation

1. Created a custom HTML webpage.
2. Created a Dockerfile using Nginx Alpine.
3. Built the custom image: `my-web-app:v1`.
4. Created and deployed a container.
5. Configured port mapping: `8080:80`.
6. Accessed the website through `http://localhost:8080`.
7. Used Docker logs and inspect for troubleshooting.
8. Updated the application and built `my-web-app:v2`.
9. Deployed the updated application using the new image.

## Important Docker Commands

```bash
docker build -t my-web-app:v1 .
docker images
docker run -d -p 8080:80 --name my-web-container my-web-app:v1
docker ps
docker logs my-web-container
docker inspect my-web-container
docker build -t my-web-app:v2 .
docker stop my-web-container
docker rm my-web-container
docker run -d -p 8080:80 --name my-web-container my-web-app:v2
```

## Learning Outcomes

- Understanding Docker images and containers.
- Creating custom Docker images.
- Writing Dockerfiles.
- Managing container lifecycle.
- Configuring port mapping.
- Troubleshooting using Docker logs and inspect.
- Understanding image versioning and application updates.

## Project Result

Successfully deployed and updated a custom web application inside Docker containers using Nginx.

**Learning Journey:** Day 15 – Docker Fundamentals and Custom Image Deployment.
