# FILE NAME - anything_goes.py
# Remember to cite any sources you used to help you complete this project!

# NAME: Elizabeth Mautz
# DATE: May 7, 2026
# BRIEF DESCRIPTION: The user will be prompted to select a number of songs they want in a playlist. That number of songs will be chosen 
# randomly for the user and printed for them to see. The user will them be asked if they want to add any songs, remove any songs, or are 
# good with the playlist. If the user chooses add, they will type in a song title and artist that is added to the playlist and prompted 
# again to make more edits. If they choose remove, the user will type in the song title and artisit and it will be removed from the 
# playlist and prompted again if they want to make changes. Once good is typed, the playlist is printed with any edits made if applicable. 
# The user is then prompted to see if they want to save. If the user says yes, the playlist.txt file is opened and the playlist is written 
# into the file, then the playlist is printed from the text file. If no to save, then there is nothing added to a file. An ending message 
# is then printed.

# import the random module to be able to randomly select the songs for the playlist 
import random

# introduction screen for the user
print("-------------------------------------------------------------")
print("                    Playlist Creator")
print("-------------------------------------------------------------")
print("            Welcome to the Playlist Creator")
print()

# the songs list contains all the possible songs that could end up on the playlist
songs = [
    "Seeing Red - Architects",
    "Choke - I Prevail",
    "Coming Undone - Korn",
    "Certainty - Black Veil Brides",
    "The Worst in Me - Bad Omens",
    "The Cost of Giving Up - Poppy",
    "Vampyre - New Years Day",
    "Kool-Aid - Bring Me The Horizon",
    "Soft Spine - Spiritbox",
    "Break Stuff - Limp Bizkit",
    "A Work of Art - Ice Nine Kills",
    "Who Will You Follow - Evanescence",
    "Dissipate - Polaris",
    "So Called Life - Three Days Grace",
    "Forever - From Ashes to New",
    "Gasoline (All Rage Still Only Numb) - Story of the Year",
    "Catharsis - Motionless in White",
    "Situations - Escape the Fate",
    "Zombified - Falling in Reverse",
    "BLINDFOLD - Wage War",
    "Welcome to the Black Parade - My Chemical Romance",
    "Divide - The Plot in You",
    "If I'm James Dean, You're Audrey Hepburn - Sleeping With Sirens",
    "The Resistance - Skillet",
    "Shallow - Magnolia Park"
]

# the playlist list is empty and will have items appended to it once they are randomly selected from songs list
playlist = []

#input from user asking how many songs they would like to be in their playlist
number_songs = int(input("How many songs would you like on your playlist (1-10)? "))
print()

# input from the user above is put into a while loop which continues randomly selecting a song from the songs list until it reaches 
# the desired number from the user
number = 0
while number != number_songs:
    playlist.append(random.choice(songs))
    number +=1

#printing the newly created playlist in a pretty and aesthetic way
print("*************************************************************")
for item in playlist:
    print(item)
print("*************************************************************")


# input from the user on if they want to edit the playlist by adding or removing songs, or they can not change anything
print()
edit_playlist = input("Would you like to add songs, remove songs, or are good with the playlist (add/remove/good)? ")
print()

