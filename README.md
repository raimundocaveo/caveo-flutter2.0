<div align="center">
    <h1 align="center">
        <img align="center" alt="Caveo App Logo" title="App Template" src=".github/caveo_logo.png"  width=20%/>
    </h1>
</div>

## Informações:
> Importante usar o PURO (https://puro.dev/reference/manual/) a versão do flutter para esse projeto é 3.16.9 caso haja inclusão de novas features que depende de versão mais novas suguro realizar um teste de regressão em TODO APP. 
>**iOS**
>
>- RVM
>- Swift 5
>- iOS >= 13
>- Fastlane
>
>**Android**
>
>- Min SDK version: 19
>- Target SDK version: 33

## Acessos:
>   
> **Firebase**
>
> - [Crashlytics](https://console.firebase.google.com/u/0/project/caveo-app-notification/crashlytics/app/ios:br.com.caveo.caveoapp/)
> - [Analytics](https://console.firebase.google.com/u/0/project/caveo-app-notification/analytics/app/ios:br.com.caveo.caveoapp/overview)
>
> **MixPanel**
>
>- [Dashboard](https://mixpanel.com/project/2728437/view/3264581/app/boards#id=4554292)
>
> **Postman**
>- [Documentação](https://web.postman.co/workspace/My-Workspace~ae7a4d19-9390-4211-83a9-85aeced0653a/overview)

---

## Configuração do ambiente da API

A Caveo atualmente possui duas variávies de ambiente. Uma definida em ```/lib/.env.dart``` usada na parte legado do código e a outra definida em ```/lib/api/setup/api_host.dart``` usada no código novo

---

## Instalação

Atualmente não possuimos flavors no projeto.

1. `flutter pub get`
2. `flutter run`

---

## Push Notification

O projeto da Caveo não possui jera push para isso, normalmente é utilizado um ambiente usando google api que está pronto nesse [link](https://web.postman.co/workspace/My-Workspace~ae7a4d19-9390-4211-83a9-85aeced0653a/collection/20083936-6e4a1931-9e87-4364-ac0d-c652d85d6f20?ctx=documentation)
> Um detalhe importante para esse teste é possuir o token/deviceId do seu dispositivo, para isso basta pesquisar por `getToken()` e colocar um breakpoint para obter o token e prosseguir com os testes. 

<div align="center">
    <h1>
        <img  alt="Caveo App" title="App Template" src=".github/push_notification_postman.png" />
    </h1>
</div>



## Deploy iOS

1. Atualmente os deploys para testFlight são realizados através do Fastlane

2. O projeto possui um Makefile para ajudar nesse processo. 

3. Execute `pod install` antes de executar o comando `make deploy_testflight `

4. Se for a primeira vez que está realizando o deploy em sua máquina é necessário instalar os certificados. Para isso basta executar `make install_certificates`

___
## Deploy Android

1. Atuamente não estamos utilizando o Fastlane

2. Para gerar o AppBundle basta executar o comando `flutter build appbundle`

3. Com o AppBundle gerado basta inclui-lo manualmente na biblioteca de bundles no [console](https://play.google.com/console/u/0/developers/7672221632036842215/app-list?pli=1) do projeto. 

___
