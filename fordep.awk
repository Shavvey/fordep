#!/usr/bin/awk -f

function strip_dir(filename) {
  sub(/\/?([^\/]+\/)*/, "", filename)
  return sprintf("%s", filename)
}

function sub_ext(filename, subext) {
  sub(/\..*/, subext, filename)
}

# Look for a "use" statement that is not apart of a comment
tolower($1) ~ /[^!]*use/ {
  name = FILENAME
  mod = tolower($2)".mod"
  name = strip_dir(name)
  # Map of source file names and all the modules they import
  include[name] = mod
}

tolower($1) == "module" && tolower($0) !~ /[^!]+(subroutine|procedure|function).*/ {
  name = FILENAME
  mod = tolower($2)".mod"
  name = strip_dir(name)
  module[name] = mod
}

# Create module map

END{
  printf("::INCLUDES::\n")
  for (i in include) {
    printf("%s: %s\n", i, include[i])  
  }
  
  printf("::MODULES::\n")
  for (m in module) {
    printf("%s: %s\n", m, module[m])
  }

  printf("::SOURCE MAP::\n") 

  for (i in include) {
    for (m in module) {
      if (module[m] == include[i]) {
        printf("%s: %s\n", i, m)   
      }
    }
  }
}

