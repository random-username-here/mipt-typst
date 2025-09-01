###
### util.sh -- Utilities for makefile
###

###
### Returns common ancestor of two given paths
###
function common_path
{
	A="$(realpath $1)/"
	B="$(realpath $2)/"
	COMMON=
  	OLD_IFS=$IFS; IFS=/
	for ITEM in $A; do
		TRY="$COMMON$ITEM/"
    	case $B in
	    	$TRY*) ;;
    		*) break ;;
    	esac
		COMMON=$TRY
  	done
	IFS=$OLD_IFS
  	echo ${COMMON%/}
}

###
### Finds chapters (folders with doc.typ) in given folder
###

function find_chapters
{
	for DIR in $(ls $1); do
		if ! [ -f "$DIR/doc.typ" ]; then continue; fi
		echo "$DIR"
	done
}

CMD=$1
shift

case $CMD in
	common_path) common_path $@ ;;
	find_chapters) find_chapters $@ ;;
	*) echo "Unknown command '$CMD'"; exit 1 ;;
esac
