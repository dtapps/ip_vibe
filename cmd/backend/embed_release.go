//go:build release

package main

import "embed"

//go:embed templates static
var embeddedFiles embed.FS
