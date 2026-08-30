.ONESHELL:
.PHONY: all clean build

# Cible par défaut
all: build

# Tell LaTeX to look in the root and src directories
export TEXINPUTS := .:./src:

# Cible générique de compilation
build:
	@echo "Création de l'environnement de build pour l'exemple..."
	mkdir -p build
	mkdir -p output
	
	@echo "Compilation du template..."
	# Since we are in the root directory, output to "build" and compile "src/main.tex"
	pdflatex --shell-escape -output-directory=build src/main.tex
	pdflatex --shell-escape -output-directory=build src/main.tex
	
	@echo "Export du PDF final..."
	cp build/main.pdf output/main.pdf
	@echo "Terminé ! PDF disponible dans output/main.pdf"

clean:
	@echo "Nettoyage des fichiers générés..."
	rm -rf build output