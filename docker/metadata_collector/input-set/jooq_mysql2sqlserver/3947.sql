select ENGINE, sum((DATA_LENGTH + INDEX_LENGTH)), count(ENGINE), sum(DATA_LENGTH), sum(INDEX_LENGTH) from information_schema.TABLES where ENGINE = 'InnoDB';
