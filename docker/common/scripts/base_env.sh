[[ ! -z $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 

export AFLPP_PATH=/workspace/binaries/AFLplusplus_modified/
