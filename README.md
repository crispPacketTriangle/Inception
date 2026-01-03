*This project has been created as part of the 42 curriculum by lworden*

# Inception

## Description

The aim of this project is to set up a small infrastructure composed of
different services running in Docker containers. The whole project is built
using a Makefile and the services themselves are built using Docker Compose.
For the purposes of compliance with use of school machines the project is run
in a virtual machine.

### VMs vs Docker containers

*Virtual machines* are entire operating systems, including the kernel, which
run on a hypervisor. A hypervisor is a software layer that sits between the
hardware and the host operating system / virtual machine, virtualising the
hardware and managing hardware resources between operating systems.

A *Docker container* is similar in concept, but sits in user space. It uses the
host operating system's kernel and has access to resources like an application.
However, containers have their own file systems, processes, network, etc. They
are much more light weight than VMs, and faster. However, VMs are less
vulnerable, i.e. completely isolated from the host machine, and include a full
operating system. A drawback of containers is that they have to be
compatible with the host operating system.

### Setup

The structure of the project reflects separation of concerns. In the srcs/
folder are requirements/ subdivided by container, in each container directory
tools/ and conf/ to build and configure. There is a Makefile at root with
secrets (excluded by .gitignore). The data or host volume is outside of the
root, is persistent, not within the repository and independent of the whole
project. The Makefile will create directories and run the docker-compose.yml.
*Make down* stops all of the containers and removes them. *Make up* runs the
docker-compose.yml. *Make fclean* removes the host volumes.

### Docker network

There are different drivers that define specific docker networks. The default
is *bridge*. If set to *host* for instance the container is in the same network
space as the host operating system, no isolation, everything is reachable. With
*bridge* the container and the host machine are conceptually like two machines
on a private network.

### Secrets and environment variables

Docker secrets are managed internally by docker and only accessed by the
container at setup. Environment variables are passed into the container and are
persistent in the container environment.

### Volumes 

Volumes are a docker abstraction. This project uses volumes but also binds them
to file system paths in the host.  A volume is a memory space managed by docker
that is independent of contaier life cycles. They persist independently of
containers, and can be attached to multiple containers. When we bind a volume
to a path on the host machine that location becomes the volume.

## Instructions

The project should be cloned to the home directory.

Secrets are included in the .gitignore. You will have to create a folder named
*secrets* in the root directory and add the following files to the secrets
folder

    mysql_password.txt
    mysql_root_password.txt
    wp_admin_password.txt
    wp_user_password.txt

You must of course populate them with suitable passwords.

Then to build the project run the *make* command. For additional *make*
commands see the *Setup* section above.

To check that the build has been successful run

    docker ps -a

You may have to run with sudo if the user has not been added to the docker
group. After running this command you should see three containers named nginx,
wordpress and mariadb, and should be able to access wordpress from the browser
at http://lworden.42.de. The certificates are self-signed so you will be
prompted about continuing the website if the browser cache is empty.

## Resources

Setting up the virtual machine required going over notes for the born2broot 42
school project (configuring a VM), but not configuring everything manually in
this case. I also opted to use a gui and set up git for file transfer over ssh.

Before starting this project I learned Docker by completing an open univerity
course on docker run by Helsinki University and Open University.

    https://courses.mooc.fi/org/uh-cs/courses/devops-with-docker

Additional useful resources

    https://nginx.org
    https://www.youtube.com/watch?v=pg19Z8LL06w
    https://mariadb.com/docs/server/mariadb-quickstart-guides/basics-guide

AI was useful for concept overviews, interpreting debugging messages and
suggesting useful commands. It was also very useful for configuring the
services correctly, with the relevant SQL commands for instance.
