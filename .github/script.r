library(calendar)
Sys.setenv(TZ = "Europe/Paris")
# library(tidyverse)
# lecture M1 CEPE
ics_M1 = ic_read("https://calendar.google.com/calendar/ical/mdjlce93a22mdeq2njgmgjujto%40group.calendar.google.com/public/basic.ics")
head(ics_M1)
# lecture M2 CEPE
ics_M2 = ic_read("https://calendar.google.com/calendar/ical/0h4ucbt6c4ermrtaehgidndbdk%40group.calendar.google.com/public/basic.ics")
head(ics_M2)
# lecture M1 IDEPPgg
ics_ID = ic_read("https://calendar.google.com/calendar/ical/feh02ejngohcolb0v9ebg3ur5o%40group.calendar.google.com/public/basic.ics")
head(ics_ID)
# Fusion <- result <- bind_rows(ics_M1,ics_M2,ics_ID)

common <- intersect(colnames(ics_M1), colnames(ics_M2))
common <- intersect(common,colnames(ics_ID))
Fusion <- rbind(ics_M1[common],ics_M2[common],ics_ID[common])
# Extrait <- Fusion %>%
#  filter(grepl('EECKAUT',SUMMARY)) 
Extrait <- subset(Fusion,grepl('EECKAUT',SUMMARY)) 
head(Extrait)

# Ecriture du fichier filtré
ic_write(ical(Extrait),  "Extrait.ics",zulu=FALSE)
# Ecriture du fichier global
# ic_write(ical(Fusion),  "CEPE.ics")
