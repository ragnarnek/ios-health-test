# Health test (iPhone)

Majhna testna aplikacija z enim zaslonom. Pove samo eno stvar: ali aplikacija, podpisana z **brezplačnim Apple ID**
prek AltStore ali SideStore, lahko bere Apple Health. Samo bere, nič ne zapiše in nič ne pošlje po internetu.

A tiny one-screen test app. It answers one question: can an app signed with a **free Apple ID** through AltStore or
SideStore read Apple Health? It only reads, writes nothing and sends nothing over the internet.

## Slovensko – koraki za prijatelja z iPhonom

1. Na računalniku namesti **AltServer** (altstore.io), na iPhone pa **AltStore** z svojim Apple ID.
2. Prenesi `HealthTest.ipa` (Arne ti jo pošlje) na iPhone, odpri AltStore → **My Apps** → **+** → izberi datoteko.
3. Če iPhone vpraša: **Nastavitve → Splošno → VPN in upravljanje naprav** → zaupaj svojemu Apple ID.
   Če iPhone zahteva **Developer Mode**: **Nastavitve → Zasebnost in varnost → Developer Mode** → vklopi in ponovno zaženi.
4. Odpri **Health test** → **Preveri Apple Health** → vklopi vse vrstice → **Dovoli**.
5. Naredi posnetek zaslona in ga pošlji Arnetu.

Kako prebrati rezultat:
- **NE DELA** ali napaka z besedo *entitlement* → brezplačen Apple ID tega ne dovoli.
- **Koraki: 0** → ne dela (iPhone sam šteje korake, zato bi morala biti številka večja od 0).
- **Koraki: več kot 0** → dela. Če v oklepaju piše *Connect* ali *Garmin*, pridejo tudi Garminovi podatki.

## English – steps for a friend with an iPhone

1. Install **AltServer** (altstore.io) on a computer and **AltStore** on the iPhone with your own Apple ID.
2. Put `HealthTest.ipa` (Arne sends it) on the iPhone, open AltStore → **My Apps** → **+** → pick the file.
3. If asked: **Settings → General → VPN & Device Management** → trust your Apple ID.
   If iOS asks for **Developer Mode**: **Settings → Privacy & Security → Developer Mode** → turn on and restart.
4. Open **Health test** → **Check Apple Health** → turn on all rows → **Allow**.
5. Take a screenshot and send it to Arne.

How to read the result:
- **DOES NOT WORK** or an error with the word *entitlement* → a free Apple ID does not allow it.
- **Steps: 0** → does not work (the iPhone counts steps by itself, so the number should be above 0).
- **Steps: more than 0** → it works. If the brackets show *Connect* or *Garmin*, Garmin data comes through too.

Note: stock SideStore is known to drop the HealthKit entitlement (see the source below), so test with **AltStore**
first. A SideStore result is useful too, but a failure there does not mean AltStore fails.

## Build (for Arne)

GitHub → **Actions** → **Build HealthTest.ipa** → **Run workflow**. When it ends, download **HealthTest-ipa** at the
bottom of the run page (kept 14 days). In the log step *Add the HealthKit entitlement*, the line
`com.apple.developer.healthkit` must appear.

## Sources (stage 0 check, 27. 11. 2026)
- Apple capability table: https://developer.apple.com/help/account/reference/supported-capabilities-ios
- SideStore drops HealthKit unless patched: https://github.com/scootsy/HIIT/pull/16
- An earlier AltStore HealthKit spike (no result published): https://github.com/cjwillin/health-ios
