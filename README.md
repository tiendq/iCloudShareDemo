#  README
```bash
# Check embedded entitlements
codesign -d --entitlements :- iCloudShareDemoMac.app
# Check the Provisioning Profile
security cms -D -i iCloudShareDemoMac.app/Contents/embedded.provisionprofile
# Inspect live sandbox denial logs
log stream --predicate 'eventMessage CONTAINS "Group Containers" OR (subsystem == "com.apple.sandbox" AND eventMessage CONTAINS "deny")'
