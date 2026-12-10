# RideShare · Java 13

## Pika e nisjes

- Faqja dhe skenari fiktiv: lista kryesore `/`, me udhëtimet fiktive të projektit.
- Pajisja ose emulimi, gjerësia, shfletuesi dhe versioni: Nuk u regjistruan kushtet e auditimit.
- Mënyra e nisjes, profili i rrjetit dhe gjendja e cache-it: U verifikua `npm run build`; kushtet për matjet Lighthouse nuk u regjistruan.
- Problemi që pashë dhe çfarë parashikova: Nga leximi i kodit, faqja priste me radhë leximin e udhëtimeve dhe verifikimin e sesionit. Parashikimi është që nisja paralele mund të shkurtojë pritjen e renderimit; ndryshimi i LCP-së duhet matur.

## Matjet

Matjet Lighthouse para/pas nuk u regjistruan, prandaj medianat mbeten bosh. Plotësoji pasi t’i kryesh në të njëjtat kushte.

| Versioni | Commit | Metrika / njësia | Matja 1 | Matja 2 | Matja 3 | Mediana |
| --- | --- | --- | --- | --- | --- | --- |
| Para | `f8d6c3d` | LCP / s | — | — | — | — |
| Pas | lokal, i papërfshirë në commit | LCP / s | — | — | — | — |

## Ndryshimi

- Çfarë ndryshova dhe në cilin skedar: Në `src/app/page.tsx`, leximi i udhëtimeve dhe verifikimi i sesionit nisen paralelisht. Gabimet e tyre trajtohen veçmas, si më parë.
- Çfarë tregojnë matjet dhe çfarë mund të ketë ndikuar në to: Nuk ka ende matje të regjistruara; nuk mund të pohohet nëse LCP u ul.
- Lidhja e provës ose e pamjes pa të dhëna personale: Për t’u shtuar pas auditimit lokal.

## Rasti 1 · Lista mbërrin më shpejt

- Filtri që provova dhe detajet që u hapën: Për t’u provuar pas matjeve; filtro listën dhe hap detajet e një udhëtimi fiktiv.

## Rasti 2 · Pamja mbetet e qëndrueshme

- Pamja në telefon dhe çfarë ndodhi me butonin gjatë ngarkimit: Për t’u kontrolluar në detajet e udhëtimit; mos plotëso pa vëzhgim real.

## Rasti 3 · Optimizimi ruan saktësinë

- Kërkesa fiktive dhe numri i vendeve para/pas pranimit: Për t’u testuar me një udhëtim fiktiv me një vend.
- Çfarë ndodhi kur riprovova veprimin dhe kur hapa një llogari tjetër: Për t’u plotësuar pas provës në dy sesione.
- Çfarë dështoi ose mbeti pa provuar: Gjashtë auditimet Lighthouse dhe provat e rezervimit nuk u kryen këtu.

## Dorëzimi

- Lidhja e Issue-t, pasi ta hapësh: —
- Çfarë korrigjova, nëse kërkoi korrigjim kontrolli: —
