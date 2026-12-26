[English](README.md) | **Türkçe**

<div align="center">
<a href="https://www.patreon.com/checkout/patientx?rid=30204682">
  <img src="https://shields.io/badge/Patreon-Support%20My%20Work-F96854?style=for-the-badge&logo=patreon&logoColor=white" alt="Patreon'da destek ol" />
</a>
</div> 

<div align="center">

# ComfyUI-ZLUDA

AMD ekran kartlarında daha iyi performans için ZLUDA kullanan, yalnızca Windows'a özel ComfyUI sürümü.

</div>

*** Bu projenin sonunda ulaştığı 1000 yıldız için hepinize teşekkürler. Burada yapılabilecek çok az şey kaldı. RDNA kartlar (5000, 6000-7000 veya 9000 serisi ve çeşitli yeni APU'lar) gibi güncel bir donanımınız varsa LÜTFEN BUNUN YERİNE ROCM FORKUNU KULLANIN. Onun bir geleceği var, bunun işi bitti. Yalnızca güncel tutuyorum, ama bir gün ComfyUI'a gelen bir güncelleme bunun burada çalışmasını kalıcı olarak engelleyebilir.

*** RDNA1'den RDNA4'e YENİ PROJE: [comfyui-rocm](https://github.com/patientx-cfz/comfyui-rocm). AMD'nin TheRock deposundaki resmi ROCm ve PyTorch paketlerini kullanıyor. Şu an RDNA1'den (5000 serisi) en yeni RDNA4'e (9000 serisi) kadar her ekran kartını destekliyor. Comfyui-Zluda'dan farklı: ComfyUI'ı başlatmak için zluda veya başka üçüncü parti uygulama kullanmıyor ve kısmen taşınabilir. Ekran kartınızı (desteklenenler arasından) otomatik algılayıp gerekli ROCm ve PyTorch paketleriyle birlikte triton, sage-attention, flash-attention ve bitsandbytes kuruyor. Bir deneyin! ***

<details>
<summary><strong>ZLUDA KLASÖRÜNDEKİ NCCL.DLL İÇİN TROJAN UYARISI ALANLAR</strong></summary>

Geliştiricinin sözleriyle: "nccl.dll sahte (dummy) bir dosyadır, hiçbir şey yapmaz. Fonksiyonlarından biri çağrıldığında yalnızca 'desteklenmiyor' durumu döndürür. nccl.dll ve cufftw.dll yalnızca uyumluluk için eklenmiş sahte dosyalardır (onlar olmadan açılmayı reddeden ama onları nadiren kullanan ya da hiç kullanmayan uygulamaları çalıştırmak için).

zluda.exe Windows API'sine müdahale eder ve bazı DLL'leri enjekte eder. Bu davranış bazı antivirüslerce zararlı sayılabilir, ama kullanıcıya zarar vermez.

Nightly derlemeyi yaptığımda bilgisayarımdaki Windows Defender dahil antivirüsler bunları zararlı olarak algılamamıştı. Ama nedense nightly derleme artık bende de virüs olarak algılanıyor."

**ÇÖZÜM: UYARIYI YOK SAYIN VE ZLUDA KLASÖRÜNÜ (daha iyisi tüm comfyui-zluda klasörünü) DEFENDER DIŞINDA TUTUN.**
</details>

<details>
<summary><strong>Yenilikler (19-03-2026)</strong> [:: ltxv2.3 i2v iş akışı eklendi ::] </summary>

### Son Güncellemeler

 workflows klasörüne, hızlı ve verimli olacak ve en az belleği kullanacak şekilde tasarlanmış bir ltx2.3 iş akışı (workflow) eklendi. i2v içindir ve ltxv2.3 modelinin yalnızca distilled sürümünü kullanır; upscale yok, ikinci aşama yok. (Kijai'nin bir iş akışını temel alır).

 cfz-caching node'larına basit bir "cfz-cudnn" node'u eklendi. HERHANGİ bir node'a bağlanabilir VE hiçbir yere çıktı vermeden de çalışır. Örneğin şöyle kullanılabilir (sırf VAE'nin çalışması için):

 <img width="842" height="255" alt="image" src="https://github.com/user-attachments/assets/085848e6-814a-4c28-9b79-356e50ad57c1" />

Bu örnekte node'u görsele bağlamadan cuDNN'i yalnızca VAE decode için kapatıp sonrasında açıyoruz (bağlayabilirdik de, sadece nasıl çalıştığını gösteriyor).

- Arkadaşımız sfinktah'ın ComfyUI'da cuDNN'i otomatik açıp kapatan etkileyici çözümü "ovum-cudnn-wrapper" node'u artık install-n kullanıldığında otomatik kuruluyor. Node'un GitHub sayfasına gidip yıldız vermeyi unutmayın: [https://github.com/sfinktah/ovum-cudnn-wrapper](https://github.com/sfinktah/ovum-cudnn-wrapper). Ayrıca kijai'nin mükemmel wan wrapper node paketini temel alan yeni bir "wan 2.2 i2v iş akışı" cfz/workflows klasörüne eklendi. Deneyin; görsel girişini kaldırıp t2v olarak da kullanabilirsiniz (bunun için doğru LoRA'larla). Lütfen node'ları dikkatlice okuyun.

- **Node kayıt klasörü değiştirildi ve CFZ-Condition-Caching node'u eklendi. Conditioning'leri (temelde prompt'ları) kaydedip yüklemenizi sağlar. İki açıdan yardımcı olur: aynı prompt'ları tekrar tekrar kullanıyorsanız clip aşamasını atlar, DAHA ÖNEMLİSİ clip modelini hiç yüklemez; böylece başta ana model olmak üzere diğer şeyler için daha fazla belleğiniz kalır. (Şu node paketini temel alır: [https://github.com/alastor-666-1933/caching_to_not_waste](https://github.com/alastor-666-1933/caching_to_not_waste))

<img width="1292" height="979" alt="Screenshot 2025-09-02 182907" src="https://github.com/user-attachments/assets/e7ab712b-4adc-426a-932a-acd0e49a30e0" />

* Node'ların iş akışlarınızda nasıl kullanılacağına dair örnek bir iş akışı da yükledim. Tam çalışır halde değil; kendi iş akışlarınıza nasıl dahil edeceğiniz konusunda fikir vermesi için duruyor.

- CFZ klasörüne **"cfz-vae-loader" node'u eklendi**: başlatma komutunda `--fp16-vae` vb. kullanmadan VAE hassasiyetini anında değiştirmeyi sağlar. Bu önemli, çünkü "WAN" fp16 ile daha hızlı çalışırken Flux fp16 VAE kullanılırsa siyah çıktı verir. ComfyUI'ı normal başlatın ve yalnızca o model türünde değiştirmek için bu node'u WAN iş akışınıza ekleyin.

- comfyui.bat veya comfyui-n.bat güncelleme yapamıyorsa **update.bat kullanın** (güncellenmesi gereken dosyalar bunlarsa silin, update.bat çalıştırın). Sonrasında comfyui(-n).bat dosyanızı çalıştırdığınızda doğru ZLUDA'yı kopyalayıp kullanır.

- Yeni kurulum yöntemi için **pakete dahil ZLUDA sürümü** 3.9.5 nightly'ye (mevcut en son sürüm) **güncellendi**. Bu kurulumda en son AMD ekran sürücülerini kullanmak ZORUNDASINIZ, yoksa ileride sorun çıkar (sürücü >= 25.5.1).

### Yeni Node'lar

- cuDNN ile çalışmayan bazı modeller için (yeni kurulum yönteminde varsayılan olarak açık) **"CFZ Cudnn Toggle" node'u eklendi**. Kullanımı:
  - KSampler'dan önce bağlayın (latent_image girişi veya herhangi bir latent girişi)
  - cuDNN'i kapatın
  - VAE decode'dan sonra (sorunların çoğu burada olur) cuDNN'i tekrar açın
  - VAE decode'dan sonra ekleyin, audio_output seçip save audio node'una bağlayın
  - Şimdi cuDNN'i açın

- **"CFZ Checkpoint Loader" tamamen yeniden yazıldı**: önceki sürüm bozuktu ve onunla yükleme yapıp yarıda çıkarsanız modelleri bozabiliyordu. Yeni sürüm checkpoint yüklemesinin dışında çalışır, orijinal dosyaya dokunmaz ve modeli quantize ederken önce bir kopyasını alır.
  - Lütfen "cfz_checkpoint_loader.py" dosyasını silin ve yeni eklenen "cfz_patcher.py" dosyasını kullanın
  - Üç ayrı node içerir; çok daha güvenli ve iyidir

**Not**: Her iki node da "cfz" klasöründedir. Kullanmak için custom_nodes içine kopyalayın; ComfyUI'ı bir sonraki açışınızda görünürler. Bulmak için "cfz" diye arayın.

### Model Düzeltmeleri

- **Florence2 düzeltildi** (muhtemelen başka bazı node'lar da): "do_sample" seçeneğini kapatmanız, yani True'dan False'a çevirmeniz gerekiyor. Artık node'u düzenlemeden çalışıyor.

### Özel ZLUDA Sürümleri

- **Her ZLUDA sürümü için destek eklendi**: istediğiniz HIP sürümleriyle (6.1 - 6.2 gibi) kullanmak için. Kurulumdan sonra:
  1. Uygulamayı kapatın
  2. `patchzluda2.bat` dosyasını çalıştırın
  3. Kullanmak istediğiniz ZLUDA derlemesinin adresini soracak
  4. [lshqqytiger'ın ZLUDA forkundan](https://github.com/lshqqytiger/ZLUDA/releases) seçin
  5. Bağlantıyı sağ tıkla yapıştırın (doğru bağlantı örneği: `https://github.com/lshqqytiger/ZLUDA/releases/download/rel.d60bddbc870827566b3d2d417e00e1d2d8acc026/ZLUDA-windows-rocm6-amd64.zip`)
  6. Enter'a basın; o ZLUDA sizin için ComfyUI'a yamanır

### Belgeler

- **"Küçük Flux Rehberi" eklendi**: düşük VRAM kullanmayı amaçlar ve Flux üretimini çalıştırmak için gereken temel dosyaları verir. [Rehberi görüntüle](../fluxguide.md)

</details>

## Ön Gereksinimler

* GIT: [https://git-scm.com/download/win](https://git-scm.com/download/win). Kurulum sırasında Git'i sistem PATH'ine eklemek için "Use Git from the Windows Command line and also from 3rd-party-software" kutusunu işaretlemeyi unutmayın.
* Python 3.11.9 veya üstü (Triton kullanmak için en az 3.12): [https://www.python.org/downloads/windows/](https://www.python.org/downloads/windows/) (*Microsoft Store sürümü çalışmaz.*). "Customize Python" ekranındayken "Add Python to PATH" kutusunu işaretleyin.
* Visual C++ Runtime kütüphanesi: [https://aka.ms/vs/17/release/vc_redist.x64.exe](https://aka.ms/vs/17/release/vc_redist.x64.exe)
* Visual Studio Build Tools: [https://aka.ms/vs/17/release/vs_BuildTools.exe](https://aka.ms/vs/17/release/vs_BuildTools.exe)

## Kurulum (Yalnızca Windows)
### Önemli Not
Kullanıcı klasörünüze, Windows veya Program Files klasörlerinin içine **KURMAYIN**. İngilizce olmayan karakter içeren bir klasöre kurmayın. En iyisi istediğiniz sürücünün kök dizinine kurmaktır.

<details>
<summary><strong>Eski Ryzen APU'lar ve RX400-500 serisi ekran kartları için (HIP 5.7.1)</strong></summary>

Not: SDK 5.7.1 ve eski ZLUDA'nın çalışması için eski sürücülere ihtiyacınız *olabilir*. En son sürücülerle hata alıyorsanız daha eski bir sürüm kurun (25.5.1 altı).

1. "[https://www.amd.com/en/developer/resources/rocm-hub/hip-sdk.html](https://www.amd.com/en/developer/resources/rocm-hub/hip-sdk.html)" adresinden HIP SDK 5.7.1'i kurun: "Windows 10 & 11 5.7.1 HIP SDK"

2. Sistem ortam değişkenlerinizde aşağıdaki değişiklikleri yapın (yönergeler [burada](https://imatest.atlassian.net/wiki/spaces/KB/pages/12049809418/Editing+System+Environment+Variables)):

  * Sistem Değişkenleri'ne (kullanıcı değişkenleri değil) `HIP_PATH` ve `HIP_PATH_57` ekleyin; ikisinin de değeri `C:\Program Files\AMD\ROCm\5.7\` olmalı
  * PATH sistem değişkeninde `C:\Program Files\AMD\ROCm\5.7\bin` olduğundan emin olun. Yoksa ekleyin.
  * HIP_PATH ve HIP_PATH_57 sistem değişkenlerinin var olduğundan emin olun; ikisinin de değeri `C:\Program Files\AMD\ROCm\5.7\` olmalı

3. Ekran kartınızın kütüphane dosyalarını (HIP 5.7.1 için) Brknsoul deposundan indirin: [https://github.com/brknsoul/ROCmLibs](https://github.com/brknsoul/ROCmLibs) veya [https://www.mediafire.com/file/boobrm5vjg7ev50/rocBLAS-HIP5.7.1-win%2528old_gpu%2529.rar/file](https://www.mediafire.com/file/boobrm5vjg7ev50/rocBLAS-HIP5.7.1-win%2528old_gpu%2529.rar/file)

* `C:\Program Files\AMD\ROCm\5.7\bin\rocblas` klasörüne gidin, "library" klasörünü bulun ve içindeki dosyaları başka bir yere yedekleyin.

* İndirdiğiniz optimize kütüphane arşivini açıp dosyaları library klasörüne koyun (gerekirse üzerine yazın): `C:\Program Files\AMD\ROCm\5.7\bin\rocblas\library`

* Arşivde bir rocblas.dll dosyası da olabilir; varsa `C:\Program Files\AMD\ROCm\5.7\bin` içine kopyalayın

4. Sisteminizi yeniden başlatın.

5. Bir cmd penceresi açın. En kolayı: Windows Gezgini'nde uygulamayı kurmak istediğiniz klasöre veya sürücüye gidin, adres çubuğuna "cmd" yazıp Enter'a basın.

6. Şu komutları tek tek kopyalayın ve her birinden sonra Enter'a basın:

```bash
git clone -b pre24patched https://github.com/patientx/ComfyUI-Zluda 
```

```bash
cd ComfyUI-Zluda
```

```bash
install-for-older-amd.bat
```

* Uygulamayı daha sonra çalıştırmak için `comfyui.bat` dosyasını veya masaüstündeki kısayolunu kullanabilirsiniz. Önerim, `comfyui.bat` dosyasını başka bir adla kopyalayıp o kopyayı düzenlemeniz; böylece güncellemede sorun yaşamazsınız.
</details>

<details>
<summary><strong>VEGA'dan 6700'e kadar AMD ekran kartları için</strong> (HIP 6.2.4)</summary>

  **ÖNEMLİ**: Bu kurulum yönteminde en son ekran sürücülerine sahip olmak ZORUNDASINIZ (25.5.1 üstü sürücü gerekir)

Aşağıdaki kartlar için HIP 6.4.2 sürücüleri mevcut olmalı (ancak test edilmediler ve bazıları yeni triton-miopen bileşenleriyle çalışmayabilir). 6.2.4'ten 6.4.2'ye güncelliyorsanız **önce 6.2.4'ü kaldırın, sonra Program Files klasörünüzden ROCm dizinini silin**; aksi halde kaldırdıktan sonra bile sorun çıkabilir.

| **Kart Türü**  | **Model Numaraları** | **gfx kodu** |
| ------------- | ------------- | ------------- |
| AMD Radeon  | RX 5500XT  | gfx1012 |
| AMD Radeon  | RX 5700XT | gfx1010 |
| AMD Radeon  | Pro 540  | gfx1011 |
| AMD Radeon  | RX 6500, 6500XT, 6500M, 6400, 6300, 6450, W6400 | gfx1034 |
| AMD Radeon  | RX 6600/6600XT  | gfx1032 |
| AMD Radeon  | RX 6700/6700XT  | gfx1031 |
| **Mobil ve Tümleşik** |  |  |
| AMD Radeon  | RX 780M/ 740M / Ryzen Z1  | gfx1103 |
| AMD Radeon  | RX 660M / 680M  | gfx1035 |
| AMD Radeon Graphics | 128SP (tüm 7000 serisi tümleşik grafik varyantları) | gfx1036 |

* [`install-legacy.bat` ile eski bir kurulum yöntemi hâlâ mevcut (bu eski "install.bat"). miopen-triton bileşenlerini içermez, ama bu kartlardaki sorunların çoğunu çözdüğümüz için standart kurulumu kesinlikle öneririm. İsterseniz yine hip 5.7.1 kurup kartınızın hip 5.7.1 veya 6.2.4 kütüphanelerini kullanabilirsiniz; miopen bileşenlerini kurmanız gerekmez. `install-legacy.bat` kullanılabilir, ama önce install-n.bat deneyin, sorun yaşarsanız eskisine dönün.]

1. [AMD ROCm Hub](https://www.amd.com/en/developer/resources/rocm-hub/hip-sdk.html) üzerinden HIP SDK 6.2.4'ü kurun: "Windows 10 & 11 6.2.4 HIP SDK"

2. Sistem ortam değişkenlerinizde aşağıdaki değişiklikleri yapın (yönergeler [burada](https://imatest.atlassian.net/wiki/spaces/KB/pages/12049809418/Editing+System+Environment+Variables)):

* Sistem Değişkenleri'ne (kullanıcı değişkenleri değil) `HIP_PATH` ve `HIP_PATH_62` ekleyin; ikisinin de değeri `C:\Program Files\AMD\ROCm\6.2\` olmalı

* PATH sistem değişkeninde `C:\Program Files\AMD\ROCm\6.2\bin` olduğundan emin olun. Yoksa ekleyin.

3. Ek paketi [Google Drive](https://drive.google.com/file/d/1Gvg3hxNEj2Vsd2nQgwadrUEY6dYXy0H9/view?usp=sharing) üzerinden (veya [alternatif kaynaktan](https://www.mediafire.com/file/ooawc9s34sazerr/HIP-SDK-extension(zluda395).zip/file)) indirin

* Ek paketi `C:\Program Files\AMD\ROCm\6.2` içine açın; sorulursa dosyaların üzerine yazın

* Ekran kartınızın kütüphane dosyalarını [likelovewant deposundan](https://github.com/likelovewant/ROCmLibs-for-gfx1103-AMD780M-APU/releases/tag/v0.6.2.4) indirin (HIP 6.2.4 için)

* `C:\Program Files\AMD\ROCm\6.2\bin\rocblas` klasörüne gidin; bir "library" klasörü olmalı. **İçindeki dosyaları başka bir yere yedekleyin.**

* İndirdiğiniz optimize kütüphane arşivini açıp dosyaları library klasörüne koyun (gerekirse üzerine yazın): `C:\Program Files\AMD\ROCm\6.2\bin\rocblas\library`

* Arşivde `rocblas.dll` dosyası varsa `C:\Program Files\AMD\ROCm\6.2\bin` içine kopyalayın

4. **Sisteminizi yeniden başlatın**

5. Bir komut istemi açın. En kolayı: Windows Gezgini'nde uygulamayı kurmak istediğiniz klasöre veya sürücüye gidin, adres çubuğuna "cmd" yazıp Enter'a basın

* Şu komutları tek tek kopyalayın ve her birinden sonra Enter'a basın:

```bash
git clone https://github.com/patientx/ComfyUI-Zluda
```

```bash
cd ComfyUI-Zluda
```

```bash
install-n.bat
```
</details>

<details>
<summary><strong>6800 ve üstü AMD ekran kartları için (7000 ve 9000 serisi dahil)</strong></summary>

**ÖNEMLİ**
- Bu kurulum yönteminde en son ekran sürücülerine sahip olmak ZORUNDASINIZ (25.5.1 üstü)

1. [AMD ROCm Hub](https://www.amd.com/en/developer/resources/rocm-hub/hip-sdk.html) üzerinden HIP SDK 6.4.2'yi kurun: "Windows 10 & 11 6.4.2 HIP SDK"

2. Sistem ortam değişkenlerinizde aşağıdaki değişiklikleri yapın (yönergeler [burada](https://imatest.atlassian.net/wiki/spaces/KB/pages/12049809418/Editing+System+Environment+Variables)):

* Sistem Değişkenleri'ne (kullanıcı değişkenleri değil) `HIP_PATH` ve `HIP_PATH_64` ekleyin; ikisinin de değeri `C:\Program Files\AMD\ROCm\6.4\` olmalı

* PATH sistem değişkeninde `C:\Program Files\AMD\ROCm\6.4\bin` olduğundan emin olun. Yoksa ekleyin.

3. **Sisteminizi yeniden başlatın**

4. Bir komut istemi açın. En kolayı: Windows Gezgini'nde uygulamayı kurmak istediğiniz klasöre veya sürücüye gidin, adres çubuğuna "cmd" yazıp Enter'a basın

* Şu komutları tek tek kopyalayın ve her birinden sonra Enter'a basın:

```bash
git clone https://github.com/patientx/ComfyUI-Zluda
```

```bash
cd ComfyUI-Zluda
```

```bash
install-n.bat
```

EKRAN KARTINIZ HIP 6.4.2'NİN DESTEKLEDİKLERİ ARASINDA DEĞİLSE:

* Ekran kartınızın kütüphane dosyalarını [desteklenmeyen kartlar için 6.4.2 kütüphanelerinden](https://github.com/likelovewant/ROCmLibs-for-gfx1103-AMD780M-APU/releases/tag/v0.6.4.2) indirin (HIP 6.4.2 için)
* `C:\Program Files\AMD\ROCm\6.4\bin\rocblas` klasörüne gidin; bir "library" klasörü olmalı. **İçindeki dosyaları başka bir yere yedekleyin.**
* İndirdiğiniz optimize kütüphane arşivini açıp dosyaları library klasörüne koyun (gerekirse üzerine yazın): `C:\Program Files\AMD\ROCm\6.4\bin\rocblas\library`
* Arşivde `rocblas.dll` dosyası varsa `C:\Program Files\AMD\ROCm\6.4\bin` içine kopyalayın

</details>

## İlk Çalıştırma
* Önceki tüm adımları doğru yaptıysanız hatasız kurulur ve ComfyUI-ZLUDA ilk kez başlar. Elinizde checkpoint varsa ComfyUI'ın varsayılan iş akışlarıyla kullanabilmek için `models/checkpoints` klasörüne kopyalayın. Özel klasörler belirtmek için [ComfyUI'ın Extra Model Paths YAML dosyasını](https://docs.comfy.org/development/core-concepts/models) kullanabilirsiniz.

* İlk üretim normalden uzun sürer; ZLUDA ekran kartınız için derleme yapar. Bunu her yeni model türü için bir kez yapar. Gereklidir ve kaçınılmazdır.
* Sonraki çalıştırmalarda `comfyui-n.bat` kullanın (eski bir ekran kartınız yoksa; varsa `comfyui.bat`).
* Özel ayarlarınızı yazılım güncellemelerinde üzerine yazılmayan `comfyui-user.bat` dosyasına ekleyebilirsiniz.

## ComfyUI-ZLUDA'yı Güncelleme
* comfyui.bat her çalıştırıldığında ZLUDA uyumlu en son sürüme otomatik güncellenir. ComfyUI'ın Software Update özelliğini kullanmak kurulumunuzu bozabilir. Her zaman ya başlatıcı bat dosyasına güvenin ya da `git pull` yapın.
* Eklentileri güncellemek için yalnızca ComfyUI-Manager kullanın (Manager -> Custom Nodes Manager -> Filtreyi Installed yapın -> pencerenin altındaki Check Update'e tıklayın)

## Sorun Giderme
### Uyumsuzluklar
- comfyui-zluda'yı koyacağınız klasör adlarında İngilizce olmayan karakter KULLANMAYIN.
- `xformers` zluda ile kullanılamaz; onu gerektiren node'lar / paketler çalışmaz.
- Sisteminizde eski NVIDIA ekran sürücüsü kalıntısı olmadığından emin olun.
  
### Sık Karşılaşılan Hata Mesajları
- `module 'torch.compiler' has no attribute 'is_compiling'` hatası: başlatıcı bat dosyasına `--disable-async-offload` ekleyin. (bu artık her iki bat dosyasında varsayılan olarak var; onsuz deneyin, çalışıyorsa sorun yok.) (teşekkürler https://github.com/nota-rudveld)
- `caffe2_nvrtc.dll` ile ilgili hatalar: HIP'i doğru kurduğunuzdan ve PATH'te göründüğünden eminseniz, lütfen Windows Store'daki python'u KULLANMAYIN; verilen bağlantıyı veya resmi siteden 3.11'i kullanın. Windows Store python'unu kaldırıp sitedekini kurduktan sonra venv klasörünü silin ve install.bat dosyasını yeniden çalıştırın.
- VAE decode aşamasında `RuntimeError: GET was unable to find an engine to execute this computation` veya `RuntimeError: FIND was unable to find an engine to execute this computation`: ksampler latent ile VAE decode arasında CFZ CUDNN Toggle node'unu kullanın. enable_cudnn ayarını "False" bırakın; bu, komut satırından ComfyUI'ı kapatana kadar o oturum boyunca geçerli kalır. Böylece bu hatayı bir daha görmezsiniz.

<img width="667" height="350" alt="Screenshot 2025-08-25 123335" src="https://github.com/user-attachments/assets/db56d460-34aa-4fda-94e2-f0bae7162691" />

Bu node conditioning veya görsel yükleme vb. arasında da kullanılabilir, yalnızca latent ile VAE decode arasında değil. Ayrıca ayarı kapatan basit bir iş akışında kullanıp ardından oturumun geri kalanında herhangi bir iş akışını sorunsuz kullanabilirsiniz. (comfyui-zluda'yı başlattıktan sonra cfz klasöründeki [1step-cudnn-disabler-workflow](https://github.com/patientx/ComfyUI-Zluda/blob/master/cfz/workflows/1step-cudnn-disabler-workflow.json) iş akışını bir kez çalıştırmayı deneyin; herhangi bir sd15 veya sdxl modeliyle çalışır, 1 adımlık bir görsel üretip önizler, kaydetmez.) O iş akışı bir kez çalıştıktan sonra istediğiniz iş akışına geçin veya yenisini açın.

### Triton ile İlgili Hatalar
- Visual Studio 2022'yi kaldırın (kurulu ve hata alıyorsanız), "https://aka.ms/vs/17/release/vs_BuildTools.exe" kurun ve ComfyUI'ı "Developer Command Prompt" ile çalıştırın. Çoğu kişinin buna ihtiyacı olmaz ama yine de deneyin.
- En sonda, VAE decode sırasında `RuntimeError: CUDNN_BACKEND_OPERATIONGRAPH_DESCRIPTOR: cudnnFinalize FailedmiopenStatusInternalError cudnn_status: miopenStatusUnknownError` alırsanız, resmi ComfyUI node'larındaki veya Tiled-Diffusion'daki (benim tercihim) tiled VAE decode'u kullanın. VAE decode genel olarak tiled VAE decode ile daha iyidir.
* 7900XT kullanıcıları için not: comfyui-n veya comfyui-user, Triton çekirdek testinin ortasında kapanıyorsa şu issue'daki yönergeleri izleyin: https://github.com/patientx/ComfyUI-Zluda/issues/384#issuecomment-3619519443
  
### Kurulumu Sıfırlama ve Önbellekleri Temizleme
- Bunlarla çözemiyor ve sıfırdan başlamak istiyorsanız "venv" klasörünü silin ve tüm kurulumu adım adım yeniden yapın.
- pip önbelleğinizi silin: "C:\Users\USERNAME\AppData\Local\pip\cache". venv etkinken şununla da yapabilirsiniz: `pip cache purge`
- Aşağıdaki klasörlerin önbelleğini temizlemek için Comfyui-ZLUDA klasöründeki `cache-clean.bat` dosyasını çalıştırın (modellerin yeniden derlenmesi gerekir ama hataları giderebilir):
  1. `C:\Users\kullaniciadiniz\AppData\Local\ZLUDA\ComputeCache`
  2. `C:\Users\kullaniciadiniz\.miopen`
  3. `C:\Users\kullaniciadiniz\.triton`
- git pull ile en son sürüme geçemiyorsanız şu komutları çalıştırın: `git fetch --all`, ardından `git reset --hard origin/master`

### ComfyUI Tümleşik Grafik Birimini Kullanıyorsa
- AMD tümleşik ekran kartınız varsa (örn. AMD Radeon(TM) Graphics) ortam değişkenlerinize `HIP_VISIBLE_DEVICES=1` eklemeniz gerekir. Kullanılabilecek diğer değişkenler: `ROCR_VISIBLE_DEVICES=1` `HCC_AMDGPU_TARGET=1`. Bu temelde 1 numaralı ekran kartını kullanmasını söyler (birden fazla kartınız varsa numara farklı olabilir).
  Aksi halde varsayılan olarak tümleşik kartınızı kullanır ve büyük ihtimalle çalışmaz. Bu davranış ROCm sürücüsündeki bir hatadan kaynaklanır.

  
## Teşekkürler

- [ComfyUI](https://github.com/comfyanonymous/ComfyUI)
- [SdNext ZLUDA Wiki](https://github.com/vladmandic/sdnext/wiki/ZLUDA)
- [ROCm kütüphaneleri için Brknsoul](https://github.com/brknsoul/ROCmLibs)
- [ROCm kütüphaneleri için likelovewant](https://github.com/likelovewant/ROCmLibs-for-gfx1103-AMD780M-APU/releases/tag/v0.6.2.4)
- [Lshqqytiger](https://github.com/lshqqytiger/ZLUDA)
- [LeagueRaINi](https://github.com/LeagueRaINi/ComfyUI)
- [ComfyUI-Manager](https://github.com/ltdrdata/ComfyUI-Manager)
- [Sfinktah](https://github.com/sfinktah)
- [jeremymeyers](https://github.com/jeremymeyers)
