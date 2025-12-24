#!/bin/bash
ROOTDIRECTORY=$(cd -P -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
cd "$ROOTDIRECTORY"/SyllabusPro.Models
echo "The current directory is : Expecting Model folder"
pwd
echo Mahat@123# | sudo -S  dotnet build
cd "$ROOTDIRECTORY"/SyllabusPro.DAL
echo "The current directory is : Expecting DAL folder"
pwd
echo Mahat@123# | sudo -S  dotnet build
cd "$ROOTDIRECTORY"/
echo Mahat@123# | sudo -S  rm -f "$ROOTDIRECTORY"/SyllabusPro.sln
echo Mahat@123# | sudo -S  dotnet new sln --name SyllabusPro
echo Mahat@123# | sudo -S  dotnet sln add "$ROOTDIRECTORY"/SyllabusPro.Models/SyllabusPro.Models.csproj
echo Mahat@123# | sudo -S  dotnet sln add "$ROOTDIRECTORY"/SyllabusPro.DAL/SyllabusPro.DAL.csproj



                    cd "$ROOTDIRECTORY"/SyllabusProWebApi
                    echo Mahat@123# | sudo -S  dotnet build
                    echo Mahat@123# | sudo -S  dotnet publish -o "$ROOTDIRECTORY"/Publish/WebApi
cd "$ROOTDIRECTORY"
                cd "$ROOTDIRECTORY"/Admin
                echo Mahat@123# | sudo -S  dotnet build
                echo Mahat@123# | sudo -S  dotnet publish -o "$ROOTDIRECTORY"/Publish/Admin
                echo Mahat@123# | sudo -S  mkdir "$ROOTDIRECTORY"/Publish/Admin/wwwroot/uploads
                echo Mahat@123# | sudo -S  cp /home/ubuntu/Automaton/AutomatonClient/wwwroot/BackupFiles/SyllabusPro/AdminUploads/*.* "$ROOTDIRECTORY"/Publish/Admin/wwwroot/uploads


echo "Setting up the Publish Evnrionment"
                        cd /home/ubuntu/Automaton/AutomatonClient/wwwroot/PublishedFiles
                        echo Mahat@123# | sudo -S  chown -R ubuntu SyllabusPro
                        cd "$ROOTDIRECTORY"
                        echo Mahat@123# | sudo -S  rm -f /etc/nginx/sites-enabled/mauser-457
                        echo Mahat@123# | sudo -S  rm -f /etc/supervisor/conf.d/SyllabusProWebApi.conf
                        echo Mahat@123# | sudo -S  rm -f /etc/supervisor/conf.d/SyllabusProClient.conf
                        echo Mahat@123# | sudo -S  rm -f /etc/supervisor/conf.d/SyllabusProAdmin.conf
                        echo Mahat@123# | sudo -S  cp "$ROOTDIRECTORY"/PublishRequisites/*.conf /etc/supervisor/conf.d/
                        echo Mahat@123# | sudo -S  cp "$ROOTDIRECTORY"/PublishRequisites/mauser-457 /etc/nginx/sites-enabled/
                        echo Mahat@123# | sudo -S  supervisorctl reread
                        echo Mahat@123# | sudo -S  supervisorctl update
                        echo Mahat@123# | sudo -S  supervisorctl restart SyllabusProWebApi
                        echo Mahat@123# | sudo -S  supervisorctl restart SyllabusProClient
                        echo Mahat@123# | sudo -S  supervisorctl restart SyllabusProAdmin 
                        echo Mahat@123# | sudo -S  service nginx reload
curl -v --header "Connection: keep-alive" "http://localhost:5011/ContactUs/sentPublishedNotification?projectid=85bd2573-1f4d-49d6-9486-535cfecb9057"
sudo -s /home/ubuntu/Automaton/AutomatonClient/wwwroot/git.sh SyllabusPro "2025-07-28 04:57" https://mauser-457:@devgit.craftmyapp.in/mauser-457/SyllabusPro mauser-457 

