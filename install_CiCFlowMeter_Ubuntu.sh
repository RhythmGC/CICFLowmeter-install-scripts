#!/bin/bash

# Installation script for CICFlowMeter on Ubuntu/Debian
# This script sets up the environment and installs CICFlowMeter

set -e  # Exit on error

echo "=========================================="
echo "CICFlowMeter Installation Script"
echo "For Ubuntu/Debian"
echo "=========================================="

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored messages
print_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Step 1: Update package list
print_info "Step 0: Updating package list..."
sudo apt update

# Step 1: Set up environment (Ubuntu/Debian)
print_info "Step 1: Installing system dependencies..."
echo "Installing: tcpdump, libpcap-dev, openjdk-8-jdk, maven, gradle"

sudo apt install -y tcpdump libpcap-dev openjdk-8-jdk maven gradle

print_info "System dependencies installed successfully!"

# Step 2: Clone CICFlowMeter repository
print_info "Step 2: Cloning CICFlowMeter repository..."

if [ -d "CICFlowMeter" ]; then
    print_warning "CICFlowMeter directory already exists. Skipping clone..."
else
    git clone https://github.com/UNBCIC/CICFlowMeter.git
    print_info "Repository cloned successfully!"
fi

# Step 3: Install jnetpcap JAR
print_info "Step 3: Installing jnetpcap JAR to local Maven repository..."

cd CICFlowMeter/jnetpcap/linux/jnetpcap-1.4.r1425
mvn install:install-file -Dfile=jnetpcap.jar -DgroupId=org.jnetpcap -DartifactId=jnetpcap -Dversion=1.4.1 -Dpackaging=jar

print_info "jnetpcap JAR installed successfully!"

# Step 4: Build CICFlowMeter
print_info "Step 4: Building CICFlowMeter with Maven..."

cd ../../.. # Go back to CICFlowMeter root directory
mvn package

print_info "CICFlowMeter built successfully!"

# Step 5: Print usage information
echo ""
echo "=========================================="
print_info "Installation completed successfully!"
echo "=========================================="
echo ""
echo "Example usage:"
echo "  cd CICFlowMeter"
echo "  sudo java -Djava.library.path=jnetpcap/linux/jnetpcap-1.4.r1425 -cp target/CICFlowMeterV3-0.0.4-SNAPSHOT.jar cic.cs.unb.ca.ifm.Cmd \"input.pcap\" \"output.csv\""
echo ""
echo "Replace 'input.pcap' with your PCAP file path and 'output.csv' with your desired output directory."
echo ""
print_info "Note: You need to run the CICFlowMeter command with sudo for packet capture capabilities."
echo "=========================================="
