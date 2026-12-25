# Run the course app on your Mac, then move it to the cloud

Keep this file in the course folder, next to COURSE_PROMPT.md.

**What was tested:** the backup, restore and move commands were run with MongoDB 8.0 on sample data, and every collection matched afterwards. The hosting steps follow the providers' documentation as of 23 December 2026. They have not been run with this app. Check prices and screens again on the day you deploy.

**Corrected on 25 December 2026,** after the app was built: the study database has its own port and folder, MongoDB comes from the official download, and every command starts with `./study`. Parts 2 and 3 wait until the cloud is no longer parked and the login is built. Until then, the app refuses to start in cloud mode.

## The plan

|               | Now                               | Later                            |
| ------------- | --------------------------------- | -------------------------------- |
| App           | Your Mac                          | A container on Google Cloud Run  |
| Live database | MongoDB 8.0 on your Mac           | MongoDB Atlas, Free cluster      |
| Backup        | Your Mac and one place outside it | Your Mac, every day              |
| Cost          | Free                              | Free or close to it for one user |

The app stores nothing itself. All your progress is in MongoDB. That is why you can change hosts later without moving any data.

## Choosing a host

| Host                               | Cost for this app      | Good                                                       | Watch out                                                 |
| ---------------------------------- | ---------------------- | ---------------------------------------------------------- | --------------------------------------------------------- |
| **Google Cloud Run** (recommended) | Free monthly allowance | Starts when you open it. Good practice for the cloud track | Needs a billing account, so set a budget alert            |
| **Render**                         | Free plan              | Easiest to set up                                          | Sleeps after 15 minutes and takes about a minute to wake  |
| **Cloudflare Containers**          | From $5 a month        | Fits if you already use Cloudflare                         | Needs a small Worker in front, and a `linux/amd64` image  |
| **AWS EC2**                        | About $12 a month      | Best practice for Linux, networking and AWS                | You maintain the server yourself                          |
| **Azure Container Apps**           | Free monthly allowance | Similar to Cloud Run                                       | Try it later, for the Azure part of the cloud track       |
| **Heroku**                         | From $5 a month        | Simple                                                     | No free plan, so there is little reason to choose it here |

Cloudflare R2 stores files only. It can't run the app or the database, but it can hold extra backups.

## Atlas Free limits

- 0.5 GB of storage and 100 operations a second. One student's text data is far below that.
- It has no normal backups, so the daily backup to your Mac is required.
- It pauses after 30 days without any connection. You can resume it.
- It runs MongoDB 8.0. **Install 8.0 on your Mac too, not the newest version,** because moving data from a newer version to an older one isn't supported.

---

## Part 1. On your Mac now

### 1.1 Install MongoDB

The study database is a second MongoDB on this Mac, with its own port (27027) and its own folder. The one for work runs in Docker on port 27017. Leave it alone. To see every MongoDB you have:

```bash
PATH="$PATH:/Applications/Docker.app/Contents/Resources/bin" docker ps --format '{{.Names}}  {{.Image}}  {{.Ports}}' | grep -i mongo
brew services list | grep -i mongodb
```

The study database doesn't come from Homebrew, because Homebrew refuses to install anything until the Command Line Tools are updated for this macOS. The official download needs no installation and changes nothing outside this folder:

```bash
mkdir -p tools && cd tools
curl -fO https://fastdl.mongodb.org/osx/mongodb-macos-arm64-8.0.40.tgz
curl -fO https://fastdl.mongodb.org/tools/db/mongodb-database-tools-macos-arm64-100.16.1.zip

# The first file must match the checksum that MongoDB publishes
curl -fsS https://fastdl.mongodb.org/osx/mongodb-macos-arm64-8.0.40.tgz.sha256 | shasum -a 256 -c

tar -xzf mongodb-macos-arm64-8.0.40.tgz && mv mongodb-macos-aarch64--8.0.40 mongodb-8.0
unzip -q mongodb-database-tools-macos-arm64-100.16.1.zip && mv mongodb-database-tools-macos-arm64-100.16.1 mongodb-tools
rm mongodb-*.tgz mongodb-*.zip
cd ..
```

