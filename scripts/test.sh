for (( x=0; x<=9; ++x ))
do
    container_name=postgres-test-"$x"
    dir1=/dev/shm/$container_name
    dir2=/dev/shm/2$container_name
    rm -rf $dir2/*
    rm -rf $dir1/*
    mkdir -m 777 -p $dir1
    mkdir -m 777 -p $dir2    
    docker run \
    -v $dir1:/workspace/fuzzing/ \
    -v $dir2:/workspace/logs/ \
    -m 10gb --shm-size=5gb --cpus=3 -itd \
    -e SQLSIM_POSTGRES_URI=postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres \
    --name $container_name griffin_postgres
    docker exec -it $container_name bash /workspace/scripts/start_all.sh
done

