#!/bin/bash

# just show what options are there
usage() {
  echo "Use options like:"
  echo " -a  => create build (mvn clean package)"
  echo " -i  => install to local repo"
  echo " -s  => run static check (checkstyle/pmd/spotbugs)"
  echo " -t  => run tests (test/coverage)"
  echo " -d  => deploy war to tomcat"
}

# check if pom.xml is there (otherwise maven will not work)
check_pom() {
  if [ ! -f pom.xml ]; then
    echo "pom.xml not found. run this script inside project."
    exit 1
  fi
}

# build
artifact() {
  check_pom
  echo "Building project..."
  mvn clean package
}

# install
install_local() {
  check_pom
  echo "Installing project..."
  mvn install
}

# static code checks
static_check() {
  check_pom
  tool=$1
  if [ "$tool" = "checkstyle" ]; then
    mvn checkstyle:check
  elif [ "$tool" = "pmd" ]; then
    mvn pmd:check
  elif [ "$tool" = "spotbugs" ]; then
    mvn com.github.spotbugs:spotbugs-maven-plugin:4.7.3:check
  else
    echo "give tool name: checkstyle / pmd / spotbugs"
  fi
}

# tests
run_tests() {
  check_pom
  if [ "$1" = "test" ]; then
    mvn test
  elif [ "$1" = "coverage" ]; then
    mvn clean test jacoco:report
  else
    echo "use test or coverage"
  fi
}

# deploy
deploy() {
  check_pom
  war=$(ls target/*.war 2>/dev/null | head -n1)
  if [ -z "$war" ]; then
    echo "no war found. build first."
    exit 1
  fi
  if [ -z "$TOMCAT_HOME" ]; then
    echo "set TOMCAT_HOME path first"
    exit 1
  fi
  cp "$war" "$TOMCAT_HOME/webapps/"
  echo "deployed $war"
}

# main
if [ $# -eq 0 ]; then
  usage
  exit 0
fi

while getopts "ais:t:dh" opt; do
  case $opt in
    a) artifact ;;
    i) install_local ;;
    s) static_check "$OPTARG" ;;
    t) run_tests "$OPTARG" ;;
    d) deploy ;;
    h) usage ;;
  esac
done