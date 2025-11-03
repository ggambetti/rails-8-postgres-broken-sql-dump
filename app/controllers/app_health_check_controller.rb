class AppHealthCheckController < Rails::HealthController
  def show
    check_db
    super
  end

  def check_db
    paths = ActiveRecord::Migrator.migrations_paths
    context = ActiveRecord::MigrationContext.new(paths)
    raise RuntimeError, "pending migrations" if context.needs_migration?
  end
end

