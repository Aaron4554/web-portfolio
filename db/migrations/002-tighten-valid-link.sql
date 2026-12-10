ALTER DOMAIN valid_link DROP CONSTRAINT IF EXISTS valid_link_check;

ALTER DOMAIN valid_link
    ADD CONSTRAINT valid_link_check
    CHECK (
        VALUE ~ '^(https://[^[:space:]]+|mailto:[^[:space:]]+|/([A-Za-z0-9._~!$&()*+,;=:@%-][^[:space:]]*)?)$'
        AND char_length(VALUE) <= 2048
    );
