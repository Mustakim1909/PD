; ModuleID = 'marshal_methods.arm64-v8a.ll'
source_filename = "marshal_methods.arm64-v8a.ll"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128"
target triple = "aarch64-unknown-linux-android21"

%struct.MarshalMethodName = type {
	i64, ; uint64_t id
	ptr ; char* name
}

%struct.MarshalMethodsManagedClass = type {
	i32, ; uint32_t token
	ptr ; MonoClass klass
}

@assembly_image_cache = dso_local local_unnamed_addr global [142 x ptr] zeroinitializer, align 8

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [284 x i64] [
	i64 98382396393917666, ; 0: Microsoft.Extensions.Primitives.dll => 0x15d8644ad360ce2 => 46
	i64 120698629574877762, ; 1: Mono.Android => 0x1accec39cafe242 => 141
	i64 131669012237370309, ; 2: Microsoft.Maui.Essentials.dll => 0x1d3c844de55c3c5 => 51
	i64 196720943101637631, ; 3: System.Linq.Expressions.dll => 0x2bae4a7cd73f3ff => 100
	i64 210515253464952879, ; 4: Xamarin.AndroidX.Collection.dll => 0x2ebe681f694702f => 58
	i64 232391251801502327, ; 5: Xamarin.AndroidX.SavedState.dll => 0x3399e9cbc897277 => 75
	i64 545109961164950392, ; 6: fi/Microsoft.Maui.Controls.resources.dll => 0x7909e9f1ec38b78 => 7
	i64 750875890346172408, ; 7: System.Threading.Thread => 0xa6ba5a4da7d1ff8 => 130
	i64 799765834175365804, ; 8: System.ComponentModel.dll => 0xb1956c9f18442ac => 91
	i64 849051935479314978, ; 9: hi/Microsoft.Maui.Controls.resources.dll => 0xbc8703ca21a3a22 => 10
	i64 872800313462103108, ; 10: Xamarin.AndroidX.DrawerLayout => 0xc1ccf42c3c21c44 => 63
	i64 964003131647442271, ; 11: HtmlAgilityPack => 0xd60d3bda035bd5f => 37
	i64 1120440138749646132, ; 12: Xamarin.Google.Android.Material.dll => 0xf8c9a5eae431534 => 79
	i64 1121665720830085036, ; 13: nb/Microsoft.Maui.Controls.resources.dll => 0xf90f507becf47ac => 18
	i64 1369545283391376210, ; 14: Xamarin.AndroidX.Navigation.Fragment.dll => 0x13019a2dd85acb52 => 71
	i64 1476839205573959279, ; 15: System.Net.Primitives.dll => 0x147ec96ece9b1e6f => 107
	i64 1486715745332614827, ; 16: Microsoft.Maui.Controls.dll => 0x14a1e017ea87d6ab => 48
	i64 1513467482682125403, ; 17: Mono.Android.Runtime => 0x1500eaa8245f6c5b => 140
	i64 1537168428375924959, ; 18: System.Threading.Thread.dll => 0x15551e8a954ae0df => 130
	i64 1556147632182429976, ; 19: ko/Microsoft.Maui.Controls.resources.dll => 0x15988c06d24c8918 => 16
	i64 1624659445732251991, ; 20: Xamarin.AndroidX.AppCompat.AppCompatResources.dll => 0x168bf32877da9957 => 56
	i64 1628611045998245443, ; 21: Xamarin.AndroidX.Lifecycle.ViewModelSavedState.dll => 0x1699fd1e1a00b643 => 68
	i64 1735388228521408345, ; 22: System.Net.Mail.dll => 0x181556663c69b759 => 104
	i64 1743969030606105336, ; 23: System.Memory.dll => 0x1833d297e88f2af8 => 102
	i64 1767386781656293639, ; 24: System.Private.Uri.dll => 0x188704e9f5582107 => 116
	i64 1795316252682057001, ; 25: Xamarin.AndroidX.AppCompat.dll => 0x18ea3e9eac997529 => 55
	i64 1835311033149317475, ; 26: es\Microsoft.Maui.Controls.resources => 0x197855a927386163 => 6
	i64 1836611346387731153, ; 27: Xamarin.AndroidX.SavedState => 0x197cf449ebe482d1 => 75
	i64 1865037103900624886, ; 28: Microsoft.Bcl.AsyncInterfaces => 0x19e1f15d56eb87f6 => 38
	i64 1881198190668717030, ; 29: tr\Microsoft.Maui.Controls.resources => 0x1a1b5bc992ea9be6 => 28
	i64 1920760634179481754, ; 30: Microsoft.Maui.Controls.Xaml => 0x1aa7e99ec2d2709a => 49
	i64 1959996714666907089, ; 31: tr/Microsoft.Maui.Controls.resources.dll => 0x1b334ea0a2a755d1 => 28
	i64 1981742497975770890, ; 32: Xamarin.AndroidX.Lifecycle.ViewModel.dll => 0x1b80904d5c241f0a => 67
	i64 1983698669889758782, ; 33: cs/Microsoft.Maui.Controls.resources.dll => 0x1b87836e2031a63e => 2
	i64 2019660174692588140, ; 34: pl/Microsoft.Maui.Controls.resources.dll => 0x1c07463a6f8e1a6c => 20
	i64 2040001226662520565, ; 35: System.Threading.Tasks.Extensions.dll => 0x1c4f8a4ea894a6f5 => 129
	i64 2262844636196693701, ; 36: Xamarin.AndroidX.DrawerLayout.dll => 0x1f673d352266e6c5 => 63
	i64 2287834202362508563, ; 37: System.Collections.Concurrent => 0x1fc00515e8ce7513 => 83
	i64 2302323944321350744, ; 38: ru/Microsoft.Maui.Controls.resources.dll => 0x1ff37f6ddb267c58 => 24
	i64 2329709569556905518, ; 39: Xamarin.AndroidX.Lifecycle.LiveData.Core.dll => 0x2054ca829b447e2e => 66
	i64 2335503487726329082, ; 40: System.Text.Encodings.Web => 0x2069600c4d9d1cfa => 125
	i64 2470498323731680442, ; 41: Xamarin.AndroidX.CoordinatorLayout => 0x2248f922dc398cba => 59
	i64 2497223385847772520, ; 42: System.Runtime => 0x22a7eb7046413568 => 123
	i64 2547086958574651984, ; 43: Xamarin.AndroidX.Activity.dll => 0x2359121801df4a50 => 54
	i64 2602673633151553063, ; 44: th\Microsoft.Maui.Controls.resources => 0x241e8de13a460e27 => 27
	i64 2632269733008246987, ; 45: System.Net.NameResolution => 0x2487b36034f808cb => 105
	i64 2656907746661064104, ; 46: Microsoft.Extensions.DependencyInjection => 0x24df3b84c8b75da8 => 41
	i64 2662981627730767622, ; 47: cs\Microsoft.Maui.Controls.resources => 0x24f4cfae6c48af06 => 2
	i64 2895129759130297543, ; 48: fi\Microsoft.Maui.Controls.resources => 0x282d912d479fa4c7 => 7
	i64 3017136373564924869, ; 49: System.Net.WebProxy => 0x29df058bd93f63c5 => 113
	i64 3017704767998173186, ; 50: Xamarin.Google.Android.Material => 0x29e10a7f7d88a002 => 79
	i64 3289520064315143713, ; 51: Xamarin.AndroidX.Lifecycle.Common => 0x2da6b911e3063621 => 65
	i64 3311221304742556517, ; 52: System.Numerics.Vectors.dll => 0x2df3d23ba9e2b365 => 114
	i64 3325875462027654285, ; 53: System.Runtime.Numerics => 0x2e27e21c8958b48d => 120
	i64 3328853167529574890, ; 54: System.Net.Sockets.dll => 0x2e327651a008c1ea => 111
	i64 3344514922410554693, ; 55: Xamarin.KotlinX.Coroutines.Core.Jvm => 0x2e6a1a9a18463545 => 81
	i64 3397747728761535915, ; 56: HtmlAgilityPack.dll => 0x2f27398ea938bdab => 37
	i64 3429672777697402584, ; 57: Microsoft.Maui.Essentials => 0x2f98a5385a7b1ed8 => 51
	i64 3494946837667399002, ; 58: Microsoft.Extensions.Configuration => 0x30808ba1c00a455a => 39
	i64 3522470458906976663, ; 59: Xamarin.AndroidX.SwipeRefreshLayout => 0x30e2543832f52197 => 76
	i64 3551103847008531295, ; 60: System.Private.CoreLib.dll => 0x31480e226177735f => 138
	i64 3567343442040498961, ; 61: pt\Microsoft.Maui.Controls.resources => 0x3181bff5bea4ab11 => 22
	i64 3571415421602489686, ; 62: System.Runtime.dll => 0x319037675df7e556 => 123
	i64 3638003163729360188, ; 63: Microsoft.Extensions.Configuration.Abstractions => 0x327cc89a39d5f53c => 40
	i64 3647754201059316852, ; 64: System.Xml.ReaderWriter => 0x329f6d1e86145474 => 133
	i64 3655542548057982301, ; 65: Microsoft.Extensions.Configuration.dll => 0x32bb18945e52855d => 39
	i64 3716579019761409177, ; 66: netstandard.dll => 0x3393f0ed5c8c5c99 => 137
	i64 3727469159507183293, ; 67: Xamarin.AndroidX.RecyclerView => 0x33baa1739ba646bd => 74
	i64 3869221888984012293, ; 68: Microsoft.Extensions.Logging.dll => 0x35b23cceda0ed605 => 43
	i64 3890352374528606784, ; 69: Microsoft.Maui.Controls.Xaml.dll => 0x35fd4edf66e00240 => 49
	i64 3933965368022646939, ; 70: System.Net.Requests => 0x369840a8bfadc09b => 108
	i64 3966267475168208030, ; 71: System.Memory => 0x370b03412596249e => 102
	i64 4009997192427317104, ; 72: System.Runtime.Serialization.Primitives => 0x37a65f335cf1a770 => 122
	i64 4012716476054429642, ; 73: Microsoft.Playwright.dll => 0x37b0085feb94dfca => 53
	i64 4073500526318903918, ; 74: System.Private.Xml.dll => 0x3887fb25779ae26e => 117
	i64 4073631083018132676, ; 75: Microsoft.Maui.Controls.Compatibility.dll => 0x388871e311491cc4 => 47
	i64 4120493066591692148, ; 76: zh-Hant\Microsoft.Maui.Controls.resources => 0x392eee9cdda86574 => 33
	i64 4154383907710350974, ; 77: System.ComponentModel => 0x39a7562737acb67e => 91
	i64 4187479170553454871, ; 78: System.Linq.Expressions => 0x3a1cea1e912fa117 => 100
	i64 4205801962323029395, ; 79: System.ComponentModel.TypeConverter => 0x3a5e0299f7e7ad93 => 90
	i64 4356591372459378815, ; 80: vi/Microsoft.Maui.Controls.resources.dll => 0x3c75b8c562f9087f => 30
	i64 4373617458794931033, ; 81: System.IO.Pipes.dll => 0x3cb235e806eb2359 => 99
	i64 4477672992252076438, ; 82: System.Web.HttpUtility.dll => 0x3e23e3dcdb8ba196 => 132
	i64 4679594760078841447, ; 83: ar/Microsoft.Maui.Controls.resources.dll => 0x40f142a407475667 => 0
	i64 4716677666592453464, ; 84: System.Xml.XmlSerializer => 0x417501590542f358 => 135
	i64 4743821336939966868, ; 85: System.ComponentModel.Annotations => 0x41d5705f4239b194 => 88
	i64 4794310189461587505, ; 86: Xamarin.AndroidX.Activity => 0x4288cfb749e4c631 => 54
	i64 4795410492532947900, ; 87: Xamarin.AndroidX.SwipeRefreshLayout.dll => 0x428cb86f8f9b7bbc => 76
	i64 4814660307502931973, ; 88: System.Net.NameResolution.dll => 0x42d11c0a5ee2a005 => 105
	i64 4853321196694829351, ; 89: System.Runtime.Loader.dll => 0x435a75ea15de7927 => 119
	i64 5103417709280584325, ; 90: System.Collections.Specialized => 0x46d2fb5e161b6285 => 86
	i64 5182934613077526976, ; 91: System.Collections.Specialized.dll => 0x47ed7b91fa9009c0 => 86
	i64 5290786973231294105, ; 92: System.Runtime.Loader => 0x496ca6b869b72699 => 119
	i64 5471532531798518949, ; 93: sv\Microsoft.Maui.Controls.resources => 0x4beec9d926d82ca5 => 26
	i64 5522859530602327440, ; 94: uk\Microsoft.Maui.Controls.resources => 0x4ca5237b51eead90 => 29
	i64 5570799893513421663, ; 95: System.IO.Compression.Brotli => 0x4d4f74fcdfa6c35f => 97
	i64 5573260873512690141, ; 96: System.Security.Cryptography.dll => 0x4d58333c6e4ea1dd => 124
	i64 5692067934154308417, ; 97: Xamarin.AndroidX.ViewPager2.dll => 0x4efe49a0d4a8bb41 => 78
	i64 5979151488806146654, ; 98: System.Formats.Asn1 => 0x52fa3699a489d25e => 96
	i64 6068057819846744445, ; 99: ro/Microsoft.Maui.Controls.resources.dll => 0x5436126fec7f197d => 23
	i64 6200764641006662125, ; 100: ro\Microsoft.Maui.Controls.resources => 0x560d8a96830131ed => 23
	i64 6222399776351216807, ; 101: System.Text.Json.dll => 0x565a67a0ffe264a7 => 126
	i64 6357457916754632952, ; 102: _Microsoft.Android.Resource.Designer => 0x583a3a4ac2a7a0f8 => 34
	i64 6401687960814735282, ; 103: Xamarin.AndroidX.Lifecycle.LiveData.Core => 0x58d75d486341cfb2 => 66
	i64 6478287442656530074, ; 104: hr\Microsoft.Maui.Controls.resources => 0x59e7801b0c6a8e9a => 11
	i64 6548213210057960872, ; 105: Xamarin.AndroidX.CustomView.dll => 0x5adfed387b066da8 => 62
	i64 6560151584539558821, ; 106: Microsoft.Extensions.Options => 0x5b0a571be53243a5 => 45
	i64 6743165466166707109, ; 107: nl\Microsoft.Maui.Controls.resources => 0x5d948943c08c43a5 => 19
	i64 6777482997383978746, ; 108: pt/Microsoft.Maui.Controls.resources.dll => 0x5e0e74e0a2525efa => 22
	i64 6786606130239981554, ; 109: System.Diagnostics.TraceSource => 0x5e2ede51877147f2 => 95
	i64 6894844156784520562, ; 110: System.Numerics.Vectors => 0x5faf683aead1ad72 => 114
	i64 7220009545223068405, ; 111: sv/Microsoft.Maui.Controls.resources.dll => 0x6432a06d99f35af5 => 26
	i64 7270811800166795866, ; 112: System.Linq => 0x64e71ccf51a90a5a => 101
	i64 7377312882064240630, ; 113: System.ComponentModel.TypeConverter.dll => 0x66617afac45a2ff6 => 90
	i64 7489048572193775167, ; 114: System.ObjectModel => 0x67ee71ff6b419e3f => 115
	i64 7592577537120840276, ; 115: System.Diagnostics.Process => 0x695e410af5b2aa54 => 94
	i64 7654504624184590948, ; 116: System.Net.Http => 0x6a3a4366801b8264 => 103
	i64 7694700312542370399, ; 117: System.Net.Mail => 0x6ac9112a7e2cda5f => 104
	i64 7708790323521193081, ; 118: ms/Microsoft.Maui.Controls.resources.dll => 0x6afb1ff4d1730479 => 17
	i64 7714652370974252055, ; 119: System.Private.CoreLib => 0x6b0ff375198b9c17 => 138
	i64 7735352534559001595, ; 120: Xamarin.Kotlin.StdLib.dll => 0x6b597e2582ce8bfb => 80
	i64 7836164640616011524, ; 121: Xamarin.AndroidX.AppCompat.AppCompatResources => 0x6cbfa6390d64d704 => 56
	i64 8064050204834738623, ; 122: System.Collections.dll => 0x6fe942efa61731bf => 87
	i64 8083354569033831015, ; 123: Xamarin.AndroidX.Lifecycle.Common.dll => 0x702dd82730cad267 => 65
	i64 8087206902342787202, ; 124: System.Diagnostics.DiagnosticSource => 0x703b87d46f3aa082 => 93
	i64 8167236081217502503, ; 125: Java.Interop.dll => 0x7157d9f1a9b8fd27 => 139
	i64 8185542183669246576, ; 126: System.Collections => 0x7198e33f4794aa70 => 87
	i64 8246048515196606205, ; 127: Microsoft.Maui.Graphics.dll => 0x726fd96f64ee56fd => 52
	i64 8264926008854159966, ; 128: System.Diagnostics.Process.dll => 0x72b2ea6a64a3a25e => 94
	i64 8368701292315763008, ; 129: System.Security.Cryptography => 0x7423997c6fd56140 => 124
	i64 8400357532724379117, ; 130: Xamarin.AndroidX.Navigation.UI.dll => 0x749410ab44503ded => 73
	i64 8518412311883997971, ; 131: System.Collections.Immutable => 0x76377add7c28e313 => 84
	i64 8563666267364444763, ; 132: System.Private.Uri => 0x76d841191140ca5b => 116
	i64 8599632406834268464, ; 133: CommunityToolkit.Maui => 0x7758081c784b4930 => 35
	i64 8614108721271900878, ; 134: pt-BR/Microsoft.Maui.Controls.resources.dll => 0x778b763e14018ace => 21
	i64 8626175481042262068, ; 135: Java.Interop => 0x77b654e585b55834 => 139
	i64 8639588376636138208, ; 136: Xamarin.AndroidX.Navigation.Runtime => 0x77e5fbdaa2fda2e0 => 72
	i64 8677882282824630478, ; 137: pt-BR\Microsoft.Maui.Controls.resources => 0x786e07f5766b00ce => 21
	i64 8725526185868997716, ; 138: System.Diagnostics.DiagnosticSource.dll => 0x79174bd613173454 => 93
	i64 9045785047181495996, ; 139: zh-HK\Microsoft.Maui.Controls.resources => 0x7d891592e3cb0ebc => 31
	i64 9312692141327339315, ; 140: Xamarin.AndroidX.ViewPager2 => 0x813d54296a634f33 => 78
	i64 9324707631942237306, ; 141: Xamarin.AndroidX.AppCompat => 0x8168042fd44a7c7a => 55
	i64 9659729154652888475, ; 142: System.Text.RegularExpressions => 0x860e407c9991dd9b => 127
	i64 9678050649315576968, ; 143: Xamarin.AndroidX.CoordinatorLayout.dll => 0x864f57c9feb18c88 => 59
	i64 9702891218465930390, ; 144: System.Collections.NonGeneric.dll => 0x86a79827b2eb3c96 => 85
	i64 9808709177481450983, ; 145: Mono.Android.dll => 0x881f890734e555e7 => 141
	i64 9956195530459977388, ; 146: Microsoft.Maui => 0x8a2b8315b36616ac => 50
	i64 9991543690424095600, ; 147: es/Microsoft.Maui.Controls.resources.dll => 0x8aa9180c89861370 => 6
	i64 10038780035334861115, ; 148: System.Net.Http.dll => 0x8b50e941206af13b => 103
	i64 10051358222726253779, ; 149: System.Private.Xml => 0x8b7d990c97ccccd3 => 117
	i64 10092835686693276772, ; 150: Microsoft.Maui.Controls => 0x8c10f49539bd0c64 => 48
	i64 10143853363526200146, ; 151: da\Microsoft.Maui.Controls.resources => 0x8cc634e3c2a16b52 => 3
	i64 10229024438826829339, ; 152: Xamarin.AndroidX.CustomView => 0x8df4cb880b10061b => 62
	i64 10236703004850800690, ; 153: System.Net.ServicePoint.dll => 0x8e101325834e4832 => 110
	i64 10406448008575299332, ; 154: Xamarin.KotlinX.Coroutines.Core.Jvm.dll => 0x906b2153fcb3af04 => 81
	i64 10430153318873392755, ; 155: Xamarin.AndroidX.Core => 0x90bf592ea44f6673 => 60
	i64 10447083246144586668, ; 156: Microsoft.Bcl.AsyncInterfaces.dll => 0x90fb7edc816203ac => 38
	i64 10506226065143327199, ; 157: ca\Microsoft.Maui.Controls.resources => 0x91cd9cf11ed169df => 1
	i64 10785150219063592792, ; 158: System.Net.Primitives => 0x95ac8cfb68830758 => 107
	i64 10880838204485145808, ; 159: CommunityToolkit.Maui.dll => 0x970080b2a4d614d0 => 35
	i64 11002576679268595294, ; 160: Microsoft.Extensions.Logging.Abstractions => 0x98b1013215cd365e => 44
	i64 11009005086950030778, ; 161: Microsoft.Maui.dll => 0x98c7d7cc621ffdba => 50
	i64 11103970607964515343, ; 162: hu\Microsoft.Maui.Controls.resources => 0x9a193a6fc41a6c0f => 12
	i64 11162124722117608902, ; 163: Xamarin.AndroidX.ViewPager => 0x9ae7d54b986d05c6 => 77
	i64 11220793807500858938, ; 164: ja\Microsoft.Maui.Controls.resources => 0x9bb8448481fdd63a => 15
	i64 11226290749488709958, ; 165: Microsoft.Extensions.Options.dll => 0x9bcbcbf50c874146 => 45
	i64 11340910727871153756, ; 166: Xamarin.AndroidX.CursorAdapter => 0x9d630238642d465c => 61
	i64 11347436699239206956, ; 167: System.Xml.XmlSerializer.dll => 0x9d7a318e8162502c => 135
	i64 11485890710487134646, ; 168: System.Runtime.InteropServices => 0x9f6614bf0f8b71b6 => 118
	i64 11518296021396496455, ; 169: id\Microsoft.Maui.Controls.resources => 0x9fd9353475222047 => 13
	i64 11529969570048099689, ; 170: Xamarin.AndroidX.ViewPager.dll => 0xa002ae3c4dc7c569 => 77
	i64 11530571088791430846, ; 171: Microsoft.Extensions.Logging => 0xa004d1504ccd66be => 43
	i64 11597940890313164233, ; 172: netstandard => 0xa0f429ca8d1805c9 => 137
	i64 11705530742807338875, ; 173: he/Microsoft.Maui.Controls.resources.dll => 0xa272663128721f7b => 9
	i64 12040886584167504988, ; 174: System.Net.ServicePoint => 0xa719d28d8e121c5c => 110
	i64 12145679461940342714, ; 175: System.Text.Json => 0xa88e1f1ebcb62fba => 126
	i64 12201331334810686224, ; 176: System.Runtime.Serialization.Primitives.dll => 0xa953d6341e3bd310 => 122
	i64 12269460666702402136, ; 177: System.Collections.Immutable.dll => 0xaa45e178506c9258 => 84
	i64 12341818387765915815, ; 178: CommunityToolkit.Maui.Core.dll => 0xab46f26f152bf0a7 => 36
	i64 12451044538927396471, ; 179: Xamarin.AndroidX.Fragment.dll => 0xaccaff0a2955b677 => 64
	i64 12466513435562512481, ; 180: Xamarin.AndroidX.Loader.dll => 0xad01f3eb52569061 => 69
	i64 12475113361194491050, ; 181: _Microsoft.Android.Resource.Designer.dll => 0xad2081818aba1caa => 34
	i64 12517810545449516888, ; 182: System.Diagnostics.TraceSource.dll => 0xadb8325e6f283f58 => 95
	i64 12538491095302438457, ; 183: Xamarin.AndroidX.CardView.dll => 0xae01ab382ae67e39 => 57
	i64 12550732019250633519, ; 184: System.IO.Compression => 0xae2d28465e8e1b2f => 98
	i64 12681088699309157496, ; 185: it/Microsoft.Maui.Controls.resources.dll => 0xaffc46fc178aec78 => 14
	i64 12692505251873036360, ; 186: Microsoft.Playwright => 0xb024d6475fac1848 => 53
	i64 12700543734426720211, ; 187: Xamarin.AndroidX.Collection => 0xb041653c70d157d3 => 58
	i64 12823819093633476069, ; 188: th/Microsoft.Maui.Controls.resources.dll => 0xb1f75b85abe525e5 => 27
	i64 12835242264250840079, ; 189: System.IO.Pipes => 0xb21ff0d5d6c0740f => 99
	i64 12843321153144804894, ; 190: Microsoft.Extensions.Primitives => 0xb23ca48abd74d61e => 46
	i64 12859557719246324186, ; 191: System.Net.WebHeaderCollection.dll => 0xb276539ce04f41da => 112
	i64 13068258254871114833, ; 192: System.Runtime.Serialization.Formatters.dll => 0xb55bc7a4eaa8b451 => 121
	i64 13221551921002590604, ; 193: ca/Microsoft.Maui.Controls.resources.dll => 0xb77c636bdebe318c => 1
	i64 13222659110913276082, ; 194: ja/Microsoft.Maui.Controls.resources.dll => 0xb78052679c1178b2 => 15
	i64 13343850469010654401, ; 195: Mono.Android.Runtime.dll => 0xb92ee14d854f44c1 => 140
	i64 13381594904270902445, ; 196: he\Microsoft.Maui.Controls.resources => 0xb9b4f9aaad3e94ad => 9
	i64 13465488254036897740, ; 197: Xamarin.Kotlin.StdLib => 0xbadf06394d106fcc => 80
	i64 13467053111158216594, ; 198: uk/Microsoft.Maui.Controls.resources.dll => 0xbae49573fde79792 => 29
	i64 13540124433173649601, ; 199: vi\Microsoft.Maui.Controls.resources => 0xbbe82f6eede718c1 => 30
	i64 13545416393490209236, ; 200: id/Microsoft.Maui.Controls.resources.dll => 0xbbfafc7174bc99d4 => 13
	i64 13572454107664307259, ; 201: Xamarin.AndroidX.RecyclerView.dll => 0xbc5b0b19d99f543b => 74
	i64 13578472628727169633, ; 202: System.Xml.XPath => 0xbc706ce9fba5c261 => 134
	i64 13717397318615465333, ; 203: System.ComponentModel.Primitives.dll => 0xbe5dfc2ef2f87d75 => 89
	i64 13755568601956062840, ; 204: fr/Microsoft.Maui.Controls.resources.dll => 0xbee598c36b1b9678 => 8
	i64 13814445057219246765, ; 205: hr/Microsoft.Maui.Controls.resources.dll => 0xbfb6c49664b43aad => 11
	i64 13881769479078963060, ; 206: System.Console.dll => 0xc0a5f3cade5c6774 => 92
	i64 13959074834287824816, ; 207: Xamarin.AndroidX.Fragment => 0xc1b8989a7ad20fb0 => 64
	i64 14100563506285742564, ; 208: da/Microsoft.Maui.Controls.resources.dll => 0xc3af43cd0cff89e4 => 3
	i64 14124974489674258913, ; 209: Xamarin.AndroidX.CardView => 0xc405fd76067d19e1 => 57
	i64 14125464355221830302, ; 210: System.Threading.dll => 0xc407bafdbc707a9e => 131
	i64 14461014870687870182, ; 211: System.Net.Requests.dll => 0xc8afd8683afdece6 => 108
	i64 14464374589798375073, ; 212: ru\Microsoft.Maui.Controls.resources => 0xc8bbc80dcb1e5ea1 => 24
	i64 14522721392235705434, ; 213: el/Microsoft.Maui.Controls.resources.dll => 0xc98b12295c2cf45a => 5
	i64 14551742072151931844, ; 214: System.Text.Encodings.Web.dll => 0xc9f22c50f1b8fbc4 => 125
	i64 14556034074661724008, ; 215: CommunityToolkit.Maui.Core => 0xca016bdea6b19f68 => 36
	i64 14622043554576106986, ; 216: System.Runtime.Serialization.Formatters => 0xcaebef2458cc85ea => 121
	i64 14669215534098758659, ; 217: Microsoft.Extensions.DependencyInjection.dll => 0xcb9385ceb3993c03 => 41
	i64 14690985099581930927, ; 218: System.Web.HttpUtility => 0xcbe0dd1ca5233daf => 132
	i64 14705122255218365489, ; 219: ko\Microsoft.Maui.Controls.resources => 0xcc1316c7b0fb5431 => 16
	i64 14744092281598614090, ; 220: zh-Hans\Microsoft.Maui.Controls.resources => 0xcc9d89d004439a4a => 32
	i64 14852515768018889994, ; 221: Xamarin.AndroidX.CursorAdapter.dll => 0xce1ebc6625a76d0a => 61
	i64 14892012299694389861, ; 222: zh-Hant/Microsoft.Maui.Controls.resources.dll => 0xceab0e490a083a65 => 33
	i64 14904040806490515477, ; 223: ar\Microsoft.Maui.Controls.resources => 0xced5ca2604cb2815 => 0
	i64 14954917835170835695, ; 224: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 0xcf8a8a895a82ecef => 42
	i64 14984936317414011727, ; 225: System.Net.WebHeaderCollection => 0xcff5302fe54ff34f => 112
	i64 14987728460634540364, ; 226: System.IO.Compression.dll => 0xcfff1ba06622494c => 98
	i64 15015154896917945444, ; 227: System.Net.Security.dll => 0xd0608bd33642dc64 => 109
	i64 15076659072870671916, ; 228: System.ObjectModel.dll => 0xd13b0d8c1620662c => 115
	i64 15111608613780139878, ; 229: ms\Microsoft.Maui.Controls.resources => 0xd1b737f831192f66 => 17
	i64 15115185479366240210, ; 230: System.IO.Compression.Brotli.dll => 0xd1c3ed1c1bc467d2 => 97
	i64 15133485256822086103, ; 231: System.Linq.dll => 0xd204f0a9127dd9d7 => 101
	i64 15227001540531775957, ; 232: Microsoft.Extensions.Configuration.Abstractions.dll => 0xd3512d3999b8e9d5 => 40
	i64 15299439993936780255, ; 233: System.Xml.XPath.dll => 0xd452879d55019bdf => 134
	i64 15370334346939861994, ; 234: Xamarin.AndroidX.Core.dll => 0xd54e65a72c560bea => 60
	i64 15391712275433856905, ; 235: Microsoft.Extensions.DependencyInjection.Abstractions => 0xd59a58c406411f89 => 42
	i64 15527772828719725935, ; 236: System.Console => 0xd77dbb1e38cd3d6f => 92
	i64 15536481058354060254, ; 237: de\Microsoft.Maui.Controls.resources => 0xd79cab34eec75bde => 4
	i64 15557562860424774966, ; 238: System.Net.Sockets => 0xd7e790fe7a6dc536 => 111
	i64 15582737692548360875, ; 239: Xamarin.AndroidX.Lifecycle.ViewModelSavedState => 0xd841015ed86f6aab => 68
	i64 15609085926864131306, ; 240: System.dll => 0xd89e9cf3334914ea => 136
	i64 15661133872274321916, ; 241: System.Xml.ReaderWriter.dll => 0xd9578647d4bfb1fc => 133
	i64 15664356999916475676, ; 242: de/Microsoft.Maui.Controls.resources.dll => 0xd962f9b2b6ecd51c => 4
	i64 15743187114543869802, ; 243: hu/Microsoft.Maui.Controls.resources.dll => 0xda7b09450ae4ef6a => 12
	i64 15783653065526199428, ; 244: el\Microsoft.Maui.Controls.resources => 0xdb0accd674b1c484 => 5
	i64 15847085070278954535, ; 245: System.Threading.Channels.dll => 0xdbec27e8f35f8e27 => 128
	i64 15928521404965645318, ; 246: Microsoft.Maui.Controls.Compatibility => 0xdd0d79d32c2eec06 => 47
	i64 15963349826457351533, ; 247: System.Threading.Tasks.Extensions => 0xdd893616f748b56d => 129
	i64 16018552496348375205, ; 248: System.Net.NetworkInformation.dll => 0xde4d54a020caa8a5 => 106
	i64 16154507427712707110, ; 249: System => 0xe03056ea4e39aa26 => 136
	i64 16219561732052121626, ; 250: System.Net.Security => 0xe1177575db7c781a => 109
	i64 16288847719894691167, ; 251: nb\Microsoft.Maui.Controls.resources => 0xe20d9cb300c12d5f => 18
	i64 16321164108206115771, ; 252: Microsoft.Extensions.Logging.Abstractions.dll => 0xe2806c487e7b0bbb => 44
	i64 16351770331062567687, ; 253: ImageDownloader.dll => 0xe2ed287b0fc18307 => 82
	i64 16454459195343277943, ; 254: System.Net.NetworkInformation => 0xe459fb756d988f77 => 106
	i64 16649148416072044166, ; 255: Microsoft.Maui.Graphics => 0xe70da84600bb4e86 => 52
	i64 16677317093839702854, ; 256: Xamarin.AndroidX.Navigation.UI => 0xe771bb8960dd8b46 => 73
	i64 16819764094599036243, ; 257: ImageDownloader => 0xe96bce544071fd53 => 82
	i64 16890310621557459193, ; 258: System.Text.RegularExpressions.dll => 0xea66700587f088f9 => 127
	i64 16933958494752847024, ; 259: System.Net.WebProxy.dll => 0xeb018187f0f3b4b0 => 113
	i64 16942731696432749159, ; 260: sk\Microsoft.Maui.Controls.resources => 0xeb20acb622a01a67 => 25
	i64 16998075588627545693, ; 261: Xamarin.AndroidX.Navigation.Fragment => 0xebe54bb02d623e5d => 71
	i64 17008137082415910100, ; 262: System.Collections.NonGeneric => 0xec090a90408c8cd4 => 85
	i64 17031351772568316411, ; 263: Xamarin.AndroidX.Navigation.Common.dll => 0xec5b843380a769fb => 70
	i64 17062143951396181894, ; 264: System.ComponentModel.Primitives => 0xecc8e986518c9786 => 89
	i64 17089008752050867324, ; 265: zh-Hans/Microsoft.Maui.Controls.resources.dll => 0xed285aeb25888c7c => 32
	i64 17118171214553292978, ; 266: System.Threading.Channels => 0xed8ff6060fc420b2 => 128
	i64 17187273293601214786, ; 267: System.ComponentModel.Annotations.dll => 0xee8575ff9aa89142 => 88
	i64 17342750010158924305, ; 268: hi\Microsoft.Maui.Controls.resources => 0xf0add33f97ecc211 => 10
	i64 17438153253682247751, ; 269: sk/Microsoft.Maui.Controls.resources.dll => 0xf200c3fe308d7847 => 25
	i64 17514990004910432069, ; 270: fr\Microsoft.Maui.Controls.resources => 0xf311be9c6f341f45 => 8
	i64 17623389608345532001, ; 271: pl\Microsoft.Maui.Controls.resources => 0xf492db79dfbef661 => 20
	i64 17702523067201099846, ; 272: zh-HK/Microsoft.Maui.Controls.resources.dll => 0xf5abfef008ae1846 => 31
	i64 17704177640604968747, ; 273: Xamarin.AndroidX.Loader => 0xf5b1dfc36cac272b => 69
	i64 17710060891934109755, ; 274: Xamarin.AndroidX.Lifecycle.ViewModel => 0xf5c6c68c9e45303b => 67
	i64 17712670374920797664, ; 275: System.Runtime.InteropServices.dll => 0xf5d00bdc38bd3de0 => 118
	i64 17777860260071588075, ; 276: System.Runtime.Numerics.dll => 0xf6b7a5b72419c0eb => 120
	i64 18025913125965088385, ; 277: System.Threading => 0xfa28e87b91334681 => 131
	i64 18099568558057551825, ; 278: nl/Microsoft.Maui.Controls.resources.dll => 0xfb2e95b53ad977d1 => 19
	i64 18121036031235206392, ; 279: Xamarin.AndroidX.Navigation.Common => 0xfb7ada42d3d42cf8 => 70
	i64 18146411883821974900, ; 280: System.Formats.Asn1.dll => 0xfbd50176eb22c574 => 96
	i64 18245806341561545090, ; 281: System.Collections.Concurrent.dll => 0xfd3620327d587182 => 83
	i64 18305135509493619199, ; 282: Xamarin.AndroidX.Navigation.Runtime.dll => 0xfe08e7c2d8c199ff => 72
	i64 18324163916253801303 ; 283: it\Microsoft.Maui.Controls.resources => 0xfe4c81ff0a56ab57 => 14
], align 8

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [284 x i32] [
	i32 46, ; 0
	i32 141, ; 1
	i32 51, ; 2
	i32 100, ; 3
	i32 58, ; 4
	i32 75, ; 5
	i32 7, ; 6
	i32 130, ; 7
	i32 91, ; 8
	i32 10, ; 9
	i32 63, ; 10
	i32 37, ; 11
	i32 79, ; 12
	i32 18, ; 13
	i32 71, ; 14
	i32 107, ; 15
	i32 48, ; 16
	i32 140, ; 17
	i32 130, ; 18
	i32 16, ; 19
	i32 56, ; 20
	i32 68, ; 21
	i32 104, ; 22
	i32 102, ; 23
	i32 116, ; 24
	i32 55, ; 25
	i32 6, ; 26
	i32 75, ; 27
	i32 38, ; 28
	i32 28, ; 29
	i32 49, ; 30
	i32 28, ; 31
	i32 67, ; 32
	i32 2, ; 33
	i32 20, ; 34
	i32 129, ; 35
	i32 63, ; 36
	i32 83, ; 37
	i32 24, ; 38
	i32 66, ; 39
	i32 125, ; 40
	i32 59, ; 41
	i32 123, ; 42
	i32 54, ; 43
	i32 27, ; 44
	i32 105, ; 45
	i32 41, ; 46
	i32 2, ; 47
	i32 7, ; 48
	i32 113, ; 49
	i32 79, ; 50
	i32 65, ; 51
	i32 114, ; 52
	i32 120, ; 53
	i32 111, ; 54
	i32 81, ; 55
	i32 37, ; 56
	i32 51, ; 57
	i32 39, ; 58
	i32 76, ; 59
	i32 138, ; 60
	i32 22, ; 61
	i32 123, ; 62
	i32 40, ; 63
	i32 133, ; 64
	i32 39, ; 65
	i32 137, ; 66
	i32 74, ; 67
	i32 43, ; 68
	i32 49, ; 69
	i32 108, ; 70
	i32 102, ; 71
	i32 122, ; 72
	i32 53, ; 73
	i32 117, ; 74
	i32 47, ; 75
	i32 33, ; 76
	i32 91, ; 77
	i32 100, ; 78
	i32 90, ; 79
	i32 30, ; 80
	i32 99, ; 81
	i32 132, ; 82
	i32 0, ; 83
	i32 135, ; 84
	i32 88, ; 85
	i32 54, ; 86
	i32 76, ; 87
	i32 105, ; 88
	i32 119, ; 89
	i32 86, ; 90
	i32 86, ; 91
	i32 119, ; 92
	i32 26, ; 93
	i32 29, ; 94
	i32 97, ; 95
	i32 124, ; 96
	i32 78, ; 97
	i32 96, ; 98
	i32 23, ; 99
	i32 23, ; 100
	i32 126, ; 101
	i32 34, ; 102
	i32 66, ; 103
	i32 11, ; 104
	i32 62, ; 105
	i32 45, ; 106
	i32 19, ; 107
	i32 22, ; 108
	i32 95, ; 109
	i32 114, ; 110
	i32 26, ; 111
	i32 101, ; 112
	i32 90, ; 113
	i32 115, ; 114
	i32 94, ; 115
	i32 103, ; 116
	i32 104, ; 117
	i32 17, ; 118
	i32 138, ; 119
	i32 80, ; 120
	i32 56, ; 121
	i32 87, ; 122
	i32 65, ; 123
	i32 93, ; 124
	i32 139, ; 125
	i32 87, ; 126
	i32 52, ; 127
	i32 94, ; 128
	i32 124, ; 129
	i32 73, ; 130
	i32 84, ; 131
	i32 116, ; 132
	i32 35, ; 133
	i32 21, ; 134
	i32 139, ; 135
	i32 72, ; 136
	i32 21, ; 137
	i32 93, ; 138
	i32 31, ; 139
	i32 78, ; 140
	i32 55, ; 141
	i32 127, ; 142
	i32 59, ; 143
	i32 85, ; 144
	i32 141, ; 145
	i32 50, ; 146
	i32 6, ; 147
	i32 103, ; 148
	i32 117, ; 149
	i32 48, ; 150
	i32 3, ; 151
	i32 62, ; 152
	i32 110, ; 153
	i32 81, ; 154
	i32 60, ; 155
	i32 38, ; 156
	i32 1, ; 157
	i32 107, ; 158
	i32 35, ; 159
	i32 44, ; 160
	i32 50, ; 161
	i32 12, ; 162
	i32 77, ; 163
	i32 15, ; 164
	i32 45, ; 165
	i32 61, ; 166
	i32 135, ; 167
	i32 118, ; 168
	i32 13, ; 169
	i32 77, ; 170
	i32 43, ; 171
	i32 137, ; 172
	i32 9, ; 173
	i32 110, ; 174
	i32 126, ; 175
	i32 122, ; 176
	i32 84, ; 177
	i32 36, ; 178
	i32 64, ; 179
	i32 69, ; 180
	i32 34, ; 181
	i32 95, ; 182
	i32 57, ; 183
	i32 98, ; 184
	i32 14, ; 185
	i32 53, ; 186
	i32 58, ; 187
	i32 27, ; 188
	i32 99, ; 189
	i32 46, ; 190
	i32 112, ; 191
	i32 121, ; 192
	i32 1, ; 193
	i32 15, ; 194
	i32 140, ; 195
	i32 9, ; 196
	i32 80, ; 197
	i32 29, ; 198
	i32 30, ; 199
	i32 13, ; 200
	i32 74, ; 201
	i32 134, ; 202
	i32 89, ; 203
	i32 8, ; 204
	i32 11, ; 205
	i32 92, ; 206
	i32 64, ; 207
	i32 3, ; 208
	i32 57, ; 209
	i32 131, ; 210
	i32 108, ; 211
	i32 24, ; 212
	i32 5, ; 213
	i32 125, ; 214
	i32 36, ; 215
	i32 121, ; 216
	i32 41, ; 217
	i32 132, ; 218
	i32 16, ; 219
	i32 32, ; 220
	i32 61, ; 221
	i32 33, ; 222
	i32 0, ; 223
	i32 42, ; 224
	i32 112, ; 225
	i32 98, ; 226
	i32 109, ; 227
	i32 115, ; 228
	i32 17, ; 229
	i32 97, ; 230
	i32 101, ; 231
	i32 40, ; 232
	i32 134, ; 233
	i32 60, ; 234
	i32 42, ; 235
	i32 92, ; 236
	i32 4, ; 237
	i32 111, ; 238
	i32 68, ; 239
	i32 136, ; 240
	i32 133, ; 241
	i32 4, ; 242
	i32 12, ; 243
	i32 5, ; 244
	i32 128, ; 245
	i32 47, ; 246
	i32 129, ; 247
	i32 106, ; 248
	i32 136, ; 249
	i32 109, ; 250
	i32 18, ; 251
	i32 44, ; 252
	i32 82, ; 253
	i32 106, ; 254
	i32 52, ; 255
	i32 73, ; 256
	i32 82, ; 257
	i32 127, ; 258
	i32 113, ; 259
	i32 25, ; 260
	i32 71, ; 261
	i32 85, ; 262
	i32 70, ; 263
	i32 89, ; 264
	i32 32, ; 265
	i32 128, ; 266
	i32 88, ; 267
	i32 10, ; 268
	i32 25, ; 269
	i32 8, ; 270
	i32 20, ; 271
	i32 31, ; 272
	i32 69, ; 273
	i32 67, ; 274
	i32 118, ; 275
	i32 120, ; 276
	i32 131, ; 277
	i32 19, ; 278
	i32 70, ; 279
	i32 96, ; 280
	i32 83, ; 281
	i32 72, ; 282
	i32 14 ; 283
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 0, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [0 x %struct.MarshalMethodsManagedClass] zeroinitializer, align 8

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [0 x ptr] zeroinitializer, align 8

@mm_method_names = dso_local local_unnamed_addr constant [1 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 0, ; id 0x0; name: 
		ptr @.MarshalMethodName.0_name; char* name
	} ; 0
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 8

; Functions

; Function attributes: "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" uwtable willreturn
define void @xamarin_app_init(ptr nocapture noundef readnone %env, ptr noundef %fn) local_unnamed_addr #0
{
	%fnIsNull = icmp eq ptr %fn, null
	br i1 %fnIsNull, label %1, label %2

1: ; preds = %0
	%putsResult = call noundef i32 @puts(ptr @.str.0)
	call void @abort()
	unreachable 

2: ; preds = %1, %0
	store ptr %fn, ptr @get_function_pointer, align 8, !tbaa !3
	ret void
}

; Strings
@.str.0 = private unnamed_addr constant [40 x i8] c"get_function_pointer MUST be specified\0A\00", align 1

;MarshalMethodName
@.MarshalMethodName.0_name = private unnamed_addr constant [1 x i8] c"\00", align 1

; External functions

; Function attributes: noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8"
declare void @abort() local_unnamed_addr #2

; Function attributes: nofree nounwind
declare noundef i32 @puts(ptr noundef) local_unnamed_addr #1
attributes #0 = { "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" }

; Metadata
!llvm.module.flags = !{!0, !1, !7, !8, !9, !10}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!"Xamarin.Android remotes/origin/release/8.0.4xx @ 82d8938cf80f6d5fa6c28529ddfbdb753d805ab4"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"branch-target-enforcement", i32 0}
!8 = !{i32 1, !"sign-return-address", i32 0}
!9 = !{i32 1, !"sign-return-address-all", i32 0}
!10 = !{i32 1, !"sign-return-address-with-bkey", i32 0}
