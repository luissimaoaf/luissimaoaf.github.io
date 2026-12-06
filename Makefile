SRC ?= ..

.PHONY: thumbs serve build check

thumbs:          ## regenerate card thumbnails from the project repos in $(SRC)
	scripts/thumbs.sh $(SRC)

serve:           ## local preview at http://localhost:4000 (needs a recent Ruby + bundler)
	bundle exec jekyll serve --livereload

build:
	bundle exec jekyll build

check:           ## public-safety checks on tracked files
	@! git grep -nIE '/Users/|/home/|Co-Authored-By|Generated with' -- . ':(exclude)Makefile' || (echo "check failed" && false)
	@! git grep -nIE '@gmail\.com' -- . ':(exclude)Makefile' ':(exclude)_config.yml' || (echo "email outside _config.yml" && false)
	@echo "check passed"
