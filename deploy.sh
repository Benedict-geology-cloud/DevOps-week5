#!/bin/bash
log_file=$1
app=$2
env=$3
errors=$(grep -c "ERROR" $log_file)
warnings=$(grep -c "WARNING" $log_file)
echo "Errors: $errors, Warnings: $warnings"
if [ $errors -gt 0 ]; then
  echo "❌ STOP! Too many errors."
  exit 1
else
  echo "✅ Logs clean. Deploying $app to $env..."
fi
