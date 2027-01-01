package main

import (
	"bufio"
	"fmt"
	"os"
	"time"

	qrcode "github.com/skip2/go-qrcode"
)

func main() {
	fmt.Print("Enter text: ")

	input, err := bufio.NewReader(os.Stdin).ReadString('\n')
	if err != nil {
		panic(err)
	}

	if input == "\n" {
		panic(fmt.Errorf("empty input"))
	}

	err = qrcode.WriteFile(input[:len(input)-1], qrcode.Medium, 512, "/tmp/qr.png")
	if err != nil {
		panic(err)
	}

	// overwrite entire input variable with the new value to flush the buffer and avoid any potential memory leaks
	input = ""
	time.Sleep(10 * time.Second)
	os.Remove("/tmp/qr.png")
}
