# Use a pre-built Linux image that has C++ (GCC) installed
FROM gcc:latest

# Set the working directory inside the container to /usr/src/app
WORKDIR /usr/src/app

# Copy the current folder (your PC) to the container folder
COPY . .

# Compile the C++ code
RUN g++ -o myapp main.cpp

# The command to run when the container starts
CMD ["./myapp"]