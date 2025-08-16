#!/bin/bash
source takeInfoFunction.sh

REGEX_IP="^((25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9]).){3}(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])$"
REGEX_STRING="^[a-zA-Z.]+$"

read -p "Adiniz girin:" name
echo "==============="
if [[ $name =~ $REGEX_STRING ]]; then
    echo "Adiniz: $name"
else 
    echo "Strgin girin!!!"
    exit 1
fi

echo -e "\e[35mWeb sorgulamaya xos geldiz!!!\e[0m"
echo "1) IP gore sorgu ve location melumatlari"
echo "2) Url gore sorgu ve location melumatlari"

read -p "Sorgu ucun yuxardakilardan birini secin: " selected


case $selected in
    1)
        read -p "IP daxil edin: " ip
        takeInfo
        withIP "$ip"
        ;;
    2)
        read -p "Url daxil edin: " url
        takeInfo
        if [[ $url =~ $REGEX_STRING ]]; then
                echo "Url islenir..."
                responseWhois=$(whois "$url")
                echo "$responseWhois" | grep "Name Server" | tail -n +5
                echo "$responseWhois" | grep "Registry Domain ID" | tail -n +2
                nslookup "$url" | grep "Address" | tail -n +2
                # echo "IP address: " | TAKEIP=$(dig +short "$url")
                # echo "IP address: $TAKEIP"
                dig +short "$url"
            else
            echo "Error: Dogru URL!"
        fi
        ;;
    *)
        echo "Sehv seçim!"
        ;;
esac

read -p "Adiniz girin:" name
echo "==============="
if [[ $name =~ $REGEX_STRING ]]; then
echo "Adiniz: $name"
else
echo "Strgin girin!!!"
exit 1
fi
echo "==============="
echo "==============="
read -p "yasiniz?:" age;
if [[ $age =~ $REGEX_NUMBER ]]; then
if [ "$age" -ge 18 ]; then
echo "Xos geldiniz";
else
echo "Yasiniz azdir!!!"
fi
else
echo "Reqem girin"
exit 1
fi