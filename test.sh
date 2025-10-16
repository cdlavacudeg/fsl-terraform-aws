#!/bin/bash

echo "Checking rules"

base="prod" 
head="stage"

if [ "$base" = "devel" ]; then
  if [[ "$head" != feature/* && "$head" != bugfix/* ]]; then
    echo "Only feature allowed to merge into devel (got $head)"
    exit 1
  fi
elif [ "$base" = "stage" ]; then
  if [[ "$head" != "devel" ]]; then
    echo "Only devel allowed to merge into stage (got $head)"
    exit 1
  fi
elif [ "$base" = "prod" ]; then
  if [[ "$head" != "stage" ]]; then
    echo "Only stage allowed to merge into prod (got $head)"
    exit 1
  fi
fi

echo "Allowed merge: $head -> $base"
