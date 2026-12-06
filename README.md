# Infra Web Stack

## Project Overview

This project implements a two-tier infrastructure environment
using Vagrant and VirtualBox.

## Project Architecture

The environment consists of two virtual machines:



1. Web Node
   - Hosts the web application.
   - Handles incoming HTTP requests.
   - Communicates with the database node.

2. Database Node
   - Hosts the database service.
   - Stores and manages application data.
   - Provides database connectivity to the web node.


## Infrastructure

- Virtualization: VirtualBox
- Virtual machine provisioning: Vagrant
- Version control: Git
- Remote repository: GitHub

## Git Branching Workflow

- main: Stable and production-ready infrastructure.
- develop: Active development and integration.
- staging: Pre-production testing and validation.


## Project Goal

To build, configure, and manage a reproducible
two-tier web infrastructure using DevOps practices.
