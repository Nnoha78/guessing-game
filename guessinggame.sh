#!/usr/bin/env bash

get_file_count() {
    ls -1A | wc -l
}

target=$(get_file_count)
guess=-1

echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while [[ "$guess" -ne "$target" ]]; do
    read -r -p "Votre estimation : " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Veuillez entrer un nombre entier positif."
    elif [[ "$guess" -lt "$target" ]]; then
        echo "Votre estimation est trop basse. Essayez encore !"
    elif [[ "$guess" -gt "$target" ]]; then
        echo "Votre estimation est trop haute. Essayez encore !"
    fi
done

echo "Félicitations ! Il y a bien $target élément(s) dans le répertoire actuel."
