// PM2 process definition for the FastAPI backend.
//   pm2 start ecosystem.config.js --env prod   (APP_ENV=prod -> backend/.env.prod)
//   pm2 start ecosystem.config.js --env dev    (APP_ENV=dev  -> backend/.env.dev)
const path = require("path");

const python = process.env.RCA_PYTHON || path.join(__dirname, ".venv", "Scripts", "python.exe");

module.exports = {
  apps: [
    {
      name: process.env.RCA_PM2_NAME || "rca-backend",
      cwd: __dirname,
      script: "run_server.py",
      interpreter: python,
      // Keep a single instance: the nightly reindex scheduler runs in-process.
      instances: 1,
      exec_mode: "fork",
      autorestart: true,
      max_restarts: 10,
      restart_delay: 5000,
      windowsHide: true,
      out_file: path.join(__dirname, "logs", "pm2-out.log"),
      error_file: path.join(__dirname, "logs", "pm2-error.log"),
      merge_logs: true,
      time: true,
      env: {
        APP_ENV: "dev",
        PYTHONUNBUFFERED: "1",
      },
      env_dev: {
        APP_ENV: "dev",
        PYTHONUNBUFFERED: "1",
      },
      env_prod: {
        APP_ENV: "prod",
        PYTHONUNBUFFERED: "1",
      },
    },
  ],
};
