<div align="center">
    <h1 align="center">
        <img align="center" alt="Caveo App" title="App Template" src=".gitlab/caveo_logo.png"  width=20%/>
    </h1>
</div>

## Informações:
>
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
## Deploy iOS

1. Atualmente os deploys para testFlight são realizados através do Fastlane

2. O projeto possui um Makefile para ajudar nesse processo. 

3. Execute `pod install` antes de executar o comando `make deploy_testflight `

4. Se for a primeira vez que esta realizando o deploy em sua máquina é necessário instalar os certificados. Para isso basta executar `make install_certificates`

___
## Deploy Android

1. Atuamente não estamos utilizando o Fastlane

2. Para gerar o AppBundle basta executar o comando `flutter build appbundle`

3. Com o AppBundle gerado basta inclui-lo manualmente na biblioteca de bundles no [console](https://play.google.com/console/u/0/developers/7672221632036842215/app-list?pli=1) do projeto. 

___
## Preview Caveo
<p align="center">
  <img src=".gitlab/home_view.gif" width=25%>
</p>