# script.R
# Installer/charger les packages requis
if (!require("calendar")) install.packages("calendar")
if (!require("dplyr")) install.packages("dplyr")
library(calendar)
library(dplyr)
# lecture M1 CEPE
ics_M1 = ic_read("https://calendar.google.com/calendar/ical/mdjlce93a22mdeq2njgmgjujto%40group.calendar.google.com/public/basic.ics")
head(ics_M1)
# lecture M2 CEPE
ics_M2 = ic_read("https://calendar.google.com/calendar/ical/0h4ucbt6c4ermrtaehgidndbdk%40group.calendar.google.com/public/basic.ics")
head(ics_M2)
# lecture M1 IDEPPp
ics_ID = ic_read("https://calendar.google.com/calendar/ical/feh02ejngohcolb0v9ebg3ur5o%40group.calendar.google.com/public/basic.ics")
head(ics_ID)
Fusion <- bind_rows(ics_M1,ics_M2,ics_ID)
Extrait <- subset(Fusion,grepl('VANDEN-EE',SUMMARY)) 
Extrait

# Ecriture du fichier filtré
ic_write(ical(Extrait),  "Extrait.ics",zulu=2)
# Ecriture du fichier global
# ic_write(ical(Fusion),  "CEPE.ics")
