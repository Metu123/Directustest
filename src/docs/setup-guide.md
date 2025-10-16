# Setup Guide for Blog Platform Backend

This setup guide provides step-by-step instructions to install and configure the blog platform backend using Directus, MySQL, and Docker. Follow the instructions carefully to ensure a successful setup.

## Prerequisites

- Ensure you have Docker and Docker Compose installed on your machine.
- Basic knowledge of command line operations.

## Step 1: Clone the Repository

Start by cloning the project repository from GitHub:

```bash
git clone https://github.com/yourusername/blog-backend.git
cd blog-backend
```

## Step 2: Configure Environment Variables

1. Navigate to the `docker` directory:

   ```bash
   cd docker
   ```

2. Create a copy of the environment variable files:

   ```bash
   cp directus.env.example directus.env
   cp mysql.env.example mysql.env
   ```

3. Edit the `directus.env` file to set your Directus admin credentials and other configurations:

   ```bash
   nano directus.env
   ```

4. Edit the `mysql.env` file to set your MySQL database credentials:

   ```bash
   nano mysql.env
   ```

## Step 3: Start the Services with Docker Compose

1. Navigate back to the root of the project:

   ```bash
   cd ..
   ```

2. Start the Docker containers:

   ```bash
   docker-compose up -d
   ```

3. Check the status of the containers:

   ```bash
   docker-compose ps
   ```

## Step 4: Initialize the Database

The database schema will be automatically initialized on the first run. You can verify the initialization by accessing the MySQL container:

```bash
docker exec -it blog-backend_mysql_1 mysql -u root -p
```

Enter the root password you set in the `mysql.env` file.

## Step 5: Access Directus

Once the containers are running, you can access the Directus admin panel by navigating to:

```
http://localhost:8055
```

Log in using the admin credentials you set in the `directus.env` file.

## Step 6: Testing the Installation

To verify that everything is working correctly, you can run the following command to check the logs:

```bash
docker-compose logs
```

## Step 7: Docker Management Commands

- To stop the services:

  ```bash
  docker-compose down
  ```

- To restart the services:

  ```bash
  docker-compose restart
  ```

- To view logs:

  ```bash
  docker-compose logs -f
  ```

## Step 8: Database Access Commands

To access the MySQL database from your local machine, you can use the following command:

```bash
mysql -h 127.0.0.1 -P 3306 -u youruser -p
```

Replace `youruser` with the username you set in the `mysql.env` file.

## Troubleshooting

- If you encounter issues with Docker, ensure that Docker is running and that you have sufficient permissions.
- Check the logs for any error messages that can help diagnose the problem.

## Security Checklist for Production

- Change default passwords for MySQL and Directus admin accounts.
- Use secure random keys for environment variables.
- Regularly update Docker images to the latest versions.
- Configure firewalls to restrict access to the database.

By following these steps, you should have a fully functional blog platform backend running on Directus and MySQL using Docker. For further documentation, refer to the API documentation and database schema files in the `src/docs` directory.