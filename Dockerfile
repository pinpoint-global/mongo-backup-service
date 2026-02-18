FROM mongo:6

# Install awscli and cron
RUN apt-get update && apt-get install -y awscli cron && rm -rf /var/lib/apt/lists/*

# Copy the backup script
COPY backup.sh /backup.sh
RUN chmod +x /backup.sh

# Add cron job: run daily at 2:30 AM
RUN echo "30 2 * * * root /backup.sh >> /var/log/backup.log 2>&1" > /etc/cron.d/mongo-backup
RUN chmod 0644 /etc/cron.d/mongo-backup

# Run cron in foreground
CMD ["cron", "-f"]
