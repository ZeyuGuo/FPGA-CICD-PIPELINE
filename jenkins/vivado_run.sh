docker run -d -it --name cicd-test -c "
    cd /xilinx/data && \
    git clone https://github.com/ZeyuGuo/FPGA-CICD-PIPELINE.git && \
    mkdir /xilinx/workspace && \
    source /tools/Xilinx/Vivado/2024.1/settings64.sh && \
    export XILINXD_LICENSE_FILE=/tools/Xilinx/vivado.lic:$XILINXD_LICENSE_FILE && \
    export PATH=/tools/Xilinx/Vivado/2024.1/bin:$PATH && \
    cp /xilinx/data/FPGA-CICD-PIPELINE/project/axi-gpio-led/script.tcl /xilinx/workspace && \
    cd /xilinx/workspace && \
    LD_PRELOAD=/lib/x86_64-linux-gnu/libudev.so.1 vivado -mode tcl -source /xilinx/workspace/script.tcl && \
    cd /xilinx/data/FPGA-CICD-PIPELINE/ && \
    VERSION_ID="v1" && \
    COMMIT_HASH=$(git rev-parse HEAD) && \
    PROJECT_NAME="axi-gpio-led" && \
    XSA_FILE="/xilinx/workspace/project/vitis/system_wrapper.xsa" && \
    BIT_FILE="/xilinx/workspace/project/$PROJECT_NAME.runs/impl_1/system_wrapper.bit" && \
    curl -u admin:password -T "$BIT_FILE" "http://your_ip:your_port/artifactory/vivado-bit-test/$PROJECT_NAME-$VERSION_ID-${COMMIT_HASH}.bit" && \
    curl -u admin:password -T "$XSA_FILE" "http://your_ip:your_port/artifactory/vivado-bit-test/$PROJECT_NAME-$VERSION_ID-${COMMIT_HASH}.xsa"

"
