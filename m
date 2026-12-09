Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796853530;
	b=zhoOuLPWDIZ0PtcV8svFM9wgINzbUueLKfKVi4VNnZiYv+s/9fMxBSCqdgICh7iKgEvb
	 uqQgBgDmpSqYFQL+/zkoO30BIvEn+NULLHsCf+wBhavk+0qVCrrHsFsoVoWrsY7xT0/2O
	 pRr6TgfoNccGxYUvXq5cHmK4hilbsALHf1YpA64pZxW10xWFRiBy0rWog47Q70tJQnRs1
	 POpnB6EKF4C6KlTGAxQqrhrNg1tUoi0OW2H6+tRazKsoebEyivyf0e0kkH7VKa1xCqmvX
	 pMd++2NF9BGmqcYIvSHq5JE/kUd0hhhOLr4pRwxPW0j3FIJduHRHY06u9C/wKgAV/mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853530;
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
	bh=Mu/WhL1NICQhXCGc0bWW35K/vOx3Jq0zts5wb6i/0uo=;
	b=P0lsH0Db9sj2yqXNv+Jx+DtU7Dm7HpZyB7f5JRRTxUo7vSYHmFv08PZDRLxbllbPiwEp
	 478yUHQ4ou2Asst2sRCYw/pLzvHQ4M/HI6KqCW4E9Bv+Ffhkt8BreF8Pmd1SIewX+klq5
	 Tmy6tz+MSmirWVHtlgB4kI5zP1wvL3zS+aYByD8tiKNdv0KfOXrWMsO1/AXcSJhdbbEKE
	 L/xI1FVDkqpLGtHc258waXKgASXUSEFKpEzljFgRURgRlaYxURcIC4svq8xCDTIg6pct3
	 A5Ea4T4nbb9UfYaZWyEVBv8z+00d1AoJPi7QGo8gAFrYcaZab64OCzUlgh1dXMJZAbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BSH6Hfyq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A54606A31A
	for <criu@lists.linux.dev>; Wed,  9 Dec 2026 21:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BSH6Hfyq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796853530; x=1828389530;
  h=message-id:date:from:subject:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Mu/WhL1NICQhXCGc0bWW35K/vOx3Jq0zts5wb6i/0uo=;
  b=BSH6HfyqralBrLt7JA8NTYvU2V6g1jymSxtpy+K2ESC4KYEV8qKDoXFm
   FVJn2F1FdMwIOO2kmpgnCW3YBzTJ2hFk+fGT83JxhWijLDedaMVeHrqcv
   S185okaM0LM9t7V+FL93fMrjsVKUi0yXgBm0b/WLUb8uA9FweRQ/NVw8W
   46JZWObAienvosVd/T37fGUZZhEFZFzIfFTGrASw6Hnaq+UfAgISPxjR/
   pkdVOg95kfr3g/YrDu8zrjEOMxjai2vK9AYKdwpFsdy7o14BxZTH5Tn8L
   CLhn3hifdjl5QNZsS4/JcuxPLxhjcFuLB9mq371IBx2HWsopJcc1oRq6E
   Q==;
