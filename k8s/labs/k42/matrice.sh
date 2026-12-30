#!/bin/sh
# Teste si une connexion TCP passe : t <namespace> <source> <hôte> <port>
t() {
  r=$(kubectl exec -n "$1" "$2" -- sh -c "nc -z -w 2 $3 $4 && echo OK || echo BLOQUE" 2>&1 | tail -1)
  printf "%-15s -> %-22s %s\n" "$2" "$3:$4" "$r"
}
t boutique deploy/front api.boutique   80      # le chemin normal : front → api
t boutique deploy/front db.boutique    5432    # le front n'a PAS à parler à la base
t boutique deploy/api   db.boutique    5432    # le chemin normal : api → db
t pirate   attaquant    front.boutique 80      # un inconnu vers la vitrine
t pirate   attaquant    api.boutique   80      # un inconnu vers l'API interne
t pirate   attaquant    db.boutique    5432    # un inconnu vers la base : le pire cas
t boutique deploy/api   example.com    443     # sortie vers Internet