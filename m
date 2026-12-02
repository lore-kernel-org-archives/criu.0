Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235185;
	b=JUOA+Cd/sOrmUaNoQNIU17dLFhswUu+SG7wB5OcdBAH8tTOVB3q3jFL6ahO60mISZHX0
	 JEQoeQ/vmzdyg8UhIr8rr1z0bJc0csenAzeyo0hk37d5ypPpHlP8VnLfacmq2ElxCIrCr
	 sMpcqzv0nHSZv8bHDZ1mXbrkCCsEoCvwEfursqEduKhBcTXYpQ/6dHLA807n+iZVdKgqN
	 0trLyTAPTECGo2VKpDYe78tI4FNIXUf5goWj6WKQuQcgbTGn7/L6CT0mj32ASyk9waZob
	 Ot0GSwO9ES/NG7zp8ZeKsw5gyLV8smKZR1WPsR6FlHuPuR9/mCWEfAYO4BRd9jsxpkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235185;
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
	bh=jaf1l3lR7aXBkRsvmH/IbBUxhj0W/raQ/UPJFNQiDs8=;
	b=l9jlJ6S5yPOncHVchXTaU7p2o7S2aaC9y8KgXNxXEjH4L5Tm51L35qWIlCsN0VhEmcVv
	 pBkj7cEHMG0aAqzVvWVt4CvLZvvvQ+O+Oz8COEDnFpVnX3JJveFT4gsNGi/PsRIjA6X2v
	 DhzNF2B/TV57G4edJZ3ha8EzxdGGMU8bHZ8OMqEr4TwJP8ShJit/eNX2k/qi0MnR7Mfh+
	 Cn7PsBpHed2MekWWGIdWqnNi5HO/9oIsFuWOYw68FaC/8f7cyrzztlhYYVgcSGhSJGhxL
	 3GDcKUYlgrlfkp9zyi36CG6u3mJgnDc+cNF1KHnvCzPoLnxeGjRjWmJmlqrBQhZjLog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JlYZXrHB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8023606A33C
	for <criu@lists.linux.dev>; Wed,  2 Dec 2026 18:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8023606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JlYZXrHB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796235184; x=1827771184;
  h=message-id:date:from:subject:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=jaf1l3lR7aXBkRsvmH/IbBUxhj0W/raQ/UPJFNQiDs8=;
  b=JlYZXrHBjzea2JhzhDndOIUHK1xC4DRsslBZlHrP8ddXH/O/zBjGJ3WF
   gRObc3HPr8ID7VN8+ehhypZkiX5Q7CCHHpqFQjrEiEXsTIE9ykNqjDfvP
   K0K5asML/15nnTH5oQME64z+WXI5K9QFgJNPmao0UerXzx3LIDT8Cd2+P
   L7Bo6nvdFeNyQp3BlTR88jc9oc3l5O3nGRBEL6uA5mNEz6WQqaVotJS5u
   aVvfr8GpcYTylvOXxj0Ka7CikxCwkE/DrYzCdEkE/ieNC3Uh7FUzA1tJz
   +K53Xdveqvs09coFujdA2/ZM3lBKuZQoEYntGQFBMzCLrqFCUesw1emY9
   A==;
X-CSE-ConnectionGUID: o02b2YeHS4yWlHXtmLydEQ==
X-CSE-MsgGUID: g15MzyEcQd6ckxLWpx9LkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5079673"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5079673"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:13:04 -0800
X-CSE-ConnectionGUID: lR70b8yRQzCte48snfpc/A==
X-CSE-MsgGUID: JlKOviuWQnWper9eZOYUJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5066987"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:13:04 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:13:03 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 10:13:03 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.40) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:13:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t7NTnznMG5sqa29JMdktIK3SBeH0y8XKL79d+s8/YVY1ApZnsBlpSq5BJQvEY7HrmVUxw1M1hWvV9by26eSUd7N7O+e9i/gm9TAuXm5tBQQNHlDtSkpVJngzoJwU3kdyyYyluC4wCJpNYGTtqEbIykFL6PHYxqPW8t8fOfepZ2ltLMS1MAAFIWwY2cOkBGYng8zoUk3gYldogfnNFETgOt88uaSLIY7HE4J7M0DPlKuH4MwcSL26ekScGchLSEy+UYag9UfXZR/yTloBK1q5vC1vLydcT7a8B3ZGjMQqRCjQsW8E/x5i1pdGcmMLAEhx9+EoA3w8cg4mjNI+0WKi4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jaf1l3lR7aXBkRsvmH/IbBUxhj0W/raQ/UPJFNQiDs8=;
 b=gOagFAokMQDdPEhx/e3y1kcG77gcAEMF6xYWVKu7hIn4l8+Yyjcsk+HPZp6yfnKMmCDsJAAtgK96P9j+DUM0JmV173U9NeqDhQw3nwgQXcB/FBp3ZUzLRksGKWaFxiv2RgB/wwfY9Gew/UWxRce9BIGkOEZcfst/nUviOY5c5LVHtifu5W/nljYleAGlTNwd79rVtnBkHVFldU9oSiOqglxkaGQFqtuNB8GuiD52MozMGeX3oFcB0hiKNO+kegJj/aYSVq8MUvQvsMuEn8iwpKNEwCyzxiPK4IUrv/xy02C+aeGxvr2G8C+YiR0v0IE1kidXBIGJm7SrnJMnZKmr+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11) by SJ0PR11MB4894.namprd11.prod.outlook.com
 (2603:10b6:a03:2d4::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 18:12:55 +0000
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2]) by SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 18:12:55 +0000
Message-ID: <b51b5e47-830a-4b08-950a-fb164f5c84dc@intel.com>
Date: Wed, 2 Dec 2026 10:12:53 -0800
User-Agent: Mozilla Thunderbird
From: "Chang S. Bae" <chang.seok.bae@intel.com>
Subject: Re: [PATCH 2/2] selftests/x86: Check restoring FPU state with larger
 xstate_size
To: Andrei Vagin <avagin@google.com>, Borislav Petkov <bp@alien8.de>
CC: <linux-kernel@vger.kernel.org>, <criu@lists.linux.dev>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, Alexander Mikhalitsyn
	<alexander@mihalicyn.com>, "H. Peter Anvin" <hpa@zytor.com>
References: <20260929232621.3745312-1-avagin@google.com>
 <20260929232621.3745312-3-avagin@google.com>
Content-Language: en-US
In-Reply-To: <20260929232621.3745312-3-avagin@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PH5P220CA0008.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:34a::6) To SA3PR11MB819107.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 0c0e634f-91d6-46ca-dc88-08df509fe31f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261022105027099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: CcrJ6XpCqj9Ym5+Yg1+W3bDTqmm+byLK49kHZ6AklBSBht9kGa12gGkXE6eT77gMuRtOTEBc/GUiC50ms3//dnd9sQC1oMSXj56/lGOKMd/TfWAE+hNUrrM+QtR8y6ttjvU8tTvkhVz9uwKZE0BkTCXsiZwC5COPj70ifWTU7xhxgxKByRsYNsErd3V0hYWAlwKAYPjP4h5cP0piCc7mB8dnmsdmLsBGj7l6jCLriQh5ieq0Sb5WH1t2AGMP4rRWoNrWxLPxK8GbClnGo1slUq3tDm4pkjFhqsxxFIm06WFVOTLvS7pUVBWmAmNVBeQPT1sz6UATuBDXVVHA/S2tzYGM+IwGIEuAnS1mskpuPDzyGQ8bKpIGFlJH3qX48PQz+s+Hgil1yKKe8nL3NPldN6TJvbDEyItL10TNeVwJ3962S0ayOwI+7Auapil6Clg8/rTRU9QV4LMupnugVg+3Wkb/ItoLmt1AaR4LwvHQI/k0siVii5/q1gKq39icSuhxNCASK0qnKB8aJW7aEnf7+djcfF4g/RYgMb79s57FXzPI0mcuRl46eMpZgg5GW/QSGIXXEa+L3EClNEM3oHVN+7CsXJ7g39O7QG0BuTBSFmmHOrzRub7rWOFhHiDjH1tWgyju6ZkS63rzS9zsgePKOvqkFMhRwPijfBxMOHhwkiI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB819107.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bHY5UHdtMHNwNHFWUVVVL1kwK0k3T1ZZOWduSFhwNThqSkFkTnpxVEMvZFh3?=
 =?utf-8?B?MDczeUdZaW55ZGlrU1M0YkhYcitLUkRhSjBzTGdtMnFoNkpiV3pJZm80QWgx?=
 =?utf-8?B?UXFzV1lZcWVqcUp3VG4vbW96UTVqUW4rbXlVb3lWM05SL3ZsY1IzYWFBYTR0?=
 =?utf-8?B?eFpwTlVlclZPM3lYdk01cmFaM0xTNGZqT1FLTlF6d1pkNjhWRjhTZ0x3MWY4?=
 =?utf-8?B?M3RYMTBEMDZFS21CdWlFMGZvTHcvME5TMlV5bjRkdThvaHhLVlNqdkVHOVVi?=
 =?utf-8?B?SkhWL25QN3UrWlVsWW5EdXAxRzl3M1lOVVIxV2VNQ1I0T1ZsT1FBaGNNaWND?=
 =?utf-8?B?NUhIeS9PRk5tbmpXY0VsYlRhL3NsQktnbXptOXJxK2s3TVVEY05KRFAvQXQ3?=
 =?utf-8?B?T0VINzVySTh3MXUxc203a3g3VFBVUWgrNDVzcGVYWi85S25wNytRVTYyQ1JO?=
 =?utf-8?B?bHIvWE04aWVONzZiU2VrT1B5eExkYlFOK0ZqOGRwTE8zRklJalora28zTFRu?=
 =?utf-8?B?V0diR0Q3S2ljRzdLdnRZd2pMVEgzQlp0ZmdwWklzN3Z2bkh6VjFERzFaZC9y?=
 =?utf-8?B?ODlGbGlpWEFBOFFXNlh0Y0JpengvS0dJSE9oUlJSNE5mVVJYb0JCTDQ0VmEz?=
 =?utf-8?B?cFpabVpQTXh5ay84c00xNk9wRVBDYVhVZ1crYzZhallpa3VxRVAyUHlkVGFY?=
 =?utf-8?B?eEwreVNQVktuTWQzdFpLeW85V0V5N1hoZFpxZUFhTEhLWFp5QVB3U2trdHps?=
 =?utf-8?B?NlI0RnRMSWxRNHI3dlRZcDk5NDhZVmlxaFZKZ0lwQWloVGdlS211WDZYZ01R?=
 =?utf-8?B?eTQ1K0dIdi9XMHJtekh4RjIxajNRRkJmZ003b0NUQkxxd2x2Mng2L3JJU0dh?=
 =?utf-8?B?WkFUQmEvN3VPdWVheGJwRUlsbzY4eXM5SFY4R0ZFNHZGeWFpNzBOS3oxbGlM?=
 =?utf-8?B?dmhNUUNhZ3BNNlh3cHRMWDZ6UVNWUVFEcTdWYmlMSnIyVzJTd0tmV0JPRlNm?=
 =?utf-8?B?dS9MMk5ncnRJWHdlR1FJTmVrRGwvTzI1SlhBeDNnZWlVZmRrT21IbGxQd2Mr?=
 =?utf-8?B?UFgvTEJsQkUwWHpEdHYzd2didm14RDdPZXRacHQxZ2cwaElEc1RmbXB5S2pj?=
 =?utf-8?B?YzhGM3ByZC9aVkw2SmRhNDlMOUQ4bVJyaU9WYjdINk1ueVhhY0JmNHVXUE8y?=
 =?utf-8?B?RUxTNzdkVFhpa051dzRwV2VjbDE1REEzSEh6TStsRkR2eTdOS0ZmR04xN2ph?=
 =?utf-8?B?UVczNVdCZWVZeG5mWHlweE1xT2Foc0tEcGozQVJ2M3k3a2c1b1BBS1haRHU3?=
 =?utf-8?B?VStNU0VCaG9PS2FVQkVTUVZlSXRtemtNaEk2T29PTE5DTFY4TFZiMzI5UzFy?=
 =?utf-8?B?YTFUdFJiaHYzMERkUTF6RkRUUnFxQ0V3OGxtWTN6SlFtWFhlRmF4RGk4K1ht?=
 =?utf-8?B?RkVjZGFFaFgxa0RSOWdNN2ZMamdtbXFYNlZrSWV3WWFXc3RTbkhrY1F5YkNB?=
 =?utf-8?B?MUxIbGNuMllSeS9yRUtJZEFyaHAxZHRQUXJiWGNLUkRUWW5RNlpmTjV1VWNO?=
 =?utf-8?B?YW54eURvcU16T2VSc1JUeFRGRXRkNEdwcGQxMysxL0JwT3ZTemo4T1l5VGts?=
 =?utf-8?B?aG8veUhidWNSbTFUK2NuNHN6bmVPWFF6d0M3U0JJbHdJdW1CL2orNzl4ZnQ5?=
 =?utf-8?B?djUrT1lKM1QzNENySlpuSlJoMkhPTCs2SWRNRzZ4ZmhVSW1mZmtNNmJ2KzJ5?=
 =?utf-8?B?dXNFdUU3U3pJVW0yT29EREcxVlBBaFA0eS9WSFBLNStrdzFBbGhpQ0pVN0F1?=
 =?utf-8?B?ai8wdVBaQjZwek9hZis2aFB4Vld2RXRCT0NlQjdzb3F5c3A0YVpKeko5MnRo?=
 =?utf-8?B?YzlkaXI5ckJLWTlsRDk0Z2lvbE5DS1hxQ1k3N1FkcXlTNDF5ZzVFZTFreGFj?=
 =?utf-8?B?YU5LTEh6cDZiYUZkVHRQTFpabG9pVDljcEhlS252VlMvMnZVZnNiK0NFMU1k?=
 =?utf-8?B?NzZYNm5HOFRIYWlnK2Q4ZXQzdy9Pc1I0SHRVY2V3RXM1aDJaeHUzMHdYb2R3?=
 =?utf-8?B?dWk1Vzc5dEtWNFF6eEd3aThuMVFacFFJU3p1R0xHYmI1N3AzVVpYcFZwSDZ5?=
 =?utf-8?B?eEl4cERCSy9mdlhxME03Q21QY0o3ZzBuRUROOTZKUHZZQ1k4ZEwzN1NaaWVr?=
 =?utf-8?B?aHFzTkY3T1Iya0RjcVJJMTF4OXJVR1lldTU2YVBzajBTVGQva3BqQlJUdGxD?=
 =?utf-8?B?NFJ6MlJiclJWQ2pjL1VDdS9qR2JhZFA3SW5tWmVMdjlJd3ZMQU00L0NCQ2NV?=
 =?utf-8?B?UXkycUZUU1VHR1F0R2cxbjVVVGUyc1p6L2hZZ1NSTkN1N2hNMVRwdz09?=
X-Exchange-RoutingPolicyChecked: RBMi107JQSjy5lzaD0EdREbnidbtUznWuD5bOGbZ2noqIhAuEDyqq3KWJ/qvRngI4+QYg53yWyYZ1cynesaQq/sXWFhHKf8DOZVvlNs5awabykLcrf92rwGzAXn3q7IrqnUnE2Z9S8+qcNJ0nErryQL3B0DwlFJLAETXpz/f22Eiwi6L+NTD9YCf4KeltcuFLfbgCuRBBafcPVf4874WgRsmtp2ujrdum6dj/AWrG1OHXkPNvCUfR/L+sApMx4vypa+RIDIkuIPxhzxkRQ+eoQ529BCluX2nC9z8hQYhi7im0ZzdiHvPm3LlAPLPIX4jT2iA1SIoH+jLSSURT1Ts1Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c0e634f-91d6-46ca-dc88-08df509fe31f
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB819107.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:12:55.1110
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iKtDCgkOS3ieaEscPSUJJ97ht8uTt4KEkmidA23FHHi/0kMnH9PNpTZmTYzs8lbbYjt7ahc7SsTyxzEw8+v8q85jNIsJ1h/d7Egul90uIkE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4894
X-OriginatorOrg: intel.com

On 9/29/2026 4:26 PM, Andrei Vagin wrote:
> Extend sigframe_fpu_portability.c with two test cases for signal frames
> whose xstate_size exceeds the current task's fpstate->user_size:

The invalid case appears to result in a #GP. Overall, the change looks
good to me.

I'm curious, though, how complicated it would be to test the other
failure path involving dynamic states, where silent resetting instead.

But I think this case will eventually matter since userspace needs to 
detect this type of migration failure.

Thanks,
Chang
