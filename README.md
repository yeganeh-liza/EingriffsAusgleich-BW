# EingriffsAusgleich-BW

A PostGIS and SQL demonstrator for a hypothetical Eingriffs-Ausgleich scenario in Baden-Württemberg.

## Research question

Can proposed compensation measures offset the biotope-value loss from a hypothetical development?

## Project scope

This portfolio project uses a small, illustrative scenario to demonstrate how selected biotope values, polygon areas, and SQL can be combined to calculate an intervention-compensation balance.

The geometries and scenario scores are synthetic. This project is an educational demonstrator, not a formal Landscape Conservation Plan (LBP) or an authority-approved compensation assessment.

## Workflow

- Enabled PostGIS in PostgreSQL.
- Created a reference table with selected biotope types and value ranges from the Baden-Württemberg Ökokonto-Verordnung (ÖKVO).
- Created synthetic intervention and compensation polygons in EPSG:25832.
- Used SQL joins to connect scenario biotope codes with the reference table.
- Calculated polygon areas and the signed biotope-value change in PostGIS.
- Checked the geometry SRID and viewed the categorized scenario layer in QGIS.

The balance is calculated as:

`area (m²) × (planned value − existing value)`

Negative values indicate biotope-value loss; positive values indicate gains.

## Demonstration results

| Measure | Area | Existing value | Planned value | Change |
| --- | ---: | ---: | ---: | ---: |
| Intervention | 1,000 m² | 13 ÖP/m² | 1 ÖP/m² | −12,000 ÖP |
| Compensation | 3,000 m² | 4 ÖP/m² | 8 ÖP/m² | +12,000 ÖP |
| **Net balance** |  |  |  | **0 ÖP** |

These results apply only to the illustrative values and geometries used in this demo.

## Data source

Biotope types and value ranges are based on the [Baden-Württemberg ÖKVO Biotopwertliste](https://www.landesrecht-bw.de/bsbw/document/jlr-NNLBW0000802ENN00000000024).

## Limitations

- The polygons and selected scores are synthetic and do not represent a real site.
- No field survey or assessment of actual habitat condition was conducted.
- This prototype calculates areas and a biotope-value balance; it does not yet perform a spatial intersection with a mapped biotope inventory.
- The result is not a formal LBP or an authority-approved compensation assessment.
