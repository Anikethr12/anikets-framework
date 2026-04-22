
<h1 align="center">
  Aniket's Framework
</h1>

<h3 align="center"><em>VERSION 2 ALPHA IS COMING SOON!!</em></h3>

<h4 align="center"><strong>Designed to Help Aspiring Researchers Start Their Bug Bounty Journey and "Earn While You Learn"</strong> -- <em>by Aniket Bhatti</em></h4>


<p align="center">
  <a href="#about">About</a> •
  <a href="#install">Install</a> •
  <a href="#core-modules">Modules</a> •
  <a href="#troubleshooting">Troubleshooting</a> •
  <a href="#frequently-asked-questions">FAQs</a>
</p>

## About

Howdy!  My name is Aniket Bhatti. The code in this repository is a collection of scripts designed to help automate many of the common Bug Bounty hunting processes. Over time, I've built a simple web application with a MongoDB connection to manage findings and identify valuable data points.

**Aniket's Framework** is designed to provide aspiring Application Security Engineers with tools they need to leverage Bug Bounty hunting as a means to learn valuable, real-world AppSec concepts. My goal is to lower the barrier of entry for Bug Bounty hunting by providing easy-to-use automation tools.

In addition to using this tool for Bug Bounty Hunting, aspiring engineers can also use this Github Repository as a canvas to practice collaborating with other developers! Each Script (Ex: `wildfire.py` or `slowburn.py`) is basically an algorithm that runs the Modules (Ex: `fire-starter.py` or `fire-scanner.py`) in a specific pattern for a desired result. 

My hope is that this modular framework will act as a canvas to help share what I've learned over my career to the next generation of Security Engineers!

## Quick Start

Paste this code block into a clean installation of [Kali Linux 2023.4](https://www.kali.org/get-kali/#kali-installer-images) to download, install, and run the latest stable Alpha version of the framework:
```
# Installation commands
cd anikets-framework
./install.sh
```

## Install

Aniket's Framework includes a script that installs all the necessary tools, packages, etc. that are needed to run the framework on a clean installation of [Kali Linux 2023.4](https://www.kali.org/get-kali/#kali-installer-images).

***Please note that the only supported installation of this framework is on a clean installation of Kali Linux. If you choose to try and run the framework outside of a clean Kali install, I will not be able to help troubleshoot if you have any issues.***

```
./install.sh
```

**If you are using an ARM Processor, you will need to add the --arm flag to all Install/Run scripts**

```
./install.sh --arm
```

## Run the Web Application (Client and Server)

Once the installation is complete, you will be given the option to run the application by entering `Y`. If you choose not the run the application immediately, or if you need to run the application after a reboot, simply navigate to the root directly and run the `run.sh` bash script.

```
./run.sh
```

## Core Modules

Aniket's Framework's Core Modules are used to determine the basic scanning logic. Each script is designed to support a specific recon methodology based on what the user is trying to accomplish.

### Wildfire

At this time, the Wildfire script is the most widely used Core Module in Aniket's Framework. The purpose of this module is to allow the user to scan multiple targets that allow for testing on any subdomain discovered by the researcher.

How it works:

1. The user adds root domains through the Graphical User Interface (GUI) that they wish to scan for hidden subdomains
2. Wildfire sorts each of these domains based on the last time they were scanned to ensure the domain with the oldest data is scanned first
3. Wildfire scans each of the domains using the Sub-Modules based on the flags provided by the user.  

#### Command Line Interface (CLI)

All Core Modules for Aniket's Framework are stored in the `/toolkit` directory. Simply navigate to the directory and run `wildfire.py` with the necessary flags. At least one Sub-Module flag must be provided.

```
python3 wildfire.py --start --cloud --scan
```

### Slowburn

Unlike the Wildfire module, which requires the user to identify target domains to scan, the Slowburn module does that work for you.

To initalize Slowburn, simply run the following command:

```
python3 slowburn.py --initialize
```

## Sub-Modules

Aniket's Framework's Sub-Modules are designed to be leveraged by the Core Modules to divide the Recon & Enumeration phases into specific tasks.

### Fire-Starter

Fire-Starter is the first step to performing recon against a target domain. The goal of this script is to collect a wealth of information about the attack surface of your target.

### Fire-Scanner

Fire-Scanner uses the results of Fire-Starter and Fire-Cloud to perform Wide-Band Scanning against all subdomains and cloud services that have been discovered from previous scans.

## Troubleshooting

The **vast majority** of issues installing and/or running Aniket's Framework are caused by not installing the tool on a clean installation of Kali Linux.  

## Frequently Asked Questions

Coming soon...
ly Asked Questions

Coming soon...
