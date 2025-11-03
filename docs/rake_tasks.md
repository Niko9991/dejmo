bin/rails db:reset
Drops, recreates, migrates, and seeds the database.
Equivalent to:
bin/rails db:drop db:create db:migrate db:seed
Re-migrate from scratch
bin/rails db:migrate:reset
After updating seedsrb
bin/rails db:seed
bin/rails db:truncate_all
Rails 7+ / 8 feature — deletes all data, keeps tables.

bin/rails db:migrate:status

bin/rails cleanup:orphaned_nalogas
Removes nalogas where no goals exists

bin/rails -T
Lists all tasks

