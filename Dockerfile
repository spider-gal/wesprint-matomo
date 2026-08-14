FROM matomo:apache

COPY entrypoint-scalingo.sh /usr/local/bin/entrypoint-scalingo.sh
RUN chmod +x /usr/local/bin/entrypoint-scalingo.sh

ENTRYPOINT ["/usr/local/bin/entrypoint-scalingo.sh"]
CMD ["apache2-foreground"]