X-CSE-ConnectionGUID: Yib5W0k9QfGiIb1zSMGrZg==
X-CSE-MsgGUID: /UxaYm7JT5yNvMiwp6ockg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5779969"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5779969"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 13:58:46 -0800
X-CSE-ConnectionGUID: RZMUXXTNQpS1fpvTRhnlxA==
X-CSE-MsgGUID: 2PmXF0CLTcSqr8fma5LHtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17356952"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 13:58:44 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:58:43 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 13:58:43 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.35) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:58:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gYtFXpyhvCqwBkrmIutf7orD3ndsCACAkCdw6OsDbipIqqt/pdXXRCZaIxrIX/nlZ6oo3uNmQhLNx2zfFdaVghUaLqaAta1rFv0NTwaXggrx8FrtYReno2aRM+jFzhI0/kHIYbRjJTE9+Pr+cgsdsB9+CbDTksWYTHvUbEM1jQAuUDAC8hiqQ3zC0ftzhh1qRZJEBWaBQcHtowXXUoda5zE/LtpBsUoc5hIdzyUuAZOU81Q/Hybg2kCbtIQteUt645sh739sklDWumZj9mp3Zpp8CAZ5ZX8Xnm46mHoXzcC1mzILMn/7E9EP23Kh/3vm5J8bSdFdkS5RihZZ333GmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mu/WhL1NICQhXCGc0bWW35K/vOx3Jq0zts5wb6i/0uo=;
 b=EIFcWrRzAnNkpNtT52I1VgVQpmzzCrb+LKT7CRBa0GukG8DUThonovXNstpOAW0TpQiVK4cMZv/pBdpUE42NfRmAeKV5k6z9UGNBIsQ4iWn9ixGhTDzDWRw26JzqQ0HdHCuwe8CEPSuzsrqXl2tUavUuigQnmiAhTZ4W3DHyfqJbFGB3Ep/FbRi+Ywu7jKENSeGpbNdj9UAUmzb29URN2J3oD9X1xWxkL35a7xUtBSu/PvMJBjMRdpnrZcVRj2Qkf/9gxi/t1Tb1JOqk8NB9YMs04nrm5Y84U0L0RZVhYid+w/86vjAwFym6eqlQ15SouuRNO2XSEWusy/2S8beqjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11) by IA1PR11MB8174.namprd11.prod.outlook.com
 (2603:10b6:208:450::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:58:33 +0000
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2]) by SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 21:58:33 +0000
Message-ID: <6c6d1497-919e-4c01-bfd3-690a7832c9ad@intel.com>
Date: Wed, 9 Dec 2026 13:58:30 -0800
User-Agent: Mozilla Thunderbird
From: "Chang S. Bae" <chang.seok.bae@intel.com>
Subject: Re: [PATCH 1/2] x86/fpu: Allow restoring signal frames with larger
 xstate_size
To: Andrei Vagin <avagin@google.com>
CC: Borislav Petkov <bp@alien8.de>, <linux-kernel@vger.kernel.org>,
	<criu@lists.linux.dev>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, "H. Peter
 Anvin" <hpa@zytor.com>
References: <20260929232621.3745312-1-avagin@google.com>
 <20260929232621.3745312-2-avagin@google.com>
 <0131d36a-c5f2-4c3e-8559-998ef25f5efd@intel.com>
 <CAEWA0a5fKDaH1KbxrMTo_4ymyg7TuFgtA1UEzCtqCYJ-70yZNQ@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CAEWA0a5fKDaH1KbxrMTo_4ymyg7TuFgtA1UEzCtqCYJ-70yZNQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0187.namprd05.prod.outlook.com
 (2603:10b6:a03:330::12) To SA3PR11MB819107.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR11MB819107:EE_|IA1PR11MB8174:EE_
X-MS-Office365-Filtering-Correlation-Id: db960ea8-1515-4ff9-368c-08df563f9157
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: XyUP8AI7ynkiBgXJYTHvvlFGjrlT/LzAnsnEqc4jnohZw6442lKPfHkJfdEiOfDrTbz8KfSJGmUOpWQkidlNgWLHMuZ5386IoTCBU2JNhl/7QIDcEkiz4WoLcBj8GQ3rRHj07fGEKtioBjRyCvRV2JG2PummewlSjh+PJrqQ7U8nj4DsnG6wV+VP+ZlLkmQiHfg2kIPIHH58uTFf51Mh2eHvQ2NzF//AXwW7y0kDJwyfsR6siuIsA90+0LnIj3GgIJX2LPnTICqbT4P7j7WKteezbSIH2+oZjGuVBcNPgHz6J9Wy/goNjusL8fX/p0v/sVznt8mJf/ftbtXgTENKIiavwg8c9HDCd23XkJykAg9f9OvO0xi3VGb5ftmJwmRS9ACCjd3rBt2ouThxILk5Q2cipbd5lGeGZCYri5GJtk+he0JlXRjYbY65eBH9V2eqFTZHD77ozvl/1j7sqyXlMj90DmwneCfsrzYbOJ3G+N3d2wAQZ5U4q9hPUQ8VhbzLf7VFz7tkvwsQC3su/giGSlMyCCvETTW+YrUJCcyX10eU1eWehePPfI/NdphpIzdYB1jmYDn7TuCTqXB3ItMYM+uSirMTV3pqmU9o2yp9WVoCo44Q9vV5CUsxpd9YOsHLaOkPPmrWwVnNp32Vc7RNuQjcovWyZed1A7P+U3m4WSQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB819107.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QjVaSnQ1Y2FnSlg2LzFQNitLb1hVTkNzWS9UaHh3ZHVWVmw0cmZkOThMOGZR?=
 =?utf-8?B?S0hBM0NWN0lRQ0kwN2lGcmQ2VHIvZ0xjR2FmSEVKdW1TV1Qrb3IxLzZBbndX?=
 =?utf-8?B?M0ducjZPYjJJaVdOQXhLRElnVi9pK1hjeDNtWUdQb2w5Y3QyNnpMVlI2NjJ6?=
 =?utf-8?B?Uk5GQS81cGN4c3k3bS9pcVpFOUNlanhrN3JOeS9McXBxbThKMysyelplUVZ0?=
 =?utf-8?B?a3lwWnZsYjRhN0hwSHduNUNLRGRDRGxGcGZMd2NBTi9DdUhOQ0k5a053ajNn?=
 =?utf-8?B?NkhIblJCV3VxTFg0ZHgzc3Z6RmRVNEdFRjh0cDl0dElsVXV1MC9nQ0Q0OE9q?=
 =?utf-8?B?cnRRdWIyKzF6TjFINndxMmI4YTVOMlJ5eTYvRTlOek1XOGc5c3dzZjdZcTFo?=
 =?utf-8?B?Rjhpd2hWYUpoL1ZiM1dDY0NNU2lFcW5uaUJkNnlidkluR2prd2RrVVFtVEJN?=
 =?utf-8?B?b3BuYlhFcUY2RzYvUWdwdHIwVHM3K3dtMk96c05aczVsWFpzTkE4aEhSNndl?=
 =?utf-8?B?aFB4TjZkWXY4OEhkMWJCajdUc2s2bXdwaU45ZHdKL01ickZtSkdoZk1NdzhM?=
 =?utf-8?B?OWhIRVdiZVY3UVhleHpzNmxadEdRK21nWHJ6R2EzcTBSSXJYdWdaQmxvdFpa?=
 =?utf-8?B?N1ZLc2VtZFU1c2dnUTR5dHJ0YldvZTZ5QkRiTHB3bW1DR2x3OG12RmxNNjJL?=
 =?utf-8?B?aHVsSTdNbUc4dWRRamF0SXA5ZytXdEZoYnhjblYvbWx6RGI1TW9NYTErOG1W?=
 =?utf-8?B?dDdCL3lvcWpqaXhYZFRPaG5paTIyK2l5U29ObVVjUjAya1VIcnEyZXhNQTFo?=
 =?utf-8?B?UVZ1bWlFYU9TWHBHRWlyak9xVlVqeUcwdEdja05OWm5XckVlQlllSjJydU5Y?=
 =?utf-8?B?cUErRWxmYzlCWXI4MEN3b2dCakxBaWxkR21wT3RoM3Q2MHdTaFNRaFpGb1VW?=
 =?utf-8?B?NElwc3d0bFZ5cmRtTGdld1ZPRHk2ZDVtb1dwRHpiNVdlZndBVk5VMEZGcUFQ?=
 =?utf-8?B?eGxLMDM3MFVkWVNSazh4dzllSnJ0WUY2V0kzd1ZEVThhTnRyUDhqZXBqaDRj?=
 =?utf-8?B?cFUrMHRYb0pYdmltNXdIelJqMDI0bGMvb09iNUZFdW44RDVFTjNQMjUrbnFZ?=
 =?utf-8?B?cHlkNXVIMU9FY2p1NThxV1lTdlhjM0RTaUtJdkQ1cmgxdHVaSWkrNzdhanlB?=
 =?utf-8?B?bDk5N210RzM2YTF2VVg3WXpoem9WREEvL2poSjEyeFR2SmwxYWNoVTh6bkxq?=
 =?utf-8?B?UU5qVGxqSWVWNUI4WWUzN0VzUkxIaXVyZnVrRno2NXRWamhPRGZVOG9FZXlO?=
 =?utf-8?B?Ujc2TnY2MmE1Q0c1dTFRK2JaTk81UWc5SmJENDV6dHQ4TFBZUGtPMW9qM2Va?=
 =?utf-8?B?ZklNUFlGTVhCbGJLWGo1KzBUM0dHa3BzNVUraVNmUHQ1YnMvNnoxN2VybW13?=
 =?utf-8?B?Q1cvNENBcXdsVzBWWkpHNVVpVTRnWEsrQ0dvNnRjbkcxZHF5ZjRuZ1JTVnU0?=
 =?utf-8?B?aGtjVVRON1lSbGxlOHNGNkc0MkFZRWU2SkZsVlM4QjBUY21oL012ZUgyb0lF?=
 =?utf-8?B?Z0dvdkt4R3Q4Qks3dzlheEE5VkVwdklGODdGVGpyQUMrbXd4NDhBN0Z1ejB6?=
 =?utf-8?B?ZTZNRUlmY0tTYVU5SWJmYlR3VGhBelVSWWJtbitwNHdtZVNDcEp1U0Zrb2Jl?=
 =?utf-8?B?VDRHNXZ3dDZlWmhOMmoxdEVNRlk3WUxtSDVhenM0TmswRzhhT2M5RUVBaHpj?=
 =?utf-8?B?Z0E3N2Zma1RXdkFZTVVkV016bFNnczdPeUxrbjJhWDZOUUJydmpjOUtpQXRn?=
 =?utf-8?B?dm5IdmJ6bHJkSUxUTmkwb3I0OFRVc1Z1a01rdHQ4bXp2a0E4S2hKdHBCa1ov?=
 =?utf-8?B?TTFuWU5UTy9oM3EwNERlWTRiWDFyallWNzNJUmlndUJCNDA2ckhkeGVOTlF4?=
 =?utf-8?B?blhiajR0cmpnY0syZmpFRmdCcEVabzAvRHRheDRGMzlrRFdheFBNc0Q0ZEZS?=
 =?utf-8?B?MTFYOVJydGlMRHUvVDl4cUI1RlNwNVVEUWduVStGVWhKWVRLSlNoYUFJazB4?=
 =?utf-8?B?SWhjU25Mci9yQWhNK0E3YmxuUk5iUFk4NzhzcHFhaXUyM1hmQUhNUzkvd3k5?=
 =?utf-8?B?ekcwRzF4Y1Rya2kraGNNbHJJd3c0VHZ0MkpwdjJpSUdLQ2pEaDFDNEhqcXRT?=
 =?utf-8?B?OUVVVWxuTnFrdCtjNVZFYXZqVnhrU3djaS83QkZ2L2FFZVh1eVVyVGJmM2JW?=
 =?utf-8?B?TmJrRGNPNXpBVGxPMGM0bUFueC85cERwQnhkNTJGamJodUZMOWRUOUNCMXAx?=
 =?utf-8?B?RUNPWnRsVlB5WlVlMU55N3ZTR21MTlBBamxCSVd4aEJTOUMvb0FzQT09?=
