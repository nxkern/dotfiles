package main

import (
	"bytes"
	"fmt"
	"io/fs"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
)

type openProject interface {
	Read() error
	Output() []string
	Ignore(path string) bool
}

type projectsData struct {
	projects []string
}

var listIgnore = []string{
	".local",
	"go/pkg",
	"node_modules",
	".cache",
	".git",
}

func (prj *projectsData) Read() error {
	home, err := os.UserHomeDir()
	if err != nil {
		return fmt.Errorf("error get home: [%v]", err)
	}
	pathProject := fmt.Sprintf("%s/Documents/code", home)
	if err := filepath.WalkDir(pathProject, func(path string, d fs.DirEntry, err error) error {
		if d.IsDir() && prj.Ignore(path) {
			return filepath.SkipDir
		}

		if strings.Contains(path, "flake.nix") {
			prj.projects = append(prj.projects, path)
		}
		return nil
	}); err != nil {
		return fmt.Errorf("error: %v", err)
	}
	return nil
}

func (prj *projectsData) Ignore(path string) bool {
	for _, pathIgnore := range listIgnore {
		if strings.Contains(path, pathIgnore) {
			return true
		}
	}
	return false
}

func (prj *projectsData) Output() []string {
	return prj.projects
}

func main() {
	var projects openProject = &projectsData{}

	if err := projects.Read(); err != nil {
		fmt.Fprintf(os.Stderr, "error: [%v]", err)
		os.Exit(1)
	}
	var newList = make([]string, 0, len(projects.Output()))

	for _, folder := range projects.Output() {
		newList = append(newList, filepath.Base(filepath.Dir(folder)))
	}
	cmd := exec.Command("fuzzel", "-d", "-p", "Project: ")
	cmd.Stdin = strings.NewReader(strings.Join(newList, "\n"))
	var out bytes.Buffer
	cmd.Stdout = &out
	err := cmd.Run()
	if err != nil {
		return
	}
	selected := strings.TrimSpace(out.String())
	if selected == "" {
		return
	}

	var targetDir string
	for _, folder := range projects.Output() {
		dirAbs := filepath.Dir(folder)
		if filepath.Base(dirAbs) == selected {
			targetDir = dirAbs
			break
		}
	}

	if targetDir == "" {
		fmt.Fprintf(os.Stderr, "Error:'%s'", selected)
		os.Exit(1)
	}
	shell := os.Getenv("SHELL")
	if shell == "" {
		shell = "/bin/sh"
	}

	cmdKitty := exec.Command("kitty", "--app-id", "kitty-project", "--directory", targetDir, shell, "-ic", "nvim; exec "+shell)
	cmdKitty.Stderr = os.Stderr
	cmdKitty.Stdout = os.Stdout
	if err = cmdKitty.Start(); err != nil {
		fmt.Fprintf(os.Stderr, "error launch terminal: [%v]\n", err)
		os.Exit(1)
	}
}
