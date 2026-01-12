--INNER JOIN (Spajanje)
SELECT g.Naziv AS NazivGrada, d.Naziv AS NazivDrzave
FROM Grad AS g
INNER JOIN Drzava AS d
ON g.DrzavaID = d.IDDrzava

--Filtriranje i sortiranje
SELECT g.Naziv AS NazivGrada, d.Naziv AS NazivDrzave
FROM Grad AS g
INNER JOIN Drzava AS d
ON g.DrzavaID = d.IDDrzava
WHERE g.Naziv LIKE 'S%' OR g.Naziv LIKE 'Z%'
ORDER BY NazivDrzave DESC

--Dohvatiti imena i prezimena svih kupaca i uz svakog ispisati naziv grada.
SELECT k.Ime AS ImeKupca, k.Prezime AS PrezimeKupca, g.Naziv AS NazivGrada
FROM Kupac AS k
INNER JOIN Grad AS g
ON k.GradID = g.IDGrad

--Dohvatiti imena i prezimena svih kupaca i uz svakog ispisati naziv grada i države.
SELECT k.Ime AS ImeKupca, k.Prezime AS PrezimeKupca, g.Naziv AS NazivGrada, d.Naziv AS NazivDrzave
FROM Kupac AS k
INNER JOIN Grad AS g ON k.GradID = g.IDGrad
INNER JOIN Drzava AS d ON g.DrzavaID = d.IDDrzava

--Funkcije i grupiranje
SELECT 
		MIN(CijenaBezPDV) AS NajnizaCijena,
		MAX(CijenaBezPDV) AS NajvisaCijena,
		AVG(CijenaBezPDV) AS ProsjecnaCijena
	FROM Proizvod
	WHERE CijenaBezPDV > 0 

SELECT * FROM Kupac WHERE Telefon IS NULL
SELECT Ime, ISNULL(Telefon, 0) AS Telefon FROM Kupac WHERE Telefon IS NULL



--Vratite broj svih proizvoda.
SELECT COUNT(*) AS BrojProizvoda FROM Proizvod

--Vratite broj proizvoda koji imaju definiranu boju.
SELECT COUNT(Boja) AS BrojProizvodaSBojom FROM Proizvod

--Vratite najvišu cijenu proizvoda.
SELECT MAX(CijenaBezPDV) AS NajvisaCijena FROM Proizvod

--Vratite prosječnu cijenu proizvoda iz potkategorije 16.
SELECT AVG(CijenaBezPDV) AS ProsjecnaCijenaPotkategorije16
	FROM Proizvod WHERE PotkategorijaID = 16

--Vratite datume najstarijeg i najnovijeg računa izdanog kupcu 131.
SELECT MIN(DatumIzdavanja) AS NajstarijiRacun, MAX(DatumIzdavanja) AS NajnovijiRacun FROM Racun WHERE KupacID = 131


SELECT 
Boja, COUNT(*) AS BrojProizvoda
FROM Proizvod
WHERE Boja IS NOT NULL
GROUP BY Boja

SELECT
Boja, PotkategorijaID, COUNT(*) AS Kolicina
FROM Proizvod
GROUP BY Boja, PotkategorijaID
ORDER BY Boja, PotkategorijaID


--Ispišite sve boje proizvoda i pokraj svake napišite koliko proizvoda ima tu boju.
SELECT Boja, COUNT(*) AS Kolicina FROM Proizvod GROUP BY Boja

--Promijenite prethodni upit tako da sortirate padajuće prema broju proizvoda.
SELECT Boja, COUNT(*) AS Kolicina FROM Proizvod GROUP BY Boja ORDER BY Kolicina DESC

--Promijenite prethodni upit tako da isključite nedefiniranu boju.
SELECT Boja, COUNT(*) AS Kolicina FROM Proizvod WHERE Boja IS NOT NULL GROUP BY Boja ORDER BY Kolicina DESC

--Ispišite koliko proizvoda svake boje ima u svakoj od potkategorija. Sortirajte prema potkategoriji i prema boji.
SELECT Boja, PotkategorijaID, COUNT(*) AS Kolicina FROM Proizvod WHERE Boja IS NOT NULL GROUP BY Boja, PotkategorijaID 

--Promijenite prethodni upit tako da ispišete 10 kategorija i boja s najviše proizvoda.
SELECT TOP(10) Boja, PotkategorijaID, COUNT(*) AS Kolicina FROM Proizvod WHERE Boja IS NOT NULL GROUP BY Boja, PotkategorijaID
--HAVING COUNT(*) > 14 
ORDER BY Kolicina DESC

--Ispišite sve boje koje imaju više od 40 proizvoda.
SELECT Boja, COUNT(*) AS Kolicina FROM Proizvod WHERE Boja IS NOT NULL GROUP BY Boja HAVING COUNT(*) > 40

--Ispišite nazive svih potkategorija koje sadržavaju više od 10 proizvoda.
SELECT PotkategorijaID, COUNT(*) AS Kolicina FROM Proizvod GROUP BY PotkategorijaID HAVING COUNT(*) > 10


