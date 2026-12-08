resource "aws_security_group" "alb" {
  name = "${var.project_name}-alb-sg"

  description = "Security group for the application loas balancer"

  vpc_id = var.vpc_id

  egress = []

  tags = {
    Name        = "${var.project_name}-alb-sg"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_vpc_security_group_ingress_rule" "alb_http" {

  security_group_id = aws_security_group.alb.id

  description = "Allow HTTP traffic from the internet"

  ip_protocol = "tcp"
  from_port   = 80
  to_port     = 80
  cidr_ipv4   = "0.0.0.0/0"
}


resource "aws_vpc_security_group_ingress_rule" "alb_https" {
  security_group_id = aws_security_group.alb.id
  description       = "Allow HTTPS traffic from the internet"

  ip_protocol = "tcp"
  from_port   = 443
  to_port     = 443
  cidr_ipv4   = "0.0.0.0/0"

}

resource "aws_security_group" "ecs" {

  name        = "${var.project_name}-ecs-sg"
  description = "Security group for ECS application tasks."

  vpc_id = var.vpc_id
  egress = []

  tags = {
    Name        = "${var.project_name}-ecs-sg"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }


}

resource "aws_vpc_security_group_ingress_rule" "ecs_from_alb" {

  security_group_id            = aws_security_group.ecs.id
  referenced_security_group_id = aws_security_group.alb.id

  description = "Allow application traffic from the ALB."

  ip_protocol = "tcp"
  from_port   = 8080
  to_port     = 8080
}

resource "aws_security_group" "rds" {
  name = "${var.project_name}-rds-sg"

  description = "Security group for RDS MySQL."
  vpc_id      = var.vpc_id
  egress      = []
  tags = {
    Name        = "${var.project_name}-rds-sg"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_vpc_security_group_ingress_rule" "rds_from_ecs" {

  security_group_id            = aws_security_group.rds.id
  referenced_security_group_id = aws_security_group.ecs.id

  description = "Allow MySQL connections from ECS tasks."

  ip_protocol = "tcp"
  from_port   = 3306
  to_port     = 3306

}


resource "aws_vpc_security_group_egress_rule" "alb_to_ecs" {
  security_group_id            = aws_security_group.alb.id
  referenced_security_group_id = aws_security_group.ecs.id



  description = "Allow ALB to forward application traffic to ECS."
  ip_protocol = "tcp"
  from_port   = 8080
  to_port     = 8080
}

resource "aws_vpc_security_group_egress_rule" "ecs_to_rds" {
  security_group_id            = aws_security_group.ecs.id
  referenced_security_group_id = aws_security_group.rds.id

  description = "Allow ECS tasks to connect to MySQL."
  ip_protocol = "tcp"
  from_port   = 3306
  to_port     = 3306
}


resource "aws_vpc_security_group_egress_rule" "ecs_https" {
  security_group_id = aws_security_group.ecs.id

  description = "Allow HTTPS outbound traffic from ECS tasks."
  ip_protocol = "tcp"
  from_port   = 443
  to_port     = 443
  cidr_ipv4   = "0.0.0.0/0"
}