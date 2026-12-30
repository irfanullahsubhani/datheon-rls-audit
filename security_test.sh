  #!/bin/bash

SUPABASE_URL="https://ghhvciyixmeyibxptffs.supabase.co"
SUPABASE_KEY="sb_publishable_06HcI-BItaMmr2cAFRBm0A_SjyXwahz"

curl -i \
  "$SUPABASE_URL/rest/v1/profiles?select=*" \
  -H "apikey: $SUPABASE_KEY" \
  -H "Authorization: Bearer $SUPABASE_KEY"