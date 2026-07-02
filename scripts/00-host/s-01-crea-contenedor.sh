docker run -i -t \
-v /tmp/.X11-unix:/tmp/.X11-unix \
-v ${UNAM_HOME}:${UNAM_HOME} \
--name c-jlg-proy-final \
--hostname h-jlg-proy-final.fi.unam \
--network bda_network --ip 172.22.0.22 \
-p 1521:1521 \
--shm-size=2gb \
-e DISPLAY=$DISPLAY ol-jlg:1.0 bash
