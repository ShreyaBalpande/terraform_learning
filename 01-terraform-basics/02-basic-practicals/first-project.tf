# example

resource loacl_file my_file {
    filename = "automate.txt"
    content = "this is my first example code"
}

# how to write providers

terraform {
     required_providers {
       aws = {
        source = "hashicorp/aws"
        version = "5.91.0"
       }
     }
}