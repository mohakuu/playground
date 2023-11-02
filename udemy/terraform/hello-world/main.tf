provider "aws" {
  region  = "ap-northeast-1"
}

resource "aws_instance" "hello-world" {
  ami           = "ami-02eb2602e381117c7"
  instance_type = "t2.micro"
}