Then start it:

```bash
./study db start
```

The first start writes data/mongod.conf, creates the data folder and turns on the replica set, which transactions need. The database uses a small cache of 256 MB, so your 18 GB of memory stays free for labs, and only this Mac can reach it.

### 1.2 Settings

`campus/.env`, which must never go into git:

```bash
MONGODB_URI=mongodb://127.0.0.1:27027/?replicaSet=rs0
DB_NAME=study
APP_MODE=local
PORT=4321
TZ_NAME=Asia/Manila
```

### 1.3 Back up and test it

The app does this for you with `./study backup`. These are the same steps by hand, in case the app is broken:

```bash
LOCAL="mongodb://127.0.0.1:27027/?replicaSet=rs0"
FILE="backups/by-hand-$(date +%F).gz"

tools/mongodb-tools/bin/mongodump --uri="$LOCAL" --db=study --archive="$FILE" --gzip

# Restore into a scratch database. This does not touch your real one
tools/mongodb-tools/bin/mongorestore --uri="$LOCAL" --archive="$FILE" --gzip \
  --nsInclude='study.*' --nsFrom='study.*' --nsTo='study_restore_test.*' --drop
```

Both commands print the number of documents in every collection. The two lists must match, with 0 failures.

The app also copies each backup to `road-to-architect-backups` in iCloud Drive. Set `BACKUP_COPY_DIR` in `campus/.env` to use another place. Copy backup files only. Never put MongoDB's live data folder in iCloud or Dropbox, because syncing can corrupt it.

### 1.4 Start again on a new Mac

1. Get this folder and `campus/` back from their git repositories or from Time Machine.
2. Install Node 26 with `nvm install 26`, and run `npm ci` in `campus/`.
3. Do step 1.1, and copy `campus/.env.example` to `campus/.env`.
4. Put the newest backup back. If there is none on this Mac, it takes the copy from iCloud Drive:

```bash
./study restore --replace
```

---

## Part 2. Move the database to Atlas

1. Create an account at mongodb.com/atlas, then a project named `study`.
2. Create a **Free** cluster. Pick the region closest to you, and use the same region for the app. Look for Singapore on Google Cloud first.
3. **Database Access:** create a user named `study_app` with a long generated password and `readWrite` on the `study` database only. Don't use an admin user in the app.
4. **Network Access:**
    - Add your home address for now.
    - Cloud Run, Render and Cloudflare don't give you a fixed address on their basic setup, so they need `0.0.0.0/0`, which means anywhere. The password is then the only lock, so make it long and random, and never reuse it.
    - EC2 can have a fixed address, so allow only that one.
5. Copy the connection string and enter it without leaving it in your terminal history:

```bash
read -rs "ATLAS?Paste the Atlas address: "; echo
```

6. Move your data:

```bash
./study move --to "$ATLAS"
```

It backs up, copies, compares every collection, and switches only if everything matches. By hand, the copy step is:

```bash
tools/mongodb-tools/bin/mongorestore --uri="$ATLAS" --archive="$FILE" --gzip --nsInclude='study.*'
```

7. Open the app on your Mac. It should show the same grades and calendar as before, now from Atlas. Use it like this for a few days before Part 3.

---

## Part 3. Put the app online

Before you start, finish the security review of the login in Track 7. Once the app is online, anyone can reach the login page.

The app needs these settings on every host:

| Name                  | Value                                     | Secret |
| --------------------- | ----------------------------------------- | ------ |
| `MONGODB_URI`         | The Atlas address                         | Yes    |
| `SESSION_SECRET`      | A long random value                       | Yes    |
| `OWNER_PASSWORD_HASH` | From `./study hash-password`              | Yes    |
| `APP_MODE`            | `cloud`                                   | No     |
| `DB_NAME`             | `study`                                   | No     |
| `TZ_NAME`             | `Asia/Manila`                             | No     |

