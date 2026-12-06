from django.apps import AppConfig


class RecordsConfig(AppConfig):
    default_auto_field = 'django.db.models.BigAutoField'
    name = 'records'
    # Keep the app label used by the existing migrations and database tables.
    label = 'practice_app'
    verbose_name = 'Records'
