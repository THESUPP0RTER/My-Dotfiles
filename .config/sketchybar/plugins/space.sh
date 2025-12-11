#!/bin/bash

# Handle mouse clicks on space items
# $NAME will be something like "space.1", "space.2", etc.
if [ "$SENDER" = "mouse.clicked" ]; then
  # Extract workspace ID from the item name (e.g., "space.1" -> "1")
  WORKSPACE=$(echo "$NAME" | sed 's/space\.//')

  # Switch to the workspace using aerospace
  aerospace workspace "$WORKSPACE"
fi
