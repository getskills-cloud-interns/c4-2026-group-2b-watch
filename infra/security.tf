# Security group for the public Application Load Balancer
resource "aws_security_group" "alb" {
  name        = "group-2b-watch-alb-sg"
  description = "Allow public HTTP traffic to the load balancer"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "Allow HTTP from the internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "group-2b-watch-alb-sg"
  }
}

# Security group for the ECS application
resource "aws_security_group" "app" {
  name        = "group-2b-watch-app-sg"
  description = "Allow application traffic only from the ALB"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description     = "Allow application traffic from the ALB"
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  tags = {
    Name = "group-2b-watch-app-sg"
  }
}

# Security group for the PostgreSQL database
resource "aws_security_group" "database" {
  name        = "group-2b-watch-database-sg"
  description = "Allow PostgreSQL traffic only from the application"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description     = "Allow PostgreSQL traffic from the application"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.app.id]
  }

  tags = {
    Name = "group-2b-watch-database-sg"
  }
}
