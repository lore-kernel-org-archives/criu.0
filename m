Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235173;
	b=DEWPBw2jodUVpM0s/ElCoQS5KFPBqgFiIWJXUeD2dZJZ4gJj351M2qTNumn/kWqerbRf
	 5ELYC3B5y9evNJ4GREueBR/aD4suyxp82wxj6EZ0B2c4/FjKtqtIaZXBzb70Gg+oeBgqh
	 IRqeFgig7lksrNYwjI3uwI5EAX5ZZ7fBjCPQCkl3Wt2oy2T+LvVNQRnhHqrJTcMKQQ04A
	 JWc6GH7Q+B0vCmczsd1kDCkxA8A2guNfGun4LYBoHeSPKHTfoIc8wEq72Ulx2qGZF2MJd
	 MdJK2efY02X3R7J/vFcw21OFIsEhKOeb/FUEX2Ik4Hk65Lag2trLa6/mu9mC2mkaWvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235173;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:From:Subject:To:
	 CC:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=kmJ1pwqCwvpggSHm8eKdWa8LAwM/XIrovpDemVHGt5g=;
	b=SIDs0Nh0gmtiEShJBXyvG/7IhgVsVUiuvpCy0mLGMmUKzT+hUSZOsVs+PSr3djFtlqWs
	 1XLQnpcnAF5zqCYDDtuFBhx+Nr8HUmyoFx9LYiGtF1DpCl9Hd38odlJK32jd8OIgB2591
	 Rb1/rfsygcIuRZ8BrU2uXy0b7Rh4LryGtxUMV+jE/z2RoFmeFM36at8jgvsODCbi2+Vqk
	 /HJhlKK5cLsOKGzvRNHF7oSDMZaNZGSqA/orKWw9FYz+Av5MUPt2Zd9BWgwx4A/a+OKcB
	 wJ8GAcSWIbvGgfK1OHFYuT0UYKvmEIeDc2Dlod942nu5ujjEUp4o7XSpcmAoDsnk00w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SuqtLhwi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F55606A6AD
	for <criu@lists.linux.dev>; Wed,  2 Dec 2026 18:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F55606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SuqtLhwi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796235173; x=1827771173;
  h=message-id:date:from:subject:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kmJ1pwqCwvpggSHm8eKdWa8LAwM/XIrovpDemVHGt5g=;
  b=SuqtLhwi2FwmTa3tdXchZ0WuAB7asejLAhToMazUFiJZ49mSsMC570C/
   xy8aQq+r+kDLyJonmAwbv4RmMAg+Wr9H9vxnvTdvpOTV6VDhTEHf5xo3T
   C0oMMLiTIz3qfnoW1A68HZXsZUOL3ECUUV2cFDcDKLoGrrdrmti1ecti3
   xvYqIOFUzho7rC4lrynyJs/1vW9qcCv/QfOntmF2QEH3Wk9mllurP959/
   JuSSJqARdCAaC1fcAplAz+J0im1zihd63OplPGjL0o97kaPUksVreezvt
   MTSMkjPgS9Q+C5sr8IXuLHwR1T+w5cB7e2wJYGN96PCHsyfq+z3nGggv5
   w==;
X-CSE-ConnectionGUID: lREF8zSfTZGYN2MmakQB8Q==
X-CSE-MsgGUID: O+CgavWWTu2C9QSfh1WNFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5172326"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5172326"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:12:53 -0800
X-CSE-ConnectionGUID: cnwXZx2DTXi2QrP+DVwsvw==
X-CSE-MsgGUID: 2JGo1ozTR5qizwRFHpRqog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13523596"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:12:52 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:12:52 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 10:12:52 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.40) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:12:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F4yVKSj2OrDSbCciXV7GuZZxf8/+Gu2DkKaBVvzylSSoJteHX0qxeeCBcChyrL+OxO5+IVsxwaHb4ZoKS4Hmvg4LYMdZRcmHuiFsLktID3muWFWVwU1+IqH1x/3A35bqe7dHLGWdOSVmHdrYswaQdTn4hijf+LJHOQQwhzFYvHwvuK3ynB9HKfW4wxayY20kjsuzGZMI2VhqVdvX2NQrszbm73Q0UmLH/OKkY+4Qdm58qeA2UfIQu7hJ7VTLCSAXDcEOYWqz1e2sv71mjdYcqs1J1cWLQngRdr0V8wi8H39CpkQJ9gabs+fbu6DJ5ginaUfZVD/F6RmvwKsMEWwScg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kmJ1pwqCwvpggSHm8eKdWa8LAwM/XIrovpDemVHGt5g=;
 b=F4DwEwO624uTFkQDK5/qUBjGF0MWl4X8KqyZwAO0EgCWwcbToRa8wAND639pyrOSEIrkK02aWpJiDrXzVJP/2EOH+F7PjFcbcWezSCxtehUK6q7/Uzrq0rcreqsN7gVsQeMMLGnJUdMvfBN6XiuD59rK+FTy53VyiQbXZbgBRhCHd0b6zT/RCsYsfoaLSHk/62q0Cu8MZRE3cFBzspHr+5nl7jzv125JtrVh5Qylll2asHhANyDrA9cdB9bMXvVla2xDTpBKYlDPICQ0X/aEuRMPo+dhMzyVGVyBAp5s7ek1rVvzFrb1P52Nokr7oJTDEPTljRkr3ZmhwqwCgEEslg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11) by SJ0PR11MB4894.namprd11.prod.outlook.com
 (2603:10b6:a03:2d4::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 18:12:47 +0000
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2]) by SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 18:12:47 +0000
Message-ID: <0131d36a-c5f2-4c3e-8559-998ef25f5efd@intel.com>
Date: Wed, 2 Dec 2026 10:12:45 -0800
User-Agent: Mozilla Thunderbird
From: "Chang S. Bae" <chang.seok.bae@intel.com>
Subject: Re: [PATCH 1/2] x86/fpu: Allow restoring signal frames with larger
 xstate_size
To: Andrei Vagin <avagin@google.com>, Borislav Petkov <bp@alien8.de>
CC: <linux-kernel@vger.kernel.org>, <criu@lists.linux.dev>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, Alexander Mikhalitsyn
	<alexander@mihalicyn.com>, "H. Peter Anvin" <hpa@zytor.com>
References: <20260929232621.3745312-1-avagin@google.com>
 <20260929232621.3745312-2-avagin@google.com>
