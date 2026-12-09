#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

# Python dependencies are installed into a venv inside $install_dir, as the app
# user, so nothing is owned by root and the service can read everything.
setup_python_venv() {
    chown -R "$app:$app" "$install_dir"

    ynh_exec_as_app env HOME="$data_dir" PIP_NO_CACHE_DIR=1 \
        python3 -m venv "$install_dir/venv"

    ynh_exec_as_app env HOME="$data_dir" PIP_NO_CACHE_DIR=1 \
        "$install_dir/venv/bin/pip" install --upgrade pip setuptools wheel

    # --no-build-isolation: setuptools is already in the venv, and on a Pi this
    # avoids pip downloading a second build environment for every wheel.
    ynh_exec_as_app env HOME="$data_dir" PIP_NO_CACHE_DIR=1 \
        "$install_dir/venv/bin/pip" install --no-build-isolation "$install_dir"
}

# Alembic migrations + the single settings row. Runs as the app user so the
# SQLite file is owned correctly from the first byte.
run_migrations() {
    ynh_exec_as_app env \
        HOME="$data_dir" \
        DEALFINDER_DATA_DIR="$data_dir" \
        DEALFINDER_ROOT_PATH="$path" \
        DEALFINDER_TIMEZONE="$timezone" \
        DEALFINDER_LOG_TO_FILE=false \
        "$install_dir/venv/bin/python" -c "from app.db.session import init_db; init_db()"
}

prepare_data_dir() {
    mkdir -p "$data_dir"
    chown "$app:$app" "$data_dir"
    chmod 750 "$data_dir"

    install -d -o "$app" -g "$app" -m 750 "/var/log/$app"
}

wait_for_app() {
    local i
    for i in $(seq 1 30); do
        if curl -sf "http://127.0.0.1:$port/healthz" >/dev/null 2>&1; then
            return 0
        fi
        sleep 1
    done
    ynh_die "DealFinder did not answer on port $port. Check: journalctl -u $app"
}
