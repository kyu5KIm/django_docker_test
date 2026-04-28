# python 3.12 버전을 기반으로 하는 이미지를 사용합니다.
FROM python:3.12  

# 작업 디렉토리를 설정합니다.
ENV PYTHONDONTWRITEBYTECODE=1
# Python 출력이 버퍼링되지 않도록 설정합니다.
ENV PYTHONUNBUFFERED=1

# 필요한 시스템 패키지를 설치합니다.
WORKDIR /code

# 의존성 파일을 복사하고 필요한 패키지를 설치합니다.
COPY requirements.txt .
# --no-cache-dir 옵션을 사용하여 pip가 설치된 패키지 캐시를 사용하지 않도록 합니다.
RUN pip install --no-cache-dir -r requirements.txt

# 애플리케이션 코드를 복사합니다.
COPY . .

# Django의 collectstatic 명령을 실행하여 정적 파일을 수집합니다.
RUN python manage.py collectstatic --noinput

# Gunicorn을 사용하여 애플리케이션을 실행합니다.
CMD ["gunicorn", "django_docker.wsgi:application", "--config", "gunicorn.conf.py"]