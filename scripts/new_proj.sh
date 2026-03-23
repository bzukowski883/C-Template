#!/bin/bash

read -p "Enter Project Name: " name

cd ../.. && \
	mkdir -p ./projects && \
	cp -a ./template_proj/ ./projects/"${name}"
