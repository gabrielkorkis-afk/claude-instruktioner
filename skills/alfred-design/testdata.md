# Testa Alfred lokalt med testdata

Den inbyggda webbläsaren är inte inloggad i claude.ai, så kalender, Gmail, arken och databasen är tomma. Så här ser du ändå varje flik med innehåll.

1. Spara Alfreds `index.html` med `read_file` till en mapp i scratchpad, och lägg bilderna (`img/*.jpg`) bredvid.
2. Gör en testkopia och lägg in en felsökningskrok precis före sista `})();` i sidans skript:
   ```js
   window.__dbg = (s) => eval(s);
   ```
   Kroken behövs eftersom Alfreds kod ligger inuti en funktion. Lägg den **bara** i testkopian, aldrig i det som laddas upp.
3. Lägg `testdata.js` bredvid testkopian och servera mappen lokalt (en liten statisk server räcker).
4. Öppna sidan, vänta tills den laddat, och kör i sidan:
   ```js
   (0,eval)(await (await fetch('testdata.js')).text())
   ```
   Svaret ska vara `cal ok | todos ok | train ok | health ok | mail ok | heads ok` och `skola ok | ekonomi ok`.
5. Byt flik med `location.hash = 'uppgifter'` osv. och ta skärmdumpar i 1440×900 och 375×812.

Testdatan är påhittad: kalenderpass för veckan, nio uppgifter, fyra gjorda träningspass, 45 dagars hälsodata, tre mejl, skolhändelser och tre månaders transaktioner. Den visar layouten, inte att siffrorna stämmer mot Gabbes riktiga data.
