cd auth
mklink /D game ..\core\game
mklink /D log ..\logs\auth

cd ../db
mklink /D db ..\core\db
mklink /D log ..\logs\db

cd ../channel1
mklink /D game ..\core\game
mklink /D share ..\share
mklink /D data ..\share\data
mklink /D log ..\logs\channel1

cd ../channel99
mklink /D game ..\core\game
mklink /D share ..\share
mklink /D data ..\share\data
mklink /D log ..\logs\channel99

cd ..