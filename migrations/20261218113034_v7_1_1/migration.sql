-- Clear the OAuth tokens stored on linked Riot accounts. Nothing reads them:
-- the bot looks up Riot IDs by PUUID with the API key, and vdc-web no longer
-- saves them. Data only; no schema change.
UPDATE `Account`
SET `access_token` = NULL,
    `refresh_token` = NULL,
    `id_token` = NULL,
    `expires_at` = NULL
WHERE `provider` = 'riot';
