package main

import (
	"fmt"
	"github.com/gin-gonic/gin"
)

func main() {
	// Create a new Gin router
	r := gin.Default()

	port := ":3300"
	// Define a route
	r.GET("/", func(c *gin.Context) {
		c.String(200, "Server is running on port %s\n", port)
	})

	// Log the message when the server starts
	fmt.Printf("Server is running on port %s\n", port)

	// Run the server
	r.Run(port)
}
