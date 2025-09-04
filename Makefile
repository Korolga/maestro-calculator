SHELL := /bin/bash

ADD_FLOW := .maestro/flows/01_addition.yaml
MUL_FLOW := .maestro/flows/02_multiplication.yaml

add:
	maestro test $(ADD_FLOW)

mul:
	maestro test $(MUL_FLOW)

all:
	maestro test $(ADD_FLOW) && maestro test $(MUL_FLOW)

report-add:
	mkdir -p report
	maestro test $(ADD_FLOW) --format json --output report/addition.json

report-mul:
	mkdir -p report
	maestro test $(MUL_FLOW) --format json --output report/multiplication.json
