
Самый простой пример:

```yaml
stages:
  - hello

hello_gitlab:
  stage: hello
  image: 
    name: localhost:5000/root/hello/onec_edt:8.3.25.1560_2024.2.5_16 # полное имя образа
  tags: 
    - runnertag # тег раннера
  script:
    - echo "hello"
```