#!/bin/bash

sudo yum install stress -y
stress --cpu 4 --timeout 300
