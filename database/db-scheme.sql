CREATE TABLE "Teams" (
  "id" serial PRIMARY KEY,
  "name" text UNIQUE NOT NULL,
  "league" varchar(120)
);

CREATE TABLE "Matches" (
  "id" serial PRIMARY KEY,
  "home_team_id" integer,
  "away_team_id" integer,
  "home_team_result" integer,
  "away_team_result" integer,
  "match_time" TIMESTAMP
);


CREATE TABLE "Players" (
  "id" serial PRIMARY KEY,
  "name" varchar(50),
  "username" varchar(50) UNIQUE NOT NULL
);

CREATE TABLE "Predictions" (
  "id" serial PRIMARY KEY,
  "player_id" integer,
  "match_id" integer,
  "home_team_prediction" integer,
  "away_team_prediction" integer,
  "prediction_time" TIMESTAMP
);

ALTER TABLE "Matches" ADD FOREIGN KEY ("home_team_id") REFERENCES "Teams" ("id");

ALTER TABLE "Matches" ADD FOREIGN KEY ("away_team_id") REFERENCES "Teams" ("id");r

ALTER TABLE "Predictions" ADD FOREIGN KEY ("player_id") REFERENCES "Players" ("id");

ALTER TABLE "Predictions" ADD FOREIGN KEY ("match_id") REFERENCES "Matches" ("id");
