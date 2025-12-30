openssl s_client `
    -connect localhost:8443 `
    -cert cient/client.crt `
    -key client/client.key `
    -CAfile rootCA.crt