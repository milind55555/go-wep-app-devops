#Base image
FROM golang:1.22.5 AS base 

#Working directory in container
WORKDIR /app

#Copy go.mod
COPY go.mod .

#Run go mod download
RUN go mod download

#Copy all source code in container
COPY . .

#Build
RUN go build -o main .

#Final Stage - Distroless image
FROM gcr.io/distroless/base

#Copy source files
COPY --from=base /app/main .


#Copy static files
COPY --from=base /app/static ./static

#Expose port
EXPOSE 8080

#Run application
CMD [ "./main" ]
