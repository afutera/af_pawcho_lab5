#FROM scratch AS build
FROM node:25.9-alpine AS build
#ADD alpine-minirootfs-3.23.3-aarch64.tar.gz /

WORKDIR /usr/budowanie-projektu
COPY node .

RUN node --build-sea build-config.json
CMD ["/usr/budowanie-projektu/lab5-server 1.0.0"] #do testu budowania

#Problem - mam zbudowac aplikacje w dowolnym jezyku na obraz bazowy nginx. Nginx jest serwerem do stron statycznych i ma co najwyżej opcje reverse proxy.
#Reverse proxy wymagaloby 2 kontenerow (sprzeczne z zadaniem) albo 2 procesow w 1 kontenerze (sprzeczne z idea kontenerow, jeśli da się rozlaczyc te procesy).
#Calkowite ignorowanie nginx tez nie jest poprawne, bo kontener nie powinien zawierac nic, czego nie potrzebuje.
#Dobra opcja nie istnieje.

FROM nginx:1.29.8-alpine AS final
ARG VERSION=1.0.0

#Curl do healthchecka
RUN apk add --update curl &&\
rm -rf /var/cache/apk

COPY --from=build /usr/budowanie-projektu/lab5-server /usr/lab5/lab5-server
ARG VERSION
ENV LAB5_VERSION=${VERSION}
EXPOSE 3002
HEALTHCHECK --interval=10s --timeout=1s \
	CMD curl -f http://localhost:3002/ || exit 1

ENTRYPOINT ["sh /usr/lab5/lab5-server $LAB5_VERSION"]


