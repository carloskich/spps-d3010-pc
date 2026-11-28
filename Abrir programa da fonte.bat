@echo off
rem Abre o programa da fonte SPPS-D3010 no navegador, servido por localhost (necessario para a porta serial).
rem Deixe esta janela aberta enquanto usa o programa; feche-a para desligar o servidor.
cd /d "%~dp0programa"
start "" "http://localhost:8765/fonte_spps_d3010.html"
python -m http.server 8765 --bind 127.0.0.1
