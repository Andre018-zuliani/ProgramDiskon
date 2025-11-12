#!/bin/bash

ulang="y"
while [ $ulang == "y" ] || [ $ulang == "Y" ]
do
    clear
    echo -e "\033[1;35mMasukkan Nama Produk:\033[0m "
    read nama
    echo -e "\033[1;35mMasukkan Harga Produk:\033[0m "
    read harga
    echo -e "\033[1;35mMasukkan Diskon (%):\033[0m "
    read diskon

    potongan=$((harga * diskon / 100))
    akhir=$((harga - potongan))

    echo -e "\n\033[1;36m=== Detail Diskon ===\033[0m"
    echo -e "Nama Produk\t: \033[1;32m$nama\033[0m"
    echo -e "Harga Awal\t: Rp $harga"
    echo -e "Diskon\t\t: ${diskon}%"
    echo -e "Potongan Harga\t: Rp $potongan"
    echo -e "Harga Akhir\t: Rp $akhir"

    echo -e "\nApakah ingin menghitung produk lain? (y/n): "
    read ulang
done
