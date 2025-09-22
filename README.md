# Parts ↔ Products Sync (Salesforce DX Project)

## Overview
Synchronizes Parts (custom object) with Products (standard object).

## Deployment
sfdx force:source:deploy -p force-app

## Scheduling
Run in Execute Anonymous:
PartProductSync.Scheduler.scheduleDaily6AMGMT();

## Permission Set
Assign CQ Product Admin to admins:
sfdx force:user:permset:assign -n CQ_Product_Admin

## Test
sfdx force:apex:test:run -c -r human -w 10
