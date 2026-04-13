#Programowanie aplikacji w chmurze obliczeniowej laboratorium 4
##Jak zbudować i uruchomić
1. Umieść folder "node" i plik "Dockerfile" tego repozytorium w tym samym folderze.

2. Zbuduj obraz: 

docker build --target final --build-arg VERSION=1.2.3 -t lab5:test .

3. Uruchom: 

docker run -p 8014:3002 --name lab5cont4 lab5:test
Czasami kontener nie może znaleźć pliku wykonywalnego. Jeśli zmieni się entrypoint na /bin/sh i uruchomi plik ręcznie, to działa.
![alt text](image.png)

4. Sprawdzić wynik healthchecka: docker ps

Opcjonalnie sprawdzić działanie serwra w przeglądarce
![alt text](dziala.png)