In cloud mode, the app must listen on `0.0.0.0` and use the `PORT` that the host provides.

`campus/Dockerfile`:

```dockerfile
FROM node:26-slim
WORKDIR /app
ENV NODE_ENV=production
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY study.ts ./
COPY src ./src
COPY migrations ./migrations
USER node
CMD ["node", "study.ts", "web"]
```

It copies only the files it names, so your notes, answers and secrets can't end up in the image.

### Option A. Google Cloud Run (recommended)

Install the Google Cloud CLI, create a project, turn on billing, and set a small budget alert first.

```bash
gcloud auth login
PROJECT=your-project-id
REGION=asia-southeast1
gcloud config set project "$PROJECT"
gcloud services enable run.googleapis.com cloudbuild.googleapis.com \
  artifactregistry.googleapis.com secretmanager.googleapis.com

# Secrets
printf '%s' "$ATLAS" | gcloud secrets create mongodb-uri --data-file=-
openssl rand -hex 32 | tr -d '\n' | gcloud secrets create session-secret --data-file=-
./study hash-password | tr -d '\n' | gcloud secrets create owner-password-hash --data-file=-

# An identity for the app that can read these three secrets and nothing else
gcloud iam service-accounts create study-run
SA="study-run@$PROJECT.iam.gserviceaccount.com"
for s in mongodb-uri session-secret owner-password-hash; do
  gcloud secrets add-iam-policy-binding "$s" \
    --member="serviceAccount:$SA" --role=roles/secretmanager.secretAccessor
done

# Build in the cloud and deploy
cd campus
gcloud run deploy study --source . --region "$REGION" \
  --service-account "$SA" --allow-unauthenticated \
  --memory 512Mi --max-instances 1 \
  --set-env-vars APP_MODE=cloud,DB_NAME=study,TZ_NAME=Asia/Manila \
  --update-secrets MONGODB_URI=mongodb-uri:1,SESSION_SECRET=session-secret:1,OWNER_PASSWORD_HASH=owner-password-hash:1
```

- The command prints an `https://` address. Open it on your phone and add it to your home screen.
- `--allow-unauthenticated` lets the login page load. The app's own login protects everything else.
- `--max-instances 1` limits surprise costs.
- If the build fails on permissions, give the Compute Engine default service account the **Cloud Run Builder** role, wait a few minutes, and try again.

**Go back to an older version:**

```bash
gcloud run revisions list --service study --region "$REGION"
gcloud run services update-traffic study --region "$REGION" --to-revisions REVISION_NAME=100
```

### Option B. Render (easiest)

1. Push `campus/` to a **private** personal repository.
2. In Render, choose New, then Web Service, and connect the repository.
3. Choose Docker, the Free plan, and the Singapore region if it is offered.
4. Add the six settings above, and set the health check path to `/healthz`.
5. Deploy. The first page load after a quiet period takes about a minute.

Don't use Render's free PostgreSQL for your progress. It expires after 30 days, and Render later deletes it.

### Option C. Cloudflare Containers

This works because your data is in Atlas. The container's own disk is wiped when it sleeps. You need the Workers Paid plan, Docker running on your Mac, and a small Worker that passes requests to the container.

```bash
npm create cloudflare@latest -- study --template=cloudflare/templates/containers-template --no-deploy
```

Ask Claude Code to put the app's Dockerfile into that project, pass the settings from Worker secrets, and build for `linux/amd64`. Then:

```bash
npx wrangler secret put MONGODB_URI
npx wrangler secret put SESSION_SECRET
npx wrangler secret put OWNER_PASSWORD_HASH
npx wrangler deploy
```

### Option D. AWS EC2 (best for learning servers)

