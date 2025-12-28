Terraform State in S3, ASG, SNS and User Data Script



AWS Console:

Create S3 Bucket in your region. 
Name the bucket. This will be the bucket name where we want the state file and also used in authentication.
Click the orange button. 


VSC:

Create a folder
Copy or create 0-Authentication module, using terminal, into your folder for configuration to your region and bucket that you created. This will be your bucket, key and region, which is the path file. The region is not important for this. 

Note: We use terminal for copying modules over, which will appear in VSC for editing.
Click save



Copy or create VPC module into the folder so that it could create a state file. Make sure resource name is “aws-vpc” “sunday-funday-vpc”.

Tags-

  Name= “sunday-funday-vpc”

  Service= “application1”

Terraform Init, Validate, Plan, Apply for configuration.



AWS Console:

Verify that the bucket was created and that terraform tf.statefile shows inside bucket for your path.

Terminal:

Add subnet module down to output module. (Ec2 is not needed for this). 
Make edits to files for example vpc.id if you created a new vpc name, CIDR Blocks, region names, image_id ami, etc. 
Save after each edit. 
Terraform I(V)PAD
In Output module, confirm by copying and pasting lb dns name in web-browser. Image should appear for web-server. 



Aws Console:

SNS Topic + Notification

In the auto scaling group that you created, check  the ASG box that you created. 
Move cursor to the bottom of the screen, where it shows different topics for the ASG and click Activity.  
Click create notification. 
Create a topic

  Send a notification to - terrafrom-asg-1227

  With recipients- krytok85@gmail.com

Click create
Notes- 3 green successful messages
Go to email and confirm. 
Terminate 3 instances using Instance State. 
Check to see if ASG is recording the events. 
Give it some time. It should start initializing another instance. 

Tear Down

VSC:

Terraform Destroy# Terraform-S3-ASG-SNS-UserDataScript
# Terraform-S3-ASG-SNS-UserDataScript
# TERRA-S3-ASG-SNS-UDS