--PRAZNICI YAAAAAY
--Za sve račune izdane 01.08.2002. i plaćene American Expressom ispisati njihove ID-eve i brojeve te ime i prezime i grad kupca, ime i prezime komercijaliste te broj i podatke o isteku kreditne kartice. Rezultate sortirati prema prezimenu kupca.
SELECT r.IDRacun, r.BrojRacuna, ku.Ime AS ImeKupca, ku.Prezime AS PrezimeKupca, g.Naziv AS NazivGrada, kom.Ime AS ImeKomercijaliste, kom.Prezime AS PrezimeKomercijaliste, kk.Broj AS BrojKartice, kk.IstekGodina, kk.IstekMjesec
FROM Racun AS r
INNER JOIN Kupac AS ku ON r.KupacID = ku.IDKupac
INNER JOIN Grad AS g ON ku.GradID = g.IDGrad
INNER JOIN Komercijalist AS kom ON r.KomercijalistID = kom.IDKomercijalist
INNER JOIN KreditnaKartica as kk ON r.KreditnaKarticaID = kk.IDKreditnaKartica
WHERE r.DatumIzdavanja = '20020801' AND kk.Tip = 'American Express'
ORDER BY ku.Prezime

--Ispisati nazive proizvoda koji su na nekoj stavci računa prodani u više od 35 komada. Svaki proizvod navesti samo jednom.
SELECT DISTINCT pro.Naziv FROM Proizvod AS pro
INNER JOIN Stavka AS st ON pro.IDProizvod = st.ProizvodID
GROUP BY pro.Naziv, st.Kolicina HAVING st.Kolicina > 35

--Promijenite prethodni upit tako da umjesto ID potkategorije ispišete njen naziv.
SELECT pkat.Naziv, COUNT(*) AS Kolicina FROM Proizvod AS pro
INNER JOIN Potkategorija AS pkat ON pro.PotkategorijaID = pkat.IDPotkategorija
GROUP BY pkat.Naziv HAVING COUNT(*) > 10

--Ispišite nazive svih kategorija i pokraj svake napišite koliko potkategorija je u njoj.
SELECT kat.Naziv, COUNT(pkat.KategorijaID) AS BrojKategorija FROM Kategorija AS kat
INNER JOIN Potkategorija AS pkat ON kat.IDKategorija = pkat.KategorijaID
GROUP BY kat.Naziv

--Ispišite nazive svih kategorija i pokraj svake napišite koliko proizvoda je u njoj.
SELECT DISTINCT kat.Naziv, COUNT(pro.PotkategorijaID) AS BrojProizvoda FROM Kategorija AS kat
INNER JOIN Potkategorija AS pkat ON kat.IDKategorija = pkat.KategorijaID
INNER JOIN Proizvod AS pro ON pro.PotkategorijaID = pkat.IDPotkategorija
GROUP BY kat.Naziv

--Ispišite sve različite cijene proizvoda i napišite koliko proizvoda ima svaku cijenu.
SELECT DISTINCT pro.CijenaBezPDV AS Cijena, COUNT(*) AS KolicinaProizvoda FROM Proizvod AS pro
GROUP BY pro.CijenaBezPDV

--Ispišite koliko je računa izdano koje godine.
SELECT DISTINCT YEAR(DatumIzdavanja) AS GodinaIzdavanja, COUNT(*) AS IzdanoRacuna FROM Racun
GROUP BY YEAR(DatumIzdavanja) ORDER BY GodinaIzdavanja

--Ispišite brojeve svih račune izdane kupcu 377 i pokraj svakog ispišite ukupnu cijenu po svim stavkama.
SELECT r.BrojRacuna, SUM(s.UkupnaCijena) AS UknupniIznos FROM Racun AS r
INNER JOIN Stavka AS s ON s.RacunID = r.IDRacun
WHERE KupacID = 377
GROUP BY r.BrojRacuna

--Ispišite ukupno zarađene iznose i broj prodanih primjeraka za svaki od ikad prodanih proizvoda.
SELECT pro.Naziv, SUM(s.UkupnaCijena) AS UkupniIznos, SUM(s.Kolicina) AS UkupnoProdano FROM Proizvod AS pro
INNER JOIN Stavka AS s ON pro.IDProizvod = s.ProizvodID
GROUP BY pro.Naziv

--Ispišite ukupno zarađene iznose za svaki od proizvoda koji je prodan u više od 2000 primjeraka.
SELECT pro.Naziv, SUM(s.UkupnaCijena) AS UkupniIznos FROM Proizvod AS pro
INNER JOIN Stavka AS s ON pro.IDProizvod = s.ProizvodID
GROUP BY pro.Naziv
HAVING SUM(s.Kolicina) > 2000

--Ispišite ukupno zarađene iznose za svaki od proizvoda koji je prodan u više od 2.000 primjeraka ili je zaradio više od 2.000.000 dolara.
SELECT pro.Naziv, SUM(s.UkupnaCijena) AS UkupniIznos FROM Proizvod AS pro
INNER JOIN Stavka AS s ON pro.IDProizvod = s.ProizvodID
GROUP BY pro.Naziv
HAVING SUM(s.Kolicina) > 2000 OR SUM(s.UkupnaCijena) > 2000000