param([string]$Archive, [switch]$QuickOnly, [switch]$DownloadOnly)
$ErrorActionPreference = 'Stop'
function Hash-Archive([string]$File) {
    $s = [IO.File]::OpenRead($File)
    $alg = [Security.Cryptography.SHA256]::Create()
    try { return [BitConverter]::ToString($alg.ComputeHash($s)).Replace('-','').ToLowerInvariant() } finally { $s.Dispose(); $alg.Dispose() }
}
if ($QuickOnly) {
    $name = 'LaoWu-Cursor-Quick.zip'
    $expected = '0407bed6b3c1d679e08138310b4655a10fd95db275c2355dfbbdbe5f7a83f69c'
    $parts = @(
        ,@('LaoWu-Cursor-Quick.zip.001','18de0c7d1e81c3b101af258c5024bec50d7e7be42d625f405d1c66ac83de33e3')
        ,@('LaoWu-Cursor-Quick.zip.002','9e7f72c11661f08f34b61812f72a24f94d2b1c9e249ee750e4c198e0bae60680')
        ,@('LaoWu-Cursor-Quick.zip.003','fd3160132123dc7c366e2dad2c7234166d8e5a99fffc21f39c91b9ddb9946048')
        ,@('LaoWu-Cursor-Quick.zip.004','8a538d050f6b2509a813a6faaff4a5a549de428ff34fec05f0e37a45e0c19c30')
        ,@('LaoWu-Cursor-Quick.zip.005','a380d4c47cc0ce9b9c50361b4600f9bce922742d7fa7cf9b933a3f5d79278c88')
        ,@('LaoWu-Cursor-Quick.zip.006','cc06f2a5fdfcfe1cc61473925f42c31d8f488a250a34947ed626476ddbf4f23c')
        ,@('LaoWu-Cursor-Quick.zip.007','17768c66e42bfde8c80d347bc5d3b1e501ee11161fa5150c4bed112bb4498be9')
        ,@('LaoWu-Cursor-Quick.zip.008','d48e2c90302b619366ed23c36cc194a535c4845a560f350d4c76445c91385e57')
        ,@('LaoWu-Cursor-Quick.zip.009','08e5d708c246fcaa1678d8e646f84a440abd518d532d70faf9de21c6dc741feb')
        ,@('LaoWu-Cursor-Quick.zip.010','427fa82448270f4c9a6d57a2c74b8618ac2d2f0546edb6e1bd80a6681197843e')
        ,@('LaoWu-Cursor-Quick.zip.011','259e295ad09dcc88d173208505a79b061a524c022664416c5595f2102ae8020e')
        ,@('LaoWu-Cursor-Quick.zip.012','79105616043c333ff9e10d39c624fd7b68510ef7a3883e5b41c7749c58149acb')
        ,@('LaoWu-Cursor-Quick.zip.013','bf443b08a32f354fd00f1c41b61c5435646e30fa8c7c97399f20ba29d8f40368')
        ,@('LaoWu-Cursor-Quick.zip.014','28ebff9e6bc12da450cca1afab32c7405fd00459e5808c6fc96f1bca7e4cad74')
        ,@('LaoWu-Cursor-Quick.zip.015','9a116820168d522cf9242080774a875ebfbadd55244b9d577ff57a0feb3faa2c')
        ,@('LaoWu-Cursor-Quick.zip.016','cc45189a24664cf8fba2c21443ad3e7994a9a59560312d4259fa6f690c225891')
        ,@('LaoWu-Cursor-Quick.zip.017','5ce059e9c6290c19fe3daefd8a20651297ac308d876a087262c93e0502886dff')
        ,@('LaoWu-Cursor-Quick.zip.018','9ff881550382138cf02be5b870b66ab71487a87a68f9c2a924939cea33eb3b42')
        ,@('LaoWu-Cursor-Quick.zip.019','ca3458f7a444f16b2b64a43f7facdddbf263c6be26b02d4c0e30a91a43149120')
        ,@('LaoWu-Cursor-Quick.zip.020','f4e0b4c2fe2fb8f31b2143c4f8aad3ff4af0ff276a0c18601361a4c8dfc27e1f')
        ,@('LaoWu-Cursor-Quick.zip.021','51b06f9ac3a44382176314644542a1c2d1c5433cab8f28df310ed16496b0bca5')
        ,@('LaoWu-Cursor-Quick.zip.022','a2eb46934ea53886d557199f3bcca210cb6d60d74acc2f50dadfceb177a9ca02')
        ,@('LaoWu-Cursor-Quick.zip.023','23e421b19a553e8fc60099e4be5de841cf2d7ec939ff36065bab5b808e195222')
        ,@('LaoWu-Cursor-Quick.zip.024','37fd5c77baad583deb487e76f1f8993e519014eae328f3a2908f9ac1804e097e')
        ,@('LaoWu-Cursor-Quick.zip.025','c0f7152888b6a34fdbed15d6ee4465dd543980c08bb01dfda988c93a13289471')
        ,@('LaoWu-Cursor-Quick.zip.026','46dd4c7501e246cd7ef791f6d93d1502a69b00ee488ab9b0e9d69cd70b2eb92d')
        ,@('LaoWu-Cursor-Quick.zip.027','efea4a18a3bb2c13f107d037260e8c5fb85bb4685946448e7bda61732f2170b9')
        ,@('LaoWu-Cursor-Quick.zip.028','e8681e27f014d3629ff5152d0cad41b10b0e6dc8e61f8ae2f402cd01d18e9c01')
        ,@('LaoWu-Cursor-Quick.zip.029','a4e6ae9780e9d68a43a4b5df165d2bed265f82ad945cd110c4dac7b0a8c0d5d1')
        ,@('LaoWu-Cursor-Quick.zip.030','3a1f91a0e2ceff91d3fdf4f07dd8b28dbefcb90b9cf7ee54550df1165623dd37')
        ,@('LaoWu-Cursor-Quick.zip.031','aeaf259efb258dd3c02110b00032423313103250ddd404c40c9b47c7237fa5b2')
        ,@('LaoWu-Cursor-Quick.zip.032','d9292abcef7ecdeef0732fc8ddfcba2d5dae5570f13671c3462a7ca845360769')
        ,@('LaoWu-Cursor-Quick.zip.033','a25480bf32618c40c617f175c69d425ec5c8feb76979c75f5d0834df80a6e357')
        ,@('LaoWu-Cursor-Quick.zip.034','e94b3adadd642b4486c16c60be0f0a8e04761bf5e871784925463a7eeb616578')
        ,@('LaoWu-Cursor-Quick.zip.035','875e6f0f66a54569c783263d4a42db9debb583d2c7d8ed19f2ea2e48cb57cb31')
        ,@('LaoWu-Cursor-Quick.zip.036','f294a47a4345ac5d70f67953cfd8f54e0330db9055a9fc1a41b90e4b590b8cc8')
        ,@('LaoWu-Cursor-Quick.zip.037','7e77a42c1b3bf13245a68520165201fcff08b95cd599c9530b6271abd9c35c85')
        ,@('LaoWu-Cursor-Quick.zip.038','5f05c168079b2d526cb47e023a07dc5ffcf554d9c6e7cdc98a95f7eeb24c6d76')
        ,@('LaoWu-Cursor-Quick.zip.039','4531a9268e09ce5b90ba9f0d95a6b1e8d2105889f8a5187d9faf52dcb50c5517')
        ,@('LaoWu-Cursor-Quick.zip.040','db1f9aae527b1da6d7b3a61ba69fa81513d39efb3ef71abd423e4f9055b33e93')
        ,@('LaoWu-Cursor-Quick.zip.041','02db3f76ac2d3b9e86766df2e4a43b6c62c3bc7e574bd7b3cf412c5ad7c6489e')
        ,@('LaoWu-Cursor-Quick.zip.042','55b7ee8cea43ac748542420cc5861294e318c022afbfe7bb235e0778ef1f8e5b')
        ,@('LaoWu-Cursor-Quick.zip.043','b750d9edc08f21c03444b364d1fa7b5965c54eaf0e2783edef3a6e44d465a658')
        ,@('LaoWu-Cursor-Quick.zip.044','2590c8ec8c315cc22ca8fd36e9689bfc6e230ee3d87a4cdfb0a4579d87a79807')
        ,@('LaoWu-Cursor-Quick.zip.045','e2b45217f80cd3a84ed9fd4301c19fd44345199174bc213ed2500a5feb5d403b')
        ,@('LaoWu-Cursor-Quick.zip.046','7c0a4b75d2042a5aba9a50aec8fbe1d90cd69530582bc1cf802d16a27589af89')
        ,@('LaoWu-Cursor-Quick.zip.047','86c48d357844a5c57791079cb818d5d8d6322e9214c52bdc9ee73ac8ecfdaad6')
        ,@('LaoWu-Cursor-Quick.zip.048','0e4592304aba0cdd751653602831f30bf3abfee4e115ce8c09352f8f87386fa9')
        ,@('LaoWu-Cursor-Quick.zip.049','a9fcf05d391cfcc338830817d913a29ccab59053798f8409da1249139ff35b0d')
        ,@('LaoWu-Cursor-Quick.zip.050','4222b4775df4752b3f0c57dab5fe40d535df1fb6537b414266ce4a8ea1326d10')
        ,@('LaoWu-Cursor-Quick.zip.051','6896199a2345acb084c64b713ac1e2c24f69e7ffca688c9629c77c87f270fab1')
        ,@('LaoWu-Cursor-Quick.zip.052','b44d1eef5fdc63c6e30afe363e13b7e36896e2912caa88eee9424b1c76c623dc')
        ,@('LaoWu-Cursor-Quick.zip.053','24e17ca224294ead7e3a0fc21181be6f02363c771bbf74e0152e22ce33814c22')
        ,@('LaoWu-Cursor-Quick.zip.054','ef2eb0a2ef0c03ab7e9554493669c2479ac059719729c6a22dea527e48ae9a42')
    )
} else {
    $name = 'LaoWu-Cursor-Windows.zip'
    $expected = 'e51c0d616d31ae140edeaac60cea15bed07c90d6b0496d68759efc57c8f7680e'
    $parts = @(
        ,@('LaoWu-Cursor-Windows.zip.001','56f906f74e49602585e9cb8055fdbf87ee9d8f93b34b158871ca1cf1168fe90f')
        ,@('LaoWu-Cursor-Windows.zip.002','c4086504b4d594855f26512d0dcd7f67657f38a723ce9c8b7f4d4fb8f7b0006b')
        ,@('LaoWu-Cursor-Windows.zip.003','e694b6708c7484317f248466cf5f6f498f465990f53b73f99083a6c95627479e')
        ,@('LaoWu-Cursor-Windows.zip.004','b33a7f8993c353b0adda19185a7896badeea45feed0e1825769a9eaef47fec1c')
        ,@('LaoWu-Cursor-Windows.zip.005','92b54f811947aa5ba3ff5e336860749c908a0a46e050bd245ae190f6cb297e1c')
        ,@('LaoWu-Cursor-Windows.zip.006','f9ce45e8293ff7ef3f51338cfd9dd9ffe3cea0691f012bd4306e1a4190abdbc6')
        ,@('LaoWu-Cursor-Windows.zip.007','8a68c564bd9babaad0c278a8c2d0415f4a95337a0c087530f1b46f95fcac7673')
        ,@('LaoWu-Cursor-Windows.zip.008','6ea2c7bc95d8381d2b78c8dfaec1db165ec7eaf4b78bb654706f846f50985edf')
        ,@('LaoWu-Cursor-Windows.zip.009','aadec339d7a1100f969b928b42f3c43129fe243970ae501b74767b601380fcf6')
        ,@('LaoWu-Cursor-Windows.zip.010','b95f6854c9a7ca5db14274ce9b84e35a15f8a0c87eaeb175a78c1c0654838a0e')
        ,@('LaoWu-Cursor-Windows.zip.011','31bae9db9637d0a41ca8189504de38b94e71e2419bf1d286f682c59e9cc0c01e')
        ,@('LaoWu-Cursor-Windows.zip.012','ff9fef0caf326c7d4063e1484dba8bafdcf05a8522569e5fb1c4d60dfd93d694')
        ,@('LaoWu-Cursor-Windows.zip.013','0912a8995c74b43e96b595ebcb0150891c18db93791ddbfcedfd720024fa5839')
        ,@('LaoWu-Cursor-Windows.zip.014','5cfa3a25e3adb0ad63f717af2f25c8a1268309ae984f4c8cd25a39d54cdf3e81')
        ,@('LaoWu-Cursor-Windows.zip.015','ba5fae2742efc3253f3b8dcb1a330a925cadf23c8a82f4433f509b289471a8d1')
        ,@('LaoWu-Cursor-Windows.zip.016','d6423904a5ff2947f7e5b1d3e9acc70f9c6d131dc0363e8451dad795572629a8')
        ,@('LaoWu-Cursor-Windows.zip.017','96e939c1150b16087c99dda4397544ed955f061e928cb29f9862d326f0a2b10b')
        ,@('LaoWu-Cursor-Windows.zip.018','848221c6984a9b2c262132e5cfa58917801b89fefd7a19726247ccf8d75d6ad3')
        ,@('LaoWu-Cursor-Windows.zip.019','5ca84ba5a70a8cddf86eb5f3439bdf6aec22ac0020676d3568d5b539972965db')
        ,@('LaoWu-Cursor-Windows.zip.020','1e0c4024979676c1ca9b3349a8eec52ce532e28f20bf8bbea2d2b161f8948f05')
        ,@('LaoWu-Cursor-Windows.zip.021','e335b06708e6a2f893a4158880a27083ee6a57ff4ab6e8d7f0b727ec65ea9828')
        ,@('LaoWu-Cursor-Windows.zip.022','9f2327c5bd0b23d58a9d15c57e2efae5965fd0557cf342013916daad8d987efa')
        ,@('LaoWu-Cursor-Windows.zip.023','927cc2d56df8d81cfb75ed81a98487bddeab11c2458a84a1d51feeee2ae9f064')
        ,@('LaoWu-Cursor-Windows.zip.024','e017e16ea2213eb028cbd5c47e24629acf3c9fb076ec8f38429695d69f2c02fb')
        ,@('LaoWu-Cursor-Windows.zip.025','9d552d6e8c6b8e32fc636b8b22766095871959dcedaef3d1a0d9f8aa480b420a')
        ,@('LaoWu-Cursor-Windows.zip.026','fa8e19dd5caefe5e757eff5519f6f8f8aa6a9ade1d94acf358163f49a9f4ff76')
        ,@('LaoWu-Cursor-Windows.zip.027','8ec1b5f7c53a944f865872f5a9b54b98174145f9a1a4559368e44defc141f5d1')
        ,@('LaoWu-Cursor-Windows.zip.028','0e9715fbe5eb955093e5e72eb716862e15bf457c4378f27edd24a3560f5365e7')
        ,@('LaoWu-Cursor-Windows.zip.029','d124173087d6ca69c6b9ee49b27656fb7951a47c045206973e184ef1f4413290')
        ,@('LaoWu-Cursor-Windows.zip.030','b294670e3ec53091d7fd4534a98c76f442d122797226b4e64a9b00590fe7454b')
        ,@('LaoWu-Cursor-Windows.zip.031','73061e851ea91aed3f25ebacf379f8e40ede2118d04fdc49074d261dc62f970c')
        ,@('LaoWu-Cursor-Windows.zip.032','1701e15281deed60d4b5a5039bf7c6338831da2b8fff1182f6b489a8002b04eb')
        ,@('LaoWu-Cursor-Windows.zip.033','2d10141969c408d5bc8b21b1076045b76a1619f08b4cffe358d1d31aaf2b6055')
        ,@('LaoWu-Cursor-Windows.zip.034','728d53d4e3c8f31d9f9b404074fad3c94886e1d21e3b3809e9957e2a5e36bb8e')
        ,@('LaoWu-Cursor-Windows.zip.035','882a8a5e75c7f8cf53e539ca334aa2aa8e469a5a32830ff40ce289242f89006e')
        ,@('LaoWu-Cursor-Windows.zip.036','2b3f862b9e89754ba0cf5ac3e9809d0f4c7fea9619b8c8b969b141ceba0c6244')
        ,@('LaoWu-Cursor-Windows.zip.037','2ea17d6c87a3809d8b7cb09b0285ae0772ed8e6f92011bfc9700335be03de20a')
        ,@('LaoWu-Cursor-Windows.zip.038','82267644878a8fe9b132d2f113c40493f6b56a832340be4e0d0dbade367c0805')
        ,@('LaoWu-Cursor-Windows.zip.039','560814b7cd4927c71dc76df8e1d657c19ac0d75a1f267597d6ddd50735bbaf18')
        ,@('LaoWu-Cursor-Windows.zip.040','41bd246efab45ed990428e900becb3d5b56fd0471ae09aa55236d64c8ccacb15')
        ,@('LaoWu-Cursor-Windows.zip.041','9fc52ab08178645010a8aa45f54b128e450802d6880b2eb7a402db34d2ac1dc4')
        ,@('LaoWu-Cursor-Windows.zip.042','d6eec53e42835a29627335216426984670ce1156607413a738f81366ed7a4bd6')
        ,@('LaoWu-Cursor-Windows.zip.043','51d2f50199dddd0bea93e465cd988aae63ee84bbb2df29bbbf6d6c4b39e7626f')
        ,@('LaoWu-Cursor-Windows.zip.044','869e2efaa4e0527ea02f7de09a9a7ecf13f13e46b064e7efa43351573d440fb3')
        ,@('LaoWu-Cursor-Windows.zip.045','f14f8b675cf4d794eec0307088f0186feaaf72770fbf4ffc3b3ca63a16d3cc47')
        ,@('LaoWu-Cursor-Windows.zip.046','0b19325cdb3d8726d3e619c9d46536d4e5bd5001847ff77876c9a962cfc34679')
        ,@('LaoWu-Cursor-Windows.zip.047','caf1c3a0e5e364492c8a8ba010bdd3f3a6f54f4f272ff162ee9fcd1c1e24be1c')
        ,@('LaoWu-Cursor-Windows.zip.048','7e8b5288bd8da4c6dc7f8faa4ee70c2d0dfaed862adc8b1e71f9e53e13191c66')
        ,@('LaoWu-Cursor-Windows.zip.049','f94ed3d5ff016d8d4d5f9b21487f48b859afc9fae71dc7161da3b182726f29b3')
        ,@('LaoWu-Cursor-Windows.zip.050','03ce4be191768854cad881cc14e8ab004a9a8575c7b4acafa30de8311f51b015')
        ,@('LaoWu-Cursor-Windows.zip.051','a60f1fa19384b6a150e738e7dad7d452c8d62de42caa544adc6d073c86d9c6cb')
        ,@('LaoWu-Cursor-Windows.zip.052','fec4c8d862756abd4faf8264c29050d60b1eb6a58628b08a0c6234b5f2166363')
        ,@('LaoWu-Cursor-Windows.zip.053','788218a6b38aab2e48a4cb522f23f242c646dc54e5e31f72fbf846ea145dfeb6')
        ,@('LaoWu-Cursor-Windows.zip.054','0fd900898bb759271e69c64aba2cdc5ede0ff648cd2e005addf228b675a1130a')
        ,@('LaoWu-Cursor-Windows.zip.055','e3c5cb40ace9b47c373aba62f88845d92feaa3b0ba19df2f0ae851032b4e0314')
        ,@('LaoWu-Cursor-Windows.zip.056','1a729505fddfbfe9ed8fe7f6d4b46ba0b483ec5860c8c0902ea00844db549ad8')
        ,@('LaoWu-Cursor-Windows.zip.057','79b93facc0fc1b1a6020a17b65eb7a8986c42139d42f00936d29f7eedc354637')
        ,@('LaoWu-Cursor-Windows.zip.058','350c05f536a2355742db1e70807ae5009c4e5108e8c3630fbb30c431616a29f1')
        ,@('LaoWu-Cursor-Windows.zip.059','a99a868525b368616c3e36bbe6678f20fc243a76cde9842de4cded3398078c3d')
        ,@('LaoWu-Cursor-Windows.zip.060','d871287b08ec60267f12a37e3ccbd24e01cd1a40764321c27afe67f7417d8647')
        ,@('LaoWu-Cursor-Windows.zip.061','ca9768d249c0f60c15014db7230704a19e28604a979adad05872583de7024251')
        ,@('LaoWu-Cursor-Windows.zip.062','cd5f5f47ca8a16bc9c958a383bef2ec0a142428b61c47f4840b2f41210d92cd1')
        ,@('LaoWu-Cursor-Windows.zip.063','2ce0feade9cd5e6c06a104ba7ab1fb0182131f45f8d66aa93c960de3fbf04b38')
        ,@('LaoWu-Cursor-Windows.zip.064','dd1223b14892847a09ba2a99bd6b0cceab0227233edd92aff7b69eae8973c51b')
        ,@('LaoWu-Cursor-Windows.zip.065','6ae39c205868d20ab2185e34b613828e5993afac46b544f9db4f388b57e435cf')
        ,@('LaoWu-Cursor-Windows.zip.066','f6bf9286e1e99767c15d784ed58ddcd60f3f5c3fb593f8b29033cef1d8c669f8')
    )
}
$cache = Join-Path $env:LOCALAPPDATA 'CursorThemes\Downloads\laowu-cursor\v1.1.0'
[void][IO.Directory]::CreateDirectory($cache)
if (!$Archive) {
    $Archive = Join-Path $cache $name
    if (!(Test-Path -LiteralPath $Archive) -or (Hash-Archive $Archive) -ne $expected) {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor 3072
        $pieces = @()
        foreach ($part in $parts) {
            $file = Join-Path $cache $part[0]
            if (!(Test-Path -LiteralPath $file) -or (Hash-Archive $file) -ne $part[1]) {
                $download = $file + '.' + [guid]::NewGuid().ToString('N')
                for ($attempt=0; $attempt -lt 4; $attempt++) {
                    try {
                        (New-Object Net.WebClient).DownloadFile(('https://github.com/SSWWAAme/laowu-cursor/releases/download/v1.1.0/' + $part[0]), $download)
                        if ((Hash-Archive $download) -ne $part[1]) { throw '分段下载校验失败' }
                        Move-Item -LiteralPath $download -Destination $file -Force
                        break
                    } catch { if ($attempt -eq 3) { throw }; Start-Sleep -Seconds 2 }
                }
            }
            $pieces += $file
        }
        $joined = $Archive + '.' + [guid]::NewGuid().ToString('N')
        $target = [IO.File]::Open($joined,'CreateNew','Write','None')
        try {
            $buf=New-Object byte[] 1048576
            foreach ($file in $pieces) {
                $s=[IO.File]::OpenRead($file)
                try { while (($n=$s.Read($buf,0,$buf.Length)) -gt 0) { $target.Write($buf,0,$n) } } finally { $s.Dispose() }
            }
        } finally { $target.Dispose() }
        if ((Hash-Archive $joined) -ne $expected) { throw '合并后的 ZIP 未通过完整性检查' }
        Move-Item -LiteralPath $joined -Destination $Archive -Force
        foreach ($file in $pieces) { Remove-Item -LiteralPath $file -Force }
    }
}
if ((Hash-Archive $Archive) -ne $expected) { throw '完整包 SHA-256 校验失败' }
if ($QuickOnly -or $DownloadOnly) { Write-Output $Archive; return }
$tmp = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString('N'))
[void][IO.Directory]::CreateDirectory($tmp)
try {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    [IO.Compression.ZipFile]::ExtractToDirectory($Archive,$tmp)
    & (Join-Path $tmp 'Windows（需要全部下载本文件夹）\install-windows.ps1')
} finally {
    Remove-Item -LiteralPath $tmp -Recurse -Force
}
