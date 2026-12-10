# RideShare — Java 12 (pranim i sigurt)

## Çfarë u forcua

Pranimi përdor të njëjtën rrugë server-side të shoferit. Ajo kontrollon hyrjen, rolin, formatin e ID-së dhe pronësinë e udhëtimit; klienti nuk dërgon numrin e vendeve. Serveri refuzon ID të pavlefshme para hyrjes në databazë dhe kthen konflikt me udhëzim për rifreskimin kur kërkesa s'është më e pranueshme.

Ndryshimi i vendeve, statusit të kërkesës dhe njoftimit bëhet në një deklaratë SQL. Bllokimi i rreshtave dhe kushtet `ne pritje` / `vende > 0` bëjnë që përsëritja të mos konsumojë vend tjetër dhe vetëm një kërkesë të fitojë vendin e fundit. Gabimi gjatë ruajtjes e anulon të gjithë deklaratën.

## Migrimi

Ekzekuto `schema-java12.sql` pas `schema-java11.sql` në databazën e duhur. Migrimi shton `CHECK (vende >= 0)` vetëm nëse nuk ekziston një kufizim ekuivalent. Nëse databaza ka vende negative, korrigjo të dhënat e testimit dhe ekzekutoje përsëri; mos ndrysho të dhëna reale.

## Provat

- ID e pavlefshme: pritet HTTP 400 dhe pa ndryshim në databazë.
- Pa hyrje / udhëtar / shofer tjetër: pritet refuzim nga serveri dhe pa ndryshim në databazë.
- Pranim i vlefshëm nga pronari: statusi bëhet `pranuar`, vendet ulen një herë dhe krijohet njoftimi.
- Përsëritje e së njëjtës ID: vendet nuk ulen përsëri.
- Dy kërkesa të ndryshme për një vend, të nisura paralelisht: vetëm njëra pranohet dhe vendet përfundojnë në zero.

Kontrollet e databazës dhe gara paralele duhen ekzekutuar me të dhëna fiktive në Neon dhe dy sesione testimi; nuk u pretendua se u provuan në databazë nga ky ndryshim.

## Kufizimet

Rifreskimi periodik vetëm lexon gjendjen; ai nuk pranon kërkesa. Provat reale kërkojnë databazën e konfiguruar dhe dy përdorues testimi.