1. **Launch:** Ubuntu 26.04 LTS, 64-bit ARM, `t4g.micro`, a 10 GB encrypted disk, and an IAM role with `AmazonSSMManagedInstanceCore`.
2. **Security group:** no inbound rules at all. You connect with Session Manager, not SSH, and visitors arrive through a Cloudflare Tunnel.
3. **Fixed address:** attach an Elastic IP, then allow only that address in Atlas.
4. **Install Docker,** using the official steps at docs.docker.com/engine/install/ubuntu.
5. **Cloudflare:** you need a domain on Cloudflare. In Zero Trust, create an Access application that allows only your email. Then create a tunnel that sends `study.yourdomain.com` to `http://app:4321`, and copy its token. Create the Access application first, so the app is never open.
6. **On the server,** clone the private repository with a read-only deploy key. Create `.env` with the six settings and `TUNNEL_TOKEN`, then run `chmod 600 .env`.

`compose.yml`:

```yaml
name: study
services:
    app:
        build: .
        init: true
        restart: unless-stopped
        environment:
            APP_MODE: cloud
            PORT: "4321"
            DB_NAME: study
            TZ_NAME: Asia/Manila
            MONGODB_URI: ${MONGODB_URI:?missing}
            SESSION_SECRET: ${SESSION_SECRET:?missing}
            OWNER_PASSWORD_HASH: ${OWNER_PASSWORD_HASH:?missing}
        read_only: true
        tmpfs: [/tmp]
        cap_drop: [ALL]
        security_opt: ["no-new-privileges:true"]
        healthcheck:
            test:
                [
                    "CMD",
                    "node",
                    "-e",
                    "fetch('http://127.0.0.1:4321/healthz').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))",
                ]
            interval: 30s
            timeout: 5s
            retries: 3
            start_period: 20s
    tunnel:
        image: cloudflare/cloudflared:latest
        restart: unless-stopped
        command: tunnel --no-autoupdate run
        environment:
            TUNNEL_TOKEN: ${TUNNEL_TOKEN:?missing}
        depends_on:
            app:
                condition: service_healthy
```

```bash
docker compose up -d --build
docker compose ps
docker compose logs -f app
```

If you use AWS's free plan, the account closes after 6 months or when the credits run out. Your progress is safe in Atlas and on your Mac, but the app goes offline.

---

## Part 4. Check it before you trust it

- [ ] The app opens on your phone, and the wrong password is refused
- [ ] Your grades, cards and calendar match your Mac
- [ ] You mark a busy day on your phone and see it in `/today` in Claude Code
- [ ] You restart or redeploy the app, and nothing is lost
- [ ] `./study backup` still saves a tested copy on your Mac
- [ ] Budget alerts are on
- [ ] No secret is in git: run `git -C campus grep -n "mongodb+srv://"` and find nothing

## Moving again

**To another host:** deploy there with the same settings, check it, then delete the old one. The data stays in Atlas.

**Back to your Mac:**

```bash
./study move --to "mongodb://127.0.0.1:27027/?replicaSet=rs0"
```

Then set `APP_MODE=local` and delete the online app. Only one database may be live at a time.

## When something goes wrong

| Problem                                                 | Check first                                                                                                                   |
| ------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------- |
| Can't connect to Atlas                                  | Is your current address allowed in Network Access? Is the cluster paused? Are special characters in the password URL-encoded? |
| The app refuses to start and says the database is empty | The address or `DB_NAME` is wrong. Don't run the setup command. Fix the setting                                               |
| "Transaction numbers are only allowed on a replica set" | The local MongoDB has no replica set. Run `./study db start`, which repairs that                                              |
| Works on your Mac, not on Cloud Run                     | Read the logs in the Cloud Run page. The usual cause is listening on `127.0.0.1` or ignoring `PORT`                           |
| You deleted something by mistake                        | Stop using the app, then restore yesterday's backup into a scratch database and copy back only what you need                  |
