BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "answer" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "playerId" bigint NOT NULL,
    "questionIndex" bigint NOT NULL,
    "choice" bigint NOT NULL,
    "isCorrect" boolean NOT NULL,
    "points" bigint NOT NULL,
    "answeredAtMs" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "answer__roomId__playerId__questionIndex__unique_idx" ON "answer" USING btree ("roomId", "playerId", "questionIndex");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "player" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "name" text NOT NULL,
    "score" bigint NOT NULL DEFAULT 0,
    "sessionToken" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "player__sessionToken__unique_idx" ON "player" USING btree ("sessionToken");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "pulse_vote" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "playerId" bigint NOT NULL,
    "emoji" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "pulse_vote__roomId__playerId__unique_idx" ON "pulse_vote" USING btree ("roomId", "playerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "quiz_question" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "questionIndex" bigint NOT NULL,
    "prompt" text NOT NULL,
    "options" json NOT NULL,
    "correctIndex" bigint NOT NULL,
    "durationSeconds" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "quiz_question__roomId__questionIndex__unique_idx" ON "quiz_question" USING btree ("roomId", "questionIndex");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "room" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "status" text NOT NULL,
    "hostToken" text NOT NULL,
    "currentQuestionIndex" bigint,
    "questionStartedAt" timestamp without time zone,
    "pulsePrompt" text
);

-- Indexes
CREATE UNIQUE INDEX "room__code__unique_idx" ON "room" USING btree ("code");


--
-- MIGRATION VERSION FOR pulsearena
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('pulsearena', '20261219152726870-pulsearena-backend', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219152726870-pulsearena-backend', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