X-Exchange-RoutingPolicyChecked: h261Ur7cOmli1RRsVorifkzUwL6I2ko1TVZFjgTmjBg8B27r88Uh274NRh8LRkl902URNN2yV9YFKG4eiLhsGGkXe4tflc+86Ivit4o87OZhBj5+QlaZEB9asof4kDOgrtVdalxK4y6Sp678pTR8GBf6FMgPb/rDaDqfXOHcfCr0kGH9GiTmVQgol9lYO62q+Zf92A7pv2l4ILLXZbVnWqTLr2Lxr6cNJXTXRt1TK6DMzEWnQ4qBaU1DT4JqrApW4IaM5TeKHVzBDV3cDj8/o6GuGq2+8p8TDp6OHWMPilDotyllDmUWWVuHt7EGwMSTwGvGtd/mngNu+QWetK9jSw==
X-MS-Exchange-CrossTenant-Network-Message-Id: db960ea8-1515-4ff9-368c-08df563f9157
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB819107.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:58:33.2625
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UvwnhIeFtO854NYFbo/uT3c+O8tJ3W9lrEdEj/shn/koikxGQSL7Pp7tq6YE/ukLEsrBj47tXCMNxaPM9U1iwVZ+ci5zeOL2N/iyRCTDexE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8174
X-OriginatorOrg: intel.com

On 12/9/2026 10:22 AM, Andrei Vagin wrote:
> 
> I think it's the other way around.
> 
> When the check fails, check_xstate_in_sigframe() returns false. Then
> fpu__restore_sig() fails, and rt_sigreturn() raises SIGSEGV. 

I think you're right. Yes, the only implicit failure appears to be when 
check_xstate_in_sigframe() failed the check in fact but recovers through 
err_setfx, then returning true. As you wrote before, that path should 
exist only for backward compatibility.

Thanks,
Chang
