#!/bin/sh

cd ComfyUI
git pull
../bin/pip freeze | grep -Ei "^torch|triton|numpy|pillow" > constraints.txt
../bin/pip install -U -r requirements.txt -c constraints.txt

