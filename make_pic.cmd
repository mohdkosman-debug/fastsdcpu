@echo off
rem Local, unlimited picture on this PC (CPU via OpenVINO; the UHD 630 has too little memory for SDXL).  Usage: make_pic.cmd "prompt text" [seed]
set HF_HOME=D:\Claude-Add-ons\hf
set DEVICE=CPU
cd /d D:\Claude-Add-ons\fastsdcpu
set SEED=%~2
if "%SEED%"=="" set SEED=-1
env\Scripts\python.exe src\app.py --use_openvino --openvino_lcm_model_id rupeshs/sdxl-turbo-openvino-int8 --prompt "%~1" --inference_steps 1 --guidance_scale 1.0 --seed %SEED%