# while loop that continues until the user is good with their playlist
while edit_playlist != "good":
    # if the user types in add, they get the option of manually adding a song or getting another random song
    if edit_playlist == "add":
        man_or_auto = input("Would you like to manually add or have a random song added (manual/auto)? ")
        print()
        # if the user manually decides to enter a song, they type in the song and artist and it is appended to the playlist list
        if man_or_auto == "manual":
            song_add = input("To add, type in the name of the song followed by the artist (song - artist): ")
            playlist.append(song_add)
        # if the user selects auto, then another random song will be selected from the songs list. The randomly selected song is printed 
        # for the user to see
        elif man_or_auto == "auto":
            playlist.append(random.choice(songs))
            print()
            print (f"Song added:", playlist[len(playlist)-1])
        # if auto or manual is not typed in for the add response, then the error message is displayed and the edit input is asked again.
        else:
            print ("Response not recongized")
        print()
        edit_playlist = input("Would you like to add songs, remove songs, or are good with the playlist (add/remove/good)? ")
        print()

    # if the user types in remove, they type in the song and artist, which is removed from the playlist list
    elif edit_playlist == "remove":
        song_remove = input ("To remove, type in the name of the song followed by the artist (song - artist): ")
        playlist.remove(song_remove)
        print()
        edit_playlist = input("Would you like to add songs, remove songs, or are good with the playlist (add/remove/good)? ")
        print()

    # if the user types in something other than add, remove, or good, they will get an error message and get asked the question again
    else:
        print("Input not recognized, please try an acceptable response")
        print()
        edit_playlist = input("Would you like to add songs, remove songs, or are good with the playlist (add/remove/good)? ")

# the playlist with any edits, if they were made, is printed in a nice and appealing way
print()
print("*************************************************************")
for item in playlist:
    print (item)
print("*************************************************************")


# input from the user to see if they want to save their newly created playlist to a text file
print()
save = input("Would you like to save your created playlist (yes/no)? ")
print()

# if user types yes, then playlist.txt is opened with the append permission and the songs from the playlist are written into the
# playlist.txt file
if save == "yes":
    for song in playlist:
        file = open("playlist.txt" , "a")
        file.write (song + "\n")
        file.close

    #a message to the user that the playlist has been saved and prints the final playlist from the text file
    print("Your playlist has been saved to the document playlist.txt")
    print("Your saved playlist is printed below :)")
    print()
    saved = open("playlist.txt" , "r")
    print("*************************************************************")
    print(saved.read())
    saved.close()
    print("*************************************************************")

# if yes isn't typed in, then a message appears to let the user know their playlist is not saved
else:
    print("You have not chosen to save your playlist :(")
    

# ending message for the user
print()
print("-------------------------------------------------------------")
print("        Thank you for using the Playlist Creator")
print("-------------------------------------------------------------")



########################################
#          REFLECTION QUESTIONS
########################################

'''
Remember to cite any sources you used to help you complete this project.
You can do that here in this section or cite as comments throughout your code.

1. How did you choose the goal of your program?

I really love listening to music and am constantly making playlists, so I thought I would make a program that involves making playlists.
I know that I wanted something where it would randomly choose some songs, but also wanted to offer the user a chance to remove songs if
they didn't like any that were selected or to add any songs that they wanted on the list. With the add feature, I also wanted to give the 
user the option to add to the playlist manually, or to have another random song selected from the songs list. I also wanted to offer the 
user a way to save the playlist if they really liked it. I knew that this program would be able to meet the requirements for this project.
I knew that it would require input from the user, lists, for loops, while loops, if/elif/else conditionals, and then with saving the
playlist, this would be accessing and writing to a file.

2. What part of this project challenged you the most? How did you work through that challenge?

The part that challenged me the most was working with the text file. It was a little challenging because I wanted to both write to it and
also read it afterwards. I originally had a problem because I gave the file write permission and not append permission. This resulted in
the playlist looking very strange in the text file. I then looked back in other labs and realized the append permission might work better, 
and it did. I then also realized I had to open the file to append to it, close it, and then open it again to read it. I struggled with this
a little bit, but I went back and looked at my notes and past labs to catch my mistake. I honestly did a lot of trial and error to work 
through this challenge.

3. If you had 10 more hours to improve or expand your program, what would you change? Why?

If I had more time to expand my program I think I would look into using an outside source to populate the songs list. I created a list of
25 songs that the playlist could have randomly selected from. I think it would be cool to pull from something that has a lot longer of a
list and maybe is updated when there are new songs. I think if I did this, I would also change the program to take more user data into 
account, such as asking for a genre or mood to then determine more specific songs to choose from. I think that this would make my program
much more usable to the general public and would definitely be something that I would use in my daily life.

'''
