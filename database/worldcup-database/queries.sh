#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=worldcup --no-align --tuples-only -c"

#Do not change code above this line. Use the PSQL variable above to query your database.

echo -e "\nTotal number of goals in all games from winning teams:"
echo "$($PSQL "SELECT SUM(winner_goals) FROM games")"

echo -e "\nTotal number of goals in all games from both teams combined:"
echo "$($PSQL "SELECT SUM(winner_goals + opponent_goals) FROM games")"

echo -e "\nAverage number of goals in all games from the winning teams:"
echo  "$($PSQL "SELECT AVG(winner_goals) FROM games")"

echo -e "\nAverage number of goals in all games from the winning teams rounded to two decimal places:"
echo "$($PSQL "SELECT ROUND(AVG(winner_goals), 2) FROM games")"

echo -e "\nAverage number of goals in all games from both teams:"
echo "$($PSQL "SELECT AVG(winner_goals + opponent_goals) FROM games")"

echo -e "\nMost goals scored in a single game by one team:"
echo "$($PSQL "SELECT MAX(winner_goals) FROM games")"

echo -e "\nNumber of games where the winning team scored more than two goals:"
echo "$($PSQL "SELECT COUNT(*) FROM games WHERE winner_goals>2")"

echo -e "\nWinner of the 2018 tournament team name:"
echo "$($PSQL "SELECT name FROM games JOIN teams ON games.winner_id = teams.team_id WHERE year=2018 AND round='Final'")"

TEAMS="$($PSQL "SELECT name FROM teams ORDER BY name")"
echo -e "\nList of teams who played in the 2014 'Eighth-Final' round:"
echo "$TEAMS" | while read TEAM
do
  TEAM_IN_8TH_FINAL="$($PSQL "SELECT game_id FROM games JOIN teams AS winner ON games.winner_id = winner.team_id JOIN teams AS opponent ON games.opponent_id = opponent.team_id WHERE year = 2014 AND round = 'Eighth-Final' AND (winner.name = '$TEAM' OR opponent.name = '$TEAM')")"
  if [[ ! -z $TEAM_IN_8TH_FINAL ]]
  then
    echo $TEAM
  fi
done

echo -e "\nList of unique winning team names in the whole data set:"
echo "$($PSQL "SELECT DISTINCT(name) FROM games JOIN teams ON games.winner_id = teams.team_id ORDER BY name")"

CHAPS="$($PSQL "SELECT year, name FROM games JOIN teams ON games.winner_id = teams.team_id WHERE round = 'Final' ORDER BY year")"

echo -e "\nYear and team name of all the champions:"
echo "$CHAPS" | while read YEAR TEAM
do
  echo $YEAR $TEAM
done

TEAM_LIST="$($PSQL "SELECT name FROM teams WHERE name LIKE 'Co%'")"

echo -e "\nList of teams that start with 'Co':"
echo "$TEAM_LIST" | while read TEAM
do
  echo $TEAM
done
