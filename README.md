# Self Hosted Minecraft Server in AWS

## Motivation

While I was doing the AWS Solutions Architect Associate Course, I got bored of watching videos and clicking through the AWS console. That's when it occured to me that I had learnt everything I needed in order to host my own game server. I decided to start small and host my own Minecraft (Java Edition) Server. This repo holds the code I used to deploy and manage the server.

This project came about as an attempt to bring together the different skills I've acquired since working at Made Tech.

1. Terraform - I learnt out of necessity due to its use in my client project at Made Tech (Oct 2024 - Present). I learnt how to use Terraform first by reading the book 'Terraform: Up & Running (3rd Edition) by Yevgeniy Brikman' and then gaining hands on experience after being tasked with the Data Governance of the data platform I was working on and the protection of sensitive information using Terraform in the same project.

2. EC2 instances, SSH keys and network security groups - I learnt about these from the AWS Solutions Architect Course in it's first few chapters/series of video lectures

3. Github Actions - In early August 2025 I was put in charge of developing new CI & CD pipelines in Azure DevOps using Azure Pipelines at work. I thought I'd satisfy my own curiosity and build some basic workflows to compare the two providers

4. Bash scripting - I learnt this the hard way by having to manually ssh into the instance I had deployed. The basic bash scripts used in the EC2 instance setups evolved to minimise the setup time after deployment.

5. Boto3 - While looking for a way to manage the instances programmatically I deployed I came across boto3 as a solution. While not used in force at the moment. Future improvements to this project could heavily utilise boto3's ability to fetch instance metadata for testing.

## Future Plans

While far from perfect I hope the code in this repository adequately demonstrates my newly acquired skills.

Should I ever revisit this project in an attempt to improve on it I could use boto3 & Terraform outputs to thoroughly test the infrastructure deployed by terraform in the Github Action Workflows.

While I obviously understand the code, because I wrote it, I am painfully aware of the difficulty facing other developers/users when reading another's code. To reduce this pain for future viewers of this repo I may come back and put comments throughout the code to explain certain decisions I made and my thought process behind them.

There is also a lot of context and prerequisite knowledge required to make the code in this repository work. Should enough people take an interest in this repo, I may find the motivation to document more of the processes to make this even more accessible to users unfamiliar with the tools and processes.

I may have also discovered more mods I would like to play enough to warrant modularising a server for them and publishing them to this repository.

## Overview

This project uses Terraform to automate the deployment of a Minecraft server on AWS EC2. It manages IAM users, security groups, SSH keys, all necessary infrastructure for a secure and customizable Minecraft server setup.

I modularised vanilla minecraft using the following guide: [here](https://aws.amazon.com/blogs/gametech/setting-up-a-minecraft-java-server-on-amazon-ec2/), as well as a mod called lockout the details for which can be found [here](https://www.curseforge.com/minecraft/mc-mods/lockout)



---

## 🗂️ Project Structure

```
Minecraft-Server/
├── .github/
│   └── workflows/
│       ├── tf-plan.yml
│       ├── tf-plan-apply.yml
│       └── tf-destroy.yml
│
├── setup/
│
├── server/
│
├── modules/
│   ├── vanilla/
│   └── lockout/
│
├── environments/
│   └── test/
│       ├── vanilla/
│       └── lockout/
│
├── .gitignore
└── README.md
```

## Setup
The setup folder contains the Terraform to create the IAM users I wanted to be responsible for the creation, management and deletion of the instance created by the other Terraform directories in this repo. I did this so that I could easily identify the actions of the user in AWS Cloudtrail Event History and make sure they met my expectations.

This is entirely optional, you can have whatever user you want be in charge of deploying, managing and destroying the infrastructure.

I personally don't have much going on in my AWS account so I just used a superuser with admin privileges, after I was confident my deployments did what I wanted them to.

## Server
This folder contains all the files I worked in the discovery phase of this project. It also includes the notebook from which I managed the instances I deployed using boto3.

## Modules & Environments
These folders contain the final products of my work. The modules folder houses the Terraform modules which you can use to deploy the same server as many times as you desire. The environments/test folder contains an example of each of the modules being used which I then used as the directory to gain some familiarity with Github Actions.