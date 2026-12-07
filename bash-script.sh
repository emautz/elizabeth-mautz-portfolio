#!/bin/bash

#Elizabeth Mautz
#CSC 272 - U1 - Linux
#Linux Bash Shell Script

#start to the while loop on if the user wants to play again. If, at the end, the user responds "y" then it kicks back up to here to restart the game.
playAgain="y"
while [ "$playAgain" == "y" ]
do

#echo statements for the title and instructions of the game
echo "--------------------------------------------------------------------"
echo "                      Metalcore Trivia Game"
echo "--------------------------------------------------------------------"
echo -e  " You will be presented with one question at a time and 4 answer choices.\n Answer correctly = score a point. Answer incorrectly = lose a life.\n The game ends when you lose all 3 lives or answer all of the questions."
echo
echo

#user is prompted to hit Enter to continue, which will start the game
read -p "Hit Enter to start the game" begin
echo 

#the variables for the game. lives starts at 3 and decreases when a question is answered wrong. score starts at 0 and increases when a question is answered right.
#questionnumber is set to 1 so it starts with the first question and will increase by one with every question
#questiontotal is at 20, this is the total amount of questions for the trivia game
lives=3
score=0
questionnumber=1
questiontotal=20

#this loop runs until the lives run out to zero. At question 20, there is a break, which will send the user out of this loop and to the ending screen.
while [ "$lives" -gt  0 ] 
do

#validChoice variable to determine what is an acceptable answer format (a,b,c,d)
#the question loop below continues as long as the questions are answered in one of the formats listed in the previous comment.
	validChoice=0
	until [ "$validChoice" -eq 1 ]
	do

# if and elif statements for all of the questions
# Lists all of the questions out with their choices
# Gives the prompt for the user and stores their input in the $guess variable, which will be used in an if then block to see if correct or incorrect
if [ "$questionnumber" == 1 ]
then
	answer="a"
	echo "Question #$questionnumber"
	echo -e "Who is the lead singer of Motionless in White?\n (a) Chris Cerulli \n (b) Andy Biersack \n (c) Ronnie Radke \n (d) Elliot Douglas"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 2 ]
then
	answer="c"
	echo "Question #$questionnumber"
	echo -e "Which band has a song called 'Drag the Lake'?\n (a) Slipknot \n (b) Polaris \n (c) The Amity Affliction \n (d) As December Falls "
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 3 ]
then
	answer="b"
	echo "Question #$questionnumber"
	echo -e "Which is an Australian metalcore band?\n (a) Motionless in White\n (b) Polaris\n (c) Avenged Sevenfold\n (d) Three Days Grace"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 4 ]
then
	answer="d"
	echo "Question #$questionnumber"
	echo -e "Which band had songs in 'Terrifier 3' and 'Scream 7'?\n (a) Sylosis\n (b) Fit for a King\n (c) Black Veil Brides\n (d) Ice Nine Kills"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 5 ]
then
	answer="c"
	echo "Question #$questionnumber"
	echo -e "Which bands lead singer is Corey Taylor?\n (a) Bring Me The Horizon\n (b) Bullet For My Valentine\n (c) Slipknot\n (d) Simple Plan"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 6 ]
then
	answer="a"
	echo "Question #$questionnumber"
	echo -e "Which bands fan club is called 'The Deathbats'?\n (a) Avenged Sevenfold\n (b) Imminence\n (c) Thrown\n (d) Loathe"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 7 ]
then
	answer="d"
	echo "Question #$questionnumber"
	echo -e "Which is a Canadian metalcore band?\n (a) Motionless in White\n (b) Architects\n (c) Escape the Fate\n (d) Spiritbox"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 8 ]
then
	answer="c"
	echo "Question #$questionnumber"
	echo -e "Which band had a tour called 'Camp Screamo'?\n (a) Sleeping with Sirens\n (b) Pierce the Veil\n (c) Silverstein\n (d) Trivium"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 9 ] 
then
	answer="b"
	echo "Question #$questionnumber"
	echo -e "Which band has an album titled 'One-X'?\n (a) Paleface Swiss\n (b) Three Days Grace\n (c) Metallica\n (d) Ninth Key"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 10 ]
then
	answer="a"
	echo "Question #$questionnumber"
	echo -e "Which band is from the UK?\n (a) Bring Me The Horizon\n (b) Lamb of God\n (c) From Ashes to New\n (d) DragonForce"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 11 ]
then
	answer="d"
	echo "Question #$questionnumber"
	echo -e "Which band has the famous lyric 'arf arf'?\n (a) Orthodox\n (b) Hollywood Undead\n (c) Deftones\n (d) Knocked Loose"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 12 ]
then
	answer="c"
	echo "Question #$questionnumber"
	echo -e "Which band has a song called 'Bring Me To Life'?\n (a) Blue Medusa\n (b) President\n (c) Evanescence\n (d) The Plot in You"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 13 ]
then
	answer="b"
	echo "Question #$questionnumber"
	echo -e "Which band is from Texas?\n (a) The Amity Affliction\n (b) Fit for a King\n (c) Motionless in White\n (d) Blink-182"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 14 ]
then
	answer="c"
	echo "Question #$questionnumber"
	echo -e "Which band collaborated with Machine Head on the song 'Revenger'?\n (a) Escape the Fate\n (b) Sace 6\n (c) Black Veil Brides\n (d) Pantera"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 15 ]
then
	answer="d"
	echo "Question #$questionnumber"
	echo -e "Which bands concept was created while the lead singer was in prison?\n (a) Machine Head\n (b) Three Days Grace\n (c) Ninth Key\n (d) Falling in Reverse"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 16 ]
then
	answer="a"
	echo "Question #$questionnumber"
	echo -e "Which band did Brian Burkheiser leave?\n (a) I Prevail\n (b) Vana\n (c) Insane Clown Posse\n (d) Lorna Shore"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 17 ]
then
	answer="c"
	echo "Question #$questionnumber"
	echo -e "Which band was the first opener on The Sweat and Blood Tour leg 2?\n (a) Dayseeker\n (b) The Devil Wears Prada\n (c) Dark Divine\n (d) Static Dress"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 18 ]
then
	answer="b"
	echo "Question #$questionnumber"
	echo -e "Which solo artist started in the pop genre before switching to metal?\n (a) Noah Sebastian\n (b) Poppy\n (c) Lilith Czar\n (d) Adam Gontier"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 19 ]
then
	answer="a"
	echo "Question #$questionnumber"
	echo -e "Which band has 6.8 million monthly listeners on Spotify?\n (a) Bad Omens\n (b) Dark Divine\n (c) Ninth Key\n (d) Motionless in White"
	echo
	read -p "Your response (a, b, c, or d): " guess

elif [ "$questionnumber" == 20 ]
then
	answer="d"
	echo "Question #$questionnumber"
	echo -e "Who is the lead singer in 'Blue Medusa'?\n (a) Amy Lee\n (b) Courtney LaPlante\n (c) Vana\n (d) Alissa White-Gluz"
	echo
	read -p "Your response (a, b, c, or d): " guess
	break
	
fi

#case in allows the if then conditional to happen. The case in is looking for one of the acceptable answers (a,b,c,d), which then makes the variable validChoice a value of 1
#if the user inputs the correct answer, there will be a "Correct!" message displayed and the score will be increased by one
#if the user inputs anything else, there will be a "Incorrect!" message displayed and their lives will be deduced by one.
#If the user doesn't input one of the acceptable answer formats in the case in (a,b,c,d), then it kicks to the read prompt and requests the user input a valid response. This will repeat that same question again and not change score or lives until there is a valid answer.
echo
case "$guess" in 
	a|b|c|d)
		validChoice=1
if [ "$guess" == "$answer" ]
then
	echo "Correct!"
	((score++))	
else
	echo "Incorrect!"
	((lives--))
fi
;;
*)
	read -p "Invalid response. Please enter a, b, c, or d (Press Enter to see response field again) " key
	echo
;;
esac
done


# these echo statements show the users current score and their current lives.
# This shows up after the user answers each question. 
# The question number is increased by one after this score and lives, which moves the if elif question loop onto the next question to be answered.
# Once the question total is at 21, that loop stops, since there are only 20 questions to answer.
echo
echo "------------------------------------------------------------"
echo "                 Current Score: $score"
echo "                 Lives Remaing: $lives"
echo "------------------------------------------------------------"
echo
((questionnumber++))
done

# echo statements to end the game. Gives the user their final score and how many lives they had remaining when the game ended
# This shows up whether the user answered all of the questions or ran out of lives before they could.
echo
echo "                       GAME OVER"
echo "-----------------------------------------------------------"
echo "                   Final Score: $score"
echo "                   Lives Remaing: $lives"
echo "-----------------------------------------------------------"

# read prompt to see if the user would like to play again. If they type "y", then it kicks all the way up to the top of the script with the while loop.
# If the user types in anything other than "y", then the loop is over and goes to the "done" line.
echo
read -p "Would you like to play again (y/n)?" playAgain
echo
done