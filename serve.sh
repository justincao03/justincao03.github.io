#!/usr/bin/env bash
# Local preview: http://localhost:4000
set -e
source /home/zcao24/miniconda3/etc/profile.d/conda.sh
conda activate jekyll
export PATH="/home/zcao24/miniconda3/envs/jekyll/bin:$PATH"
exec bundle exec jekyll serve --livereload "$@"
