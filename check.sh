

mkdir -p logs
for i in 8 9
do
   docker run -v $PWD:/test -ti rockylinux:$i bash -c "/test/install-rhel.sh && /opt/python/3.9.23/bin/python -V" >& logs/rockylinux-$i.log 
done

for i in focal jammy noble
do
  docker run -v $PWD:/test -ti rockylinux:8 bash -c "/test/install-rhel.sh && /opt/python/3.9.23/bin/python -V" >& logs/ubuntu-$i.log 
done
