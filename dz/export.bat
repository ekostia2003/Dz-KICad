cd /d "%~dp0"
kicad-cli sch erc --severity-error --exit-code-violations dz.kicad_sch
kicad-cli sch export pdf -b dz.kicad_sch
kicad-cli sch export bom dz.kicad_sch
kicad-cli pcb drc --schematic-parity --refill-zones --severity-error --exit-code-violations dz.kicad_pcb
kicad-cli pcb export gerbers --layers "F.Cu,B.Cu,F.Paste,B.Paste,F.Mask,B.Mask,F.Silkscreen,B.Silkscreen,Edge.Cuts" --use-drill-file-origin dz.kicad_pcb
kicad-cli pcb export drill --excellon-separate-th --drill-origin plot dz.kicad_pcb
kicad-cli pcb export step dz.kicad_pcb