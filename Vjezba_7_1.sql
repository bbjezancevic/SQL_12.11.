SELECT 
		Naziv,
		Boja,
		CijenaBezPDV
FROM Proizvod
WHERE CijenaBezPDV > 
	(SELECT AVG(CijenaBezPDV)  --podupit koji vraća vrijednost 631.7002 
	 FROM Proizvod)
ORDER BY 
		CijenaBezPDV DESC

--Konstantni:
	SELECT Naziv,
		(
			SELECT COUNT(*) 
			FROM Proizvod
		) AS BrojProizvoda
	FROM Proizvod

--Korelirani:
	SELECT TOP 5 Naziv,
	(
		SELECT SUM(s.Kolicina) 
		FROM Stavka AS s
	WHERE s.ProizvodID =p.IDProizvod
	) AS Prodano
	FROM Proizvod AS p
	ORDER BY Prodano DESC
  
  --Konstatni:
	SELECT 
		Naziv
	FROM Proizvod
	WHERE CijenaBezPDV > 
	(
		SELECT AVG(CijenaBezPDV) 
		FROM Proizvod
	)

--Korelirani s operatorom uspoređivanja:
	SELECT *
	FROM Kupac AS k
	WHERE 
	(
		SELECT COUNT(*) 
		FROM Racun AS r
 		WHERE r.KupacID =k.IDKupac
	) >= 27

--Konstantni s operatorom IN:
	SELECT *
	FROM Proizvod AS p
	WHERE IDProizvod IN 
	(
		SELECT DISTINCT 	
		s.ProizvodID
		FROM Stavka AS s
	)
--Korelirani s operatorom EXISTS:
	SELECT *
	FROM Proizvod AS p
	WHERE EXISTS
	(
		SELECT * 
		FROM Stavka AS s
		WHERE s.ProizvodID =p.IDProizvod
	)



--Ispišite sve potkategorije i za svaku ispišite broj proizvoda u njoj.
SELECT IDPotkategorija, 
(
	SELECT COUNT(*)
	FROM Proizvod AS p
	WHERE p.PotkategorijaID = pkat.IDPotkategorija
) AS KolicinaProizvoda
FROM Potkategorija AS pkat

--Riješite prethodni zadatak pomoću spajanja.
SELECT pkat.IDPotkategorija, COUNT(*) AS KolicinaProizvoda FROM Potkategorija AS pkat
INNER JOIN Proizvod AS p ON p.PotkategorijaID = pkat.IDPotkategorija
GROUP BY pkat.IDPotkategorija

--Ispišite sve kategorije i za svaku ispišite broj proizvoda u njoj.
SELECT kat.IDKategorija,
(
	SELECT COUNT(p.IDProizvod)
	FROM Proizvod AS p, Potkategorija AS pkat
	WHERE pkat.IDPotkategorija = p.PotkategorijaID AND pkat.KategorijaID = kat.IDKategorija
)
FROM Kategorija AS kat

--Ispišite sve proizvode i pokraj svakog ispišite zarađeni iznos, od najboljih prema lošijim.
SELECT p.Naziv,
(
	SELECT SUM(st.UkupnaCijena)
	FROM Stavka AS st
	WHERE st.ProizvodID = p.IDProizvod
) AS UkupnaZarada
FROM Proizvod AS p
ORDER BY UkupnaZarada DESC

--Dohvatite sve proizvode, uz svaki proizvod ispišite prosječnu cijenu svih proizvoda te razliku prosječne cijene svih proizvoda i cijene tog proizvoda. U obzir uzmite samo proizvode s cijenom većom od nule.
SELECT Naziv,
(
	SELECT AVG(CijenaBezPDV)
	FROM Proizvod
	WHERE CijenaBezPDV > 0
) AS ProsjecnaCijena,
(
	SELECT AVG(CijenaBezPDV)
	FROM Proizvod
	WHERE CijenaBezPDV > 0 
) - CijenaBezPDV AS RazlikaProsjecneCijene
FROM Proizvod
WHERE CijenaBezPDV > 0

--Dohvatite imena i prezimena 5 komercijalista koji su izdali najviše računa.
SELECT TOP 5 kom.Ime, kom.Prezime,
(
	SELECT COUNT(*)
	FROM Racun AS r
	WHERE r.KomercijalistID = kom.IDKomercijalist
) AS UkupnoRacuna
FROM Komercijalist AS kom
ORDER BY UkupnoRacuna DESC

--Dohvatite imena i prezimena 5 najboljih komercijalista po broju realiziranih računa te uz svakog dohvatite i iznos prodane robe.
SELECT TOP 5 kom.Ime, kom.Prezime,
(
	SELECT COUNT(*)
	FROM Racun AS r
	WHERE r.KomercijalistID = kom.IDKomercijalist
) AS UkupnoRacuna,
(
	SELECT SUM(s.UkupnaCijena)
	FROM Stavka AS s
	INNER JOIN Racun AS r ON s.RacunID = r.IDRacun
	WHERE kom.IDKomercijalist = r.KomercijalistID
) AS UkupniIznosProdaneRobe
FROM Komercijalist AS kom
ORDER BY UkupnoRacuna DESC

--Dohvatite sve boje proizvoda. Uz svaku boju pomoću podupita dohvatite broj proizvoda u toj boji.
SELECT pro.Boja,
(
	SELECT COUNT(*)
	FROM Proizvod AS pr
	WHERE pro.Boja = pr.Boja
) AS BrojProizvoda
FROM Proizvod AS pro
GROUP BY pro.Boja
ORDER BY BrojProizvoda DESC

--Dohvatite imena i prezimena svih kupaca iz Frankfurta i uz svakog ispišite broj računa koje je platio karticom, od višeg prema nižem.
SELECT ku.Ime, ku.Prezime,
(
	SELECT COUNT(*)
	FROM Racun AS r
	WHERE r.KupacID = ku.IDKupac AND KreditnaKarticaID IS NOT NULL
) AS BrojRacuna
FROM Kupac AS ku
INNER JOIN GRAD AS g ON ku.GradID = g.IDGrad
WHERE g.Naziv = 'Frankfurt'
ORDER BY BrojRacuna DESC

--Upit u FROM dijelu je privremena tablica
SELECT Podaci.PotkategorijaID, Podaci.Boja, Podaci.Kolicina
FROM (
    SELECT PotkategorijaID, Boja, COUNT(*) AS Kolicina
    FROM Proizvod
    WHERE PotkategorijaID IS NOT NULL
    GROUP BY PotkategorijaID, Boja
) AS Podaci
WHERE Podaci.Kolicina > 10
ORDER BY Podaci.Kolicina DESC;

GO
DECLARE @ime nvarchar(50)
SET @ime = 'Ana'
SELECT @ime
PRINT @ime

GO
DECLARE @prodano int
SET @prodano = (SELECT SUM(Kolicina) FROM Stavka)

GO
DECLARE @NazivProizvoda nvarchar(50)
DECLARE @BojaProizvoda nvarchar(50)
SELECT 
	@NazivProizvoda = p.Naziv,
	@BojaProizvoda = p.Boja
FROM Proizvod AS p WHERE p.IDProizvod = 741
SELECT @NazivProizvoda
PRINT @BojaProizvoda

GO

--DZ

--Vratite sve proizvode čija je cijena pet ili više puta veća od prosjeka.
SELECT *
FROM Proizvod
WHERE CijenaBezPDV >= 5 * 
(
	SELECT AVG(CijenaBezPDV)
	FROM Proizvod
)

--Vratite sve proizvode koji su prodavani, ali u količini manjoj od 5.
SELECT *
FROM Proizvod AS pro
WHERE
(
	SELECT SUM(st.Kolicina)
	FROM Stavka AS st
	WHERE st.ProizvodID = pro.IDProizvod
) < 5

--Vratite sve proizvode koji nikad nisu prodani:
	--Pomoću IN ili NOT IN
SELECT *
FROM Proizvod AS pro
WHERE pro.IDProizvod NOT IN
(
	SELECT st.ProizvodID
	FROM Stavka AS st
)
ORDER BY pro.Naziv

	--Pomoću EXISTS ili NOT EXISTS
SELECT *
FROM Proizvod AS pro
WHERE NOT EXISTS
(
	SELECT *
	FROM Stavka AS st
	WHERE st.ProizvodID = pro.IDProizvod
)
ORDER BY pro.Naziv

	--Pomoću spajanja
SELECT pro.*
FROM Proizvod AS pro
LEFT JOIN Stavka AS st ON st.ProizvodID = pro.IDProizvod
WHERE st.ProizvodID IS NULL
ORDER BY pro.Naziv

--Vratite količinu zarađenog novca za svaku boju proizvoda.
SELECT Podaci.Boja, SUM(Podaci.UkupnaCijena) AS ZaradaPoBoji
FROM
(
	SELECT pro.Boja, st.UkupnaCijena
	FROM Proizvod AS pro, Stavka AS st
	WHERE pro.IDProizvod = st.ProizvodID
) AS Podaci
GROUP BY Podaci.Boja

--Vratite količinu zarađenog novca za svaku boju proizvoda, ali samo za one boje koje su zaradile više od 20.000.000.
SELECT Podaci.Boja, SUM(Podaci.UkupnaCijena) AS ZaradaPoBoji
FROM
(
	SELECT pro.Boja, st.UkupnaCijena
	FROM Proizvod AS pro, Stavka AS st
	WHERE pro.IDProizvod = st.ProizvodID
) AS Podaci
GROUP BY Podaci.Boja
HAVING SUM(Podaci.UkupnaCijena) > 20000000

--Vratiti sve proizvode koji imaju dodijeljenu potkategoriju i koji su prodani u količini većoj od 5000. Uz svaki proizvod vratiti prodanu količinu i naziv kategorije.
SELECT pro.*,
(
	SELECT SUM(st.Kolicina)
	FROM Stavka AS st
	WHERE st.ProizvodID = pro.IDProizvod
) AS ProdanaKolicina, kat.Naziv
FROM Proizvod AS pro
INNER JOIN Potkategorija AS pkat ON pkat.IDPotkategorija = pro.PotkategorijaID
INNER JOIN Kategorija AS kat ON kat.IDKategorija = pkat.KategorijaID
WHERE
(
	SELECT SUM(st.Kolicina)
	FROM Stavka AS st
	WHERE st.ProizvodID = pro.IDProizvod
) > 5000 AND
EXISTS
(
	SELECT *
	FROM Potkategorija AS pkat
	WHERE pkat.IDPotkategorija = pro.PotkategorijaID
)
