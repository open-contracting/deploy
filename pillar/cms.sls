# This file configures common services for content management systems like WordPress and Wagtail.

network:
  host_id: ocp30
  ipv4: 178.79.176.206
  ipv6: "2a01:7e00:e000:972::"
  networkd:
    template: linode
    gateway4: 178.79.176.1

vm:
  # For Redis service in digitalbuying.yaml.
  overcommit_memory: 1

logrotate:
  conf:
    php-site-logs:
      source:  php-site-logs
      context:
        php_version: '8.5'

# Site `directories` are configured in each CMS' Pillar file.
backup:
  location: ocp-cms-backup/site

# Sites are configured in each CMS' Pillar file.
apache:
  public_access: True
  site_logs: True

# Databases and users are configured in each CMS' Pillar file.
mysql:
  version: '9.7'
  configuration: cms
  backup:
    location: ocp-cms-backup/database

docker:
  user: deployer
  uid: 1002
  syslog_logging: True

php:
  opcache:
    memory_consumption: 256
    interned_strings_buffer: 32
    max_accelerated_files: 20000

# Serves the WordPress object cache. digitalbuying has its own Redis, on the Docker network.
redis:
  configuration: cache
  users:
    - corporate

wordpress:
  cli_version: 2.12.0
  constants:
    # https://developer.wordpress.org/plugins/cron/hooking-wp-cron-into-the-system-task-scheduler/
    DISABLE_WP_CRON: 'true'
    # https://developer.wordpress.org/advanced-administration/security/hardening/#disable-file-editing
    DISALLOW_FILE_EDIT: 'true'
    # https://github.com/stayallive/wp-sentry#modifying-the-php-sdk-clientbuilder-or-options-before-initialisation
    WP_SENTRY_CLIENTBUILDER_CALLBACK: "'opencontracting_sentry_clientbuilder'"
    # https://github.com/stayallive/wp-sentry#wp_sentry_error_types-php
    WP_SENTRY_ERROR_TYPES: 'E_ALL & ~E_DEPRECATED & ~E_NOTICE & ~E_USER_DEPRECATED & ~E_USER_NOTICE'
  mu_plugins:
    - 00-sentry
    - auto-update-plugin
    - disable-admin-view-transitions
    - disable-comments-pingbacks
    - disable-random-content
    - disable-user-enumeration
    - mail-from
    - require-two-factor
    - super-page-cache-dashboard-widget
    - super-page-cache-feeds
