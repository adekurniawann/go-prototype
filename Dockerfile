ARG TARGET_PORT
ARG IMAGE_BUILDER
# Use the official Golang image with Alpine Linux as the base image
FROM $IMAGE_BUILDER AS builder

# Set the current working directory inside the container
WORKDIR /app

# Copy the Go modules files
COPY go.mod go.sum ./

# Download and install Go dependencies
RUN go mod download

# Copy the rest of the application source code
COPY . .

# Build the Go application
RUN go build -o main .

# Use a minimal base image to reduce the image size
FROM alpine:latest

# Set the current working directory inside the container
WORKDIR /app

# Copy the built executable from the builder stage
COPY --from=builder /app/main .

# Expose the port that the application runs on
EXPOSE $TARGET_PORT

# Command to run the executable
CMD ["./main"]
