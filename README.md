# terraform-IAMPolicyRole
Terraform for IAM Policy, Role and Permissions

Assignment: AWS IAM Permissions and Policies 
Brief 
The objective of the assignment is to gain a deeper understanding of AWS IAM (Identity and 
Access Management) permissions and policies and how they can be used to secure access to AWS 
resources. 

Instructions 
Option 1: Hands-on (Terraform) 
Use Terraform to complete the following tasks: 
● Create a new DynamoDB table 
    a. Table Name: <yourname>-bookinventory 
    b. Partition Key: ISBN (String) 
    c. Sort Key: Genre (String) 
    d. Leave all other settings as default. 
    e. Populate the table with some dummy data. 
● Create a new IAM policy  
    a. Name: <yourname>-dynamodb-read 
    b. Actions allowed: 
        i. All lists 
        ii. All read 
    c. Resource: Specify your DynamoDB table ARN 
● Create a new IAM role 
    a. Name: <yourname>-dynamodb-read-role 
    b. The principal should be EC2 
    c. Attach the role and policy together. 
● Create a new EC2 instance 
    a. Attach the instance profile to the IAM role.