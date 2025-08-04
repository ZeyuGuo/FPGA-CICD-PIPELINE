FROM ubuntu:latest

ARG VIVADO_TAR_FILE
ARG VIVADO_PATCH_TAR_FILE

# Create necessary directories and install dependencies
RUN mkdir -p /xilinx/package /xilinx/data && \
    apt-get update -y && \
    apt-get install -y  libxext-dev \
                    locales     \
                    libxrender-dev \
                    libxtst-dev \
                    libtinfo-dev \
                    libncursesw5-dev \
                    libncurses5-dev   \
                    wget            \
                    build-essential && \
    wget http://archive.ubuntu.com/ubuntu/pool/universe/n/ncurses/libtinfo5_6.4-2_amd64.deb && \
    dpkg -i libtinfo5_6.4-2_amd64.deb && \
    locale-gen "en_US.UTF-8" && \
    update-locale LANG=en_US.UTF-8

# Add Vivado installation files
ADD ${VIVADO_TAR_FILE}.tar.gz /xilinx/package && \
    ${VIVADO_PATCH_TAR_FILE}.tar.gz /xilinx/package

# Install Xilinx Vivado and patch
RUN cd /xilinx/ && \
    package/${VIVADO_TAR_FILE}/xsetup -l /tools/Xilinx/ --agree XilinxEULA,3rdPartyEULA,WebTalkTerms --batch ADD -e "Vivado ML Standard" -p "Vivado" && \
    package/${VIVADO_PATCH_TAR_FILE}/xsetup --batch ADD -e "Vivado ML Standard" -l /tools/Xilinx/ && \
    rm -rf /xilinx/package

ENV PATH="/tools/Xilinx/Vivado/2024.1/bin:${PATH}"

ENTRYPOINT ["/bin/bash", "-c", "source /tools/Xilinx/Vivado/2024.1/settings64.sh"]

