SRC ?= ..

.PHONY: thumbs serve build check

thumbs:          ## regenerate card thumbnails from the project repos in $(SRC)
	scripts/thumbs.sh $(SRC)

serve:           ## local preview at http://localhost:4000 (needs a recent Ruby + bundler)
	bundle exec jekyll serve --livereload

build:
	bundle exec jekyll build

check:           ## public-safety checks on tracked files
	@! git grep -nIE '/Users/|/home/|@gmail\.com|Co-Authored-By|Generated with' -- . ':!Makefile' || (echo "check failed" && false)
	@echo "check passed"
