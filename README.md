# Gaza Tent Crisis

A data analysis of the shelter crisis facing displaced people in Gaza: the blockade on shelter materials, the cost of tents and shelter materials, storms and flooding over fabric tents, and the scale measured from satellite imagery.

Built with Excel, MySQL, and Power BI from international institutional sources.

## What's in this repository

- **Gaza Tent Crisis.pdf**: the full report with analysis, findings, and a theory of change.
- **Sources.pdf**: the complete list of sources.
- **Excel workbook**: the collected source data on shelter prices, storms, entry restrictions, and satellite tent counts.
- **tents_project.sql**: the MySQL script used to build and filter the tables.
- **Power BI file (.pbix)**: the interactive dashboard. A full-page PNG export is included for quick viewing.

## Key findings

- **291,651 automated tent detections** across the Gaza Strip in satellite imagery acquired on 5 April 2026, mapped by governorate (Real Good Research).
- **Tent prices moved in opposite directions** between February and June 2026: down in Gaza and Deir al-Balah, up in Khan Younis (Shelter Cluster/UNHCR Market Monitoring reports, hosted on ReliefWeb).
- **In October, 9% of incoming aid trucks carried shelter materials** (Shelter Cluster, via NRC). This is a share of trucks, not the volume of materials or how much of the need was met.

Full numbers, dates, and sources are in the report and Sources.pdf.

## Satellite tent map

The original governorate map and dataset from Real Good Research's Gaza Tents project are published here:

https://data.realgoodresearch.com/collection.html?slug=gazatents-5apr2026

Credit: Alaa El-Din, K. K., Rapson, J., Nueno Guitart, J., & Leasure, D. R. (2026). Gaza Tents: Automated Tent Mapping for Gaza using Satellite Imagery. Real Good Research. Basemap: Esri Satellite; detections derived from Planet Labs imagery.

## What the data does and does not show

- Tent detections are automated and uncleaned: they include false positives and negatives, and they do not measure how many people live in each tent.
- Aid-entry percentages show what crossed the border, not what reached families.
- Prices cover the 2026 period only.

## Method

1. Collected figures from international institutional sources only. News and journalistic sources were excluded.
2. Built four tables in MySQL: shelter prices, storms, entry restrictions, and satellite tent counts by governorate.
3. Filtered and cross-checked in SQL, then visualized in Power BI.

## Author

Mahmoud Algoul
