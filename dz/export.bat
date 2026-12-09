kicad-cli sch erc --severity-error --exit-code-violations C:\\kicadDz\dz\dz.kicad_sch
kicad-cli sch export pdf -b C:\\kicadDz\dz\dz.kicad_sch
kicad-cli sch export bom C:\\kicadDz\dz\dz.kicad_sch
kicad-cli pcb drc --schematic-parity --refill-zones --severity-error --exit-code-violations C:\\kicadDz\dz\dz.kicad_pcb
kicad-cli pcb export gerbers --layers "F.Cu,B.Cu,F.Paste,B.Paste,F.Mask,B.Mask,F.Silkscreen,B.Silkscreen,Edge.Cuts" --use-drill-file-origin C:\\kicadDz\dz\dz.kicad_pcb
kicad-cli pcb export drill --excellon-separate-th --drill-origin plot C:\\kicadDz\dz\dz.kicad_pcb
kicad-cli pcb export step C:\\kicadDz\dz\dz.kicad_pcb