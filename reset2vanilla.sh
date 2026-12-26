#!/usr/bin/env bash

SteamInstallDir="$HOME/.steam/steam"
FlatpakSteamInstallDir="$HOME/.var/app/com.valvesoftware.Steam/.steam/steam"
FlatpakSLSsteamInstallDir="$HOME/.var/app/com.valvesoftware.Steam/.local/share/SLSsteam"
Headcrab_Downgrader_Path="$HOME/.headcrab"
TRASHITE_DIR="/usr/local/bin"

  read_os_release(){
        local f
        OS_ID=""
        OS_ID_LIKE=""
        for f in /etc/os-release /usr/lib/os-release; do
            [ -r "$f" ] || continue
            . "$f"
            break
        done
        OS_ID=${ID:-}
        OS_ID_LIKE=${ID_LIKE:-}
    }

  bazzitecheck(){
        read_os_release
        [ "$OS_ID" = "bazzite" ]
        }
        
  checkfortrashitestupidity(){
    cd "$TRASHITE_DIR"/
    if [ -f "steam.save" ]; then
      echo "Purging The Deprecated Methods"
      sudo rm {steam.save,steam}
   elif [ -f "bazzite-steam" ]; then
      echo "Purging The Deprecated Methods"
      sudo rm {bazzite-steam,steam}
  elif [ -f "steam" ]; then
      echo "Purging The Deprecated Methods"
      sudo rm steam
    else
      echo "Bazzite Install Unmodified"
    fi
      echo "" &> /dev/null
      }

  fixtrashite(){
    if bazzitecheck ; then
      checkfortrashitestupidity
      ujust update
    else
        echo "" &> /dev/null
    fi
      echo "" &> /dev/null
      }



  wheresteam(){
        if [ -d "$FlatpakSteamInstallDir" ]; then
                flatpak run com.valvesoftware.Steam "$@"
        else
                steam "$@"
            fi
                echo "" &> /dev/null
            }

  wheresteaminstall(){
        rm -rf "$Headcrab_Downgrader_Path" &> /dev/null
        if [ -d "$FlatpakSteamInstallDir" ]; then
               cd "$FlatpakSteamInstallDir"/
        else
                cd "$SteamInstallDir"/
            fi
               echo "" &> /dev/null
            }

    revertsteam(){
      wheresteaminstall
      if [ -f steam.cfg ]; then
        rm steam.cfg
      else
        echo "steam.cfg does not exist"
      fi
        rm .steam-disable-steamrt64-client &> /dev/null
        touch .steam-enable-steamrt64-client &> /dev/null
        chmod 777 steam.sh
        rm steam.sh
        purgemillennishit
        echo "Reverting Client Back To Vannila State.."
        wheresteam -exitsteam &> /dev/null
        }

    purgemillennishit(){
    echo "Searching For Millennium"
    wheresteaminstall
      if [ -f "ubuntu12_32/libXtst.so.6" ]; then
        echo "Unlinking Millennium"
        rm "ubuntu12_32/libXtst.so.6"
      else
        echo "Millennium Not Found"
      fi
        echo "" &> /dev/null
        }


  PurgeHeadcrab(){
    echo "Bashing The Headcrab With A Cr0wbar.."
    revertsteam
    fixtrashite
    }
    
main(){
  echo "Headcrab Uninstaller"
  PurgeHeadcrab
  echo "Relaunch Steam Application In The Vannila State"
}

main