Content-Language: en-US
In-Reply-To: <20260929232621.3745312-2-avagin@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PH1PEPF000132EC.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:518:1::31) To SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11)
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Post: <mailto:criu@lists.linux.dev>
List-Help: <mailto:criu+help@lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:criu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB819107:EE_|SJ0PR11MB4894:EE_
X-MS-Office365-Filtering-Correlation-Id: c1d97693-bee0-40d7-64de-08df509fde8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261022115727099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: VFQaq2utbKSX2OYARvWJc1EOgM4WTMc4zUB+OokfOZr0pi+HH+tN48pJnhsXgSEfqgRdZMA1p//RsmD2XEdXL/wKNEVRg26QX/xSQiOAIKthAyDUEiT/MdOSa+dgvsg7aIh+33c1P5evCGEpdo2VEbgp3P+KenWqmebclXKrByrOBdbZUA00dFl71TZ11B5x8epShICDqSV5FNuzKLctMSRaLGvWbop+bCbMyAh4lJi9wCm8DuVdNwoYNEseiUagQwaDCq98Pj5gRCVUnRHwCUW6yG/0PO0z0b0Y3kehfyKZdhboYERDpSZLmh8SBPGc6+tWFZC5ngG10EvpeMXcZC3L5d88U7pHY3A9a7BcTAL4aJF+2rDNGf0jyT0sPwJR7NFSR2bQSBmKH5zTt8ieaSe0Lc3qejRPLhM37lpTSNLwn+LaQpaf7vIZKQ/+5Ael1KooFZnn/zlgTLt5URtZUwgERlEK77CmTxbebJjfntIJmXro0vIcNuua4CsmbiFHN73qQNKeXRlBUhbMDSxPMSqPmJ6O8SqEKHEX4nB1dEN4zSwnDvScMO/IDVVXO8fM0t13LDk2MpyzY46nvvCrCB5/eQ0KQScwSVs4i5Gp7B28KdbRSHuCCjcwPHb5/+WlYEVygYsR23Ss3IAGdWfiaFn5hntd98tKGCYJjurcGDI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB819107.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022115727099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?THJWOTh1OXAzcHY0VXRIZktUbVYzMTB5OEdVeGNFY29rQXg4blhCUU5qQStO?=
 =?utf-8?B?bDZBazhtRUhjUmI5eUl6aXNxRlE3UEpNV3cvR25LTkdRV1BCNS85UDB5VTkr?=
 =?utf-8?B?bW4yeG5aYW5YSDFCMTBjR3ZCUWRoOVdxRTRlK2RDVDFUQXRzM3k0UlRjVzJq?=
 =?utf-8?B?dUpPdFhuR3JXZ3lLWG02UDRKaGRGckY0OHlEOFlKeW1pNnYzY0krdUF5bGI0?=
 =?utf-8?B?VUNwVVdRZUgrQVZzQmJFMkoySXI1aGFwSFlHSzhkQ2JkeFNDcUFRcTVWYjgv?=
 =?utf-8?B?bklwNndVSG5hS0NRcmlURk5SdytnTHBSalNHeXovOFp3OS9zSzdDTDQ0Mkp1?=
 =?utf-8?B?bzA0d1JraTlUOGtSOWNaVmJQYTJ3VkRmTUhDWmJReEJxVm12RnZTR2JzcVJv?=
 =?utf-8?B?ZWQyYk1xa2hrdm1EaEkvamhnZ1FmUkt1YVhtWUJVQjBGTm5STnJTQy9KTXBR?=
 =?utf-8?B?U1A2K1VuamxBRVYvWjZaQjFvUTgrWGpUczg3dWM5NGQxbHU2cExxRHY4VEJI?=
 =?utf-8?B?VG41L2N5LzBBUWN1SzZCdXZMTDNmVW5pT2dhOWw1NWltcDVYSDBRSjNPK1Yv?=
 =?utf-8?B?SE9hWGVWaVJSQlZYcHhBR1diWEpOYUNnazhBNUdOeldwaXdTUWNpT2NyZE02?=
 =?utf-8?B?TUlWdmxDQVF1bHphcU5GSkhBci9QeXBaY01JYmJKYUJIUVpSSmpkRXMrQlVT?=
 =?utf-8?B?dE55RVBteGtwZDlCZGwzUXA2WFdwbjJlNDdETUJTT2orWURMTktZUHdEMXVL?=
 =?utf-8?B?TzB6eUxDQ2tUZERHbDhUT2oyQ2RSNlpWbHBzaHJKY25rMHVtTDdLSzlSYXdo?=
 =?utf-8?B?bzh1NkFXWHljSHVqOXYxVzhuYWkxUTRzdnNwb21PMXo3cXhCb1EwT1hIemd2?=
 =?utf-8?B?dlRYQ3FNb3pFanR6azdXb2ZwZmJsVjZkVXBpNjJpNTQ5K3F0SUJGcUVENkE2?=
 =?utf-8?B?TldCVUxSazhnR2Mva04yNWN4akhVTlF6WEZvUlVFVURiMi9sRHo1RFZ1eU13?=
 =?utf-8?B?aW5IemdGWCtDS0FndXF4alZXTUZ3NXNxSVoxVnlIODYvdVpuaXRzNVcwREJo?=
 =?utf-8?B?OU9Xa0VtM1BJcW56dUdWc1R0V3lBZ0tWTmtDdFBBY0ZBM3pmY24ySjF5b2lX?=
 =?utf-8?B?S29FYlNvZE1DZXNqbWNnSTMzNkV2emN2TXVpUmNhMnlvbExnZlZHdTY4Mk5m?=
 =?utf-8?B?ZDl3N2Z2dEpkeTliTSszckpNSHdQUS91Y2FHbHFwQ0pqL0gzSEU3RWxpb0lI?=
 =?utf-8?B?NTNDaG5ZNnJ1b0toK0VTNklSVE5LYkZ4OTVGd2RiRE5IM2hCK1lFUzlqSU84?=
 =?utf-8?B?OFdUOWpicHgrWkd4aE1FNmUvV3dvb05oU1JSRmlpVTVTb0huL3FHRGRSd2x3?=
 =?utf-8?B?cE5KOVl0dE1DTkIzRk8wRGtoa3ZIQzkyVHE2TWxFelp4dlJjQVpvRmlqRDBW?=
 =?utf-8?B?YitISFlibTRlS2VScWh5T0xvRXVWcEpuZ2RJdEJZVXRQU3U2RGJVYVQ2SVJL?=
 =?utf-8?B?Zy9qRkZzWXpYTDFXWlpPeDA0VmdydjJaTzRSa2UzY0ZxR1JlcG9Zb3RXZGtZ?=
 =?utf-8?B?OGRUMDVXdU1FaTRsQTJUeXpRZ3dtcEJLejlkUmRHekloWlppVkNXck1KMERa?=
 =?utf-8?B?ZG5hUURKUjZCdS9zUDg2MDZiai9DaWtHREVvTCs2T1lvaXByM3FwYnVhTHNO?=
 =?utf-8?B?Zzd1eFpQRlRZUEFUTEE3VFNiOE95dCtpZktHN3ZIbUZMU2RadHVreHFhOUpD?=
 =?utf-8?B?MG9uY0NqR1lNMXJWd2NMR1E5blZkNy9TdUVRNE5DVGxOTE5EeS9IeHMxcnhO?=
 =?utf-8?B?Y2YrRUtST1FMcXd2MGpSL08wQmpyNlI3STJnMEJzVmdpYytrZE5lTUNlRmN0?=
 =?utf-8?B?cXYrSjNyeTFpU2lvNXFnKzBnMFJxeTc3dzBCRjFPQXh1N1c5c2RCYkkwbmZK?=
 =?utf-8?B?dnNSL0s0NlZ3T3FiQ0JjZjV1dStQaVAzK2h5QWkvR1IrQk1pUTh6Q2gvdWty?=
 =?utf-8?B?S0hPVllac3ZIZVA2WTd1bWhCWkloZ2E1cDYycFNrckNIRjgySEYxbUQ1S21n?=
 =?utf-8?B?SVVPYU5XbWhETGg3aEE4TW5HeUxVTENpUzNBeDBQOHhDeE16dmJZQVRJVWcr?=
 =?utf-8?B?UUJlRzBzWFNoN3lYT3pLbHlYaFZkRXhucUVQK21aT252OS9tT3lEcVZKVGpn?=
 =?utf-8?B?NXhHQWgrSkRVdGYxWE5lTHU2cWMrbVF0b0hTbGxqd2FSRUhsZVREYlB1TUdN?=
 =?utf-8?B?OTZIdFpkU2xXcTlHOEZUMEt6OVh0Yi9uWmxVMWtEU1hZU2Y0aGNKN2tKamlp?=
 =?utf-8?B?cEhKbXJQbCsxbDhQKzJHM2FKU0FoL2tjR0RFNXdKdEw0MHkyMCs4Zz09?=
