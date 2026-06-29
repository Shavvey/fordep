#!/usr/bin/awk -f

function strip_dir(filename) {
  sub(/\/?([^\/]+\/)*/, "", filename)
  return sprintf("%s", filename)
}

# Create module mapping based on use <id> statement
tolower($0) ~ /.*use.+/ && tolower($0) !~ /.*!.*/ {
  name = FILENAME
  mod = tolower($2)".mod"
  name = strip_dir(name)
  include[name] = mod
}

# Create module map

END{
  for (i in include) {
    printf("%s: %s\n", i, include[i])  
  }
}

