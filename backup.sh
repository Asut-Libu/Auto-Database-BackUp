
ts=$(date +%F_%H-%M)

BACKUP_DIR=/home/libu/backups

DB_NAME=testdb

mongodump --db $DB_NAME --out $BACKUP_DIR/$DB_NAME-$ts

tar -czf $BACKUP_DIR/$DB_NAME-$ts.tar.gz -C $BACKUP_DIR $DB_NAME-$ts

aws s3 cp $BACKUP_DIR/$DB_NAME-$ts.tar.gz s3://my-backups/ \
  --endpoint-url=https://d3098de57318dc43bf12aa15611613e9.r2.cloudflarestorage.com
        # My CloudFlare Account ID  d3098de57318dc43bf12aa15611613e9
echo "[$(date)] Backup completed: $DB_NAME-$ts.tar.gz" >> $BACKUP_DIR/backup.log
# for executable 
chmod +x backup.sh
 