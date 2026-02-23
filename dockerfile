FROM python:3.11
COPY ./ /req_com1/

RUN cd /req_com1 && \
    pip config set global.index-url https://mirrors.tuna.tsinghua.edu.cn/pypi/web/simple && \
    pip install --no-cache-dir -r requirements.txt

WORKDIR /req_com1/

CMD ["python", "run.py"]