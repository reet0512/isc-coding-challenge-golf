ARG IMAGE=intersystems/iris-community:latest-em
FROM $IMAGE

WORKDIR /home/irisowner/dev

COPY . .

RUN iris start IRIS \
    && iris merge IRIS merge.cpf \
    && iris session IRIS < iris.script \
    && iris stop IRIS quietly