X-Exchange-RoutingPolicyChecked: faLTyeaRtlZHtXwePo/WGYatKRGD1rzZfgFUmNW8QrWH38pTsNizXmaDjYNB618KNrR2W9vgDgpG3wRX38NfVyIwxvj3R66xxUXCgyzc8nSTrP6th0Dv1qCYu+Pnr5DbJDETNXnHqh3kKn8bQLV72cqxEh5cjOUhvxaoG/i7MT9c0lhlNYpmwwpjHDN8we7vjOGzzXFnwg0AOVKYJcI3G/Z30VU1dgEE81TYGbN7DyBrw7PAbvCdbaH1jP8pbhgQaHMbcFNAexpQCj3Tr2KIFWh3RTu5rxepR6NvgcdCfZhSEz/jrxF1U47ONqoOk6GY9jLPtqK9I7VDaYfTJbjdlA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c1d97693-bee0-40d7-64de-08df509fde8c
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB819107.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:12:47.4350
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0X2AidXNTvRfLU2C+z1LRPZP/nq92OkjGpTs4neqrP/3BESPcmewH8naQtOridrQB/Uzw8jK+xUMMd2w961AyBaPplcoarWt+CQBt9BP7qQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4894
X-OriginatorOrg: intel.com

On 9/29/2026 4:26 PM, Andrei Vagin wrote:
> check_xstate_in_sigframe() currently enforces that fx_sw->xstate_size in
> the signal frame must not exceed the current task's fpstate->user_size.
> This prevents checkpoint/restore tools (such as CRIU) from migrating a
> process that was saved on a CPU with a larger set of enabled xstate
> features to a CPU with fewer features, even if the process did not
> actively use any of the unsupported features.
> 
> Commit fd14edd82077 ("x86/fpu: Pre-fault only required size of xstate
> buffer") introduced validation in check_xstate_in_sigframe() to
> calculate the required buffer size from the intersection of
> fx_sw->xfeatures and fpstate->user_xfeatures, and to shrink
> fx_sw->xstate_size to that required size.
> 
> Remove the fx_sw->xstate_size > fpstate->user_size check so that signal
> frames with a larger xstate_size can be restored when all active
> features are supported. Because fx_sw->xstate_size is no longer bounded
> by fpstate->user_size before reading the trailing FP_XSTATE_MAGIC2
> marker, check for unsigned overflow when comparing fx_sw->xstate_size
> against fx_sw->extended_size and use get_user() instead of __get_user()
> when reading FP_XSTATE_MAGIC2.

I think this patch does three pieces of things:

  1. __get_user() => get_user()
     Looks like 22a78a25438d2 ("Merge __{get,put}_user() removal branch")
     has already made in mainline
  2. Tighten the validation to reject untouched dynamic states as below
  3. Then, relax the checker to allow a larger sigframe as explained
     above

Logically, the stricter validation (2) prepares the ground for the
relaxation in (3). Would it make sense to split these changes?

> When allowing a larger xstate_size, the kernel must still reject the
> signal frame (resulting in SIGSEGV) if the XSAVE header (xstate_bv)
> marks any unsupported feature as active. On the direct restore path,
> XRSTOR raises #GP if any bit in xstate_bv is 1 while the corresponding
> bit in XCR0 is 0, but this does not cover dynamically enabled features
> (such as AMX XFEATURE_XTILE_DATA) that are enabled in XCR0 while
> disabled for the task via MSR_IA32_XFD and fpstate->user_xfeatures.
> Because __restore_fpregs_from_user() masks xrestore_mask (EDX:EAX) with
> fpstate->user_xfeatures before executing XRSTOR (as kernel-mode XRSTOR
> must not trigger an XFD #NM trap), XRSTOR would ignore XFD-disabled
> components and silently drop their active state.
> 
> Therefore, explicitly validate in check_xstate_in_sigframe() that
> xbuf->header.xfeatures (xstate_bv) only contains features present in the
> intersection of fx_sw->xfeatures and fpstate->user_xfeatures. A
> concurrent user-space modification of xbuf->header.xfeatures between
> this check and XRSTOR cannot compromise the kernel: the restore mask
> (EDX:EAX) is derived from the kernel copy of fx_sw and masked with
> fpstate->user_xfeatures, so XRSTOR will either fault with #GP (if a bit
> outside XCR0 is set) or ignore any bit not enabled in the restore mask
> without touching its memory area or raising a kernel-mode #NM.
...
>   
> +		/*
> +		 * Reject XFD-disabled features present in XCR0 that XRSTOR
> +		 * would otherwise ignore when masked out of EDX:EAX, as well
> +		 * as any other active features not in xfeatures. Concurrent
> +		 * user-space changes after this check cannot affect the kernel
> +		 * because XRSTOR is masked with xfeatures.
> +		 */
> +		if (xstate_bv & ~xfeatures)
> +			return false;

I think this makes sense though, let me make sure the implications:

For migration, I remember you mentioned a #GP makes the failure 
explicit. With this change, however, migration could instead fail 
through silent state resetting, without a #GP. Then, this looks like 
effectively establishing silent state loss as the behavior for this type 
of migration failure going forward.

If so, perhaps better to document this limitation when migrating from a 
CPU with more features to one with fewer features, including the 
possibility of state being silently reset instead of #GP.

Another aspect discussed previously was whether userspace could avoid 
this failure. I suppose one option would be to introduce another 
arch_prctl() command to let userspace request fpstate expansion 
explicitly, without #NM from the first touch, which sounds crazy. So you 
dropped this option, correct?

Thanks,
Chang
