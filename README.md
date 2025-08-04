# FPGA-CICD-PIPELINE

FPGA CICD PIPELINE can monitor the changes of your FPGA project repository. When there is a commit, the PIPELINE would run a Vivado docker container to run synthesis and generate bitstream. Furthermore, the bitstream file and docker container would archive to Artifactory with commit hash code for future reference.

The following is a step-by-step guide to show how to make sure the PIPELINE can work.

## step1 - build docker image

The goals of this step is to build a docker image consisting of Vivado package. The version of Vivado is `2024.1.1`. Download Docker package before this step.

```bash
cd docker
```

Vivado package and update package are installed in docker folder.

```bash
ls

Dockerfile  FPGAs_AdaptiveSoCs_Unified_2024.1_0522_2023.tar.gz Vivado_Vitis_Update_2024.1.1_0614_1525.tar.gz
```

```bash
docker build -t xilinx:latest  --build-arg VIVADO_TAR_FILE=FPGAs_AdaptiveSoCs_Unified_2024.1_0522_2023 --build-arg VIVADO_PATCH_TAR_FILE=Vivado_Vitis_Update_2024.1.1_0614_1525 .
```

## step2 - run bitstream in non-project mode

The goal of this step is to generate bitstream using Tcl script in the Vivado docker container. 

run the Vivado docker container

```bash
docker run -it --name test xilinx:latest
```

clone the repo:

```bash
cd /xilinx/data
git clone https://github.com/ZeyuGuo/FPGA-CICD-PIPELINE.git
```

run the script:

```bash
cd /FPGA-CICD-PIPELINE/tcl
```

```bash
vivado -mode tcl -source script.tcl
```

## step3 - run CICD PIPELINE using jenkins

Use Jenkins to monitor the commit status of repo and execute shell scripts when there are new commits. The main function of the shell script is to start a container with Vivado installed, then pull the code for the repo in the container, and then run Vivado through the source TCL script.

steps:
- install jenkins.
- install plugins, such as Git Plugin and Pipeline Plugin.
- connect jenkins with repository.
- create new jenkins pipeline item. Build Triggers and Build Steps.

In the jenkins pipeline item, after you commit your code, jenkins would build the pipeline by executing the shell script `vivado_run.sh` in jenkins folder.

## step4 - archive docker image into Artifactory

execute another shell script `artifactory.sh` to archive docker image into Artifactory.

```bash
docker commit <container_name> <image_name>

docker tag <image_name> your_ip:your_port/your_artifactory_path/<image_name>:v1

docker push your_ip:your_port/your_artifactory_path/<image_name>:v1
```

