Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E45165F1A
	for <criu@lists.linux.dev>; Sat,  8 Aug 2026 03:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=192.198.163.10
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1786158323; cv=fail; b=Y8/6FpLLxko2zbuN6QewhjDHlgACz54CdEhKRvXHOCX+lBrTifx89haIpsZhVN62BaifDwRCFZe6thchWSR1/xMb3B/LdpHY7HJ9Ml3JZvVRgIcwDDeujn1s49zjxf7B1WiezoCi1Cb+Wvpy2FdhArwAMN0gAG5iIrtxopZxqNM=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1786158323; c=relaxed/simple;
	bh=0fMlzxqsaDaBEoyp4+IpqMxQFygaWuOFoTADgzuanf8=;
	h=Message-ID:Date:Subject:To:CC:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=WcvsnIwa2iZBJ0aKKyDuP3u4Al11UvBruepU+QQ8FdNIuKMl0qDugwO+rARcjgNVMzRX1gf/28kZzcZCjmQ0Olr3FwqBHIZzlHluhMTjq71Q4esgS+flU2/zD+JsmpL/efyLgd9qWPGLiho5qS09yoTuK5TOYW8cOIdDoilh8Lg=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com; spf=pass smtp.mailfrom=intel.com; dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.b=RBKpH0UM; arc=fail smtp.client-ip=192.198.163.10
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.b="RBKpH0UM"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1786158322; x=1817694322;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=0fMlzxqsaDaBEoyp4+IpqMxQFygaWuOFoTADgzuanf8=;
  b=RBKpH0UMYgjwHgINOzCfOirBu/PEidACJMdzOe6DrM3sBa/eBK4ucPIo
   kV7LLUiHBiL7/W+2uARWHtSFYLDMxH+bILzuvvqJiCYfnhRAbml8nalDi
   2TzfpsdXcAVJJPl/B5eCSRl6CUM3MQ6wm/z3+jkMj24dFY31VK4gNqqdP
   A+wPmGS4UTyGAklOy8O8U0PfWJl+d2OdyGb+yBmSbsd558LFyPZKvNJ5o
   j6/zDYHeHOLOQQXTnbUXH6wTM1Oo3y5LkTMapsO97JKpDor3QfPY/MDJw
   JPG51M7FBa+qjoquukmoc8gXmmt5476hCKTdb/vd2nWjmGmsJ4hMVAhJR
   Q==;
X-CSE-ConnectionGUID: rmpU2DT7SduSMBdgFGjyVQ==
X-CSE-MsgGUID: UkGXjGi9TlOvPonFaryLJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11868"; a="98132703"
X-IronPort-AV: E=Sophos;i="6.25,211,1779174000"; 
   d="scan'208";a="98132703"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Aug 2026 20:05:21 -0700
X-CSE-ConnectionGUID: vvTi8pOaRe2MMJM6gQ+Bjw==
X-CSE-MsgGUID: jZcE0TDFSJuksNmhTkJwlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.25,211,1779174000"; 
   d="scan'208";a="300774178"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Aug 2026 20:05:21 -0700
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Fri, 7 Aug 2026 20:05:20 -0700
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45 via Frontend Transport; Fri, 7 Aug 2026 20:05:20 -0700
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.9) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Fri, 7 Aug 2026 20:05:20 -0700
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uAk8yMFYHad3fjpcZHuUkimqNxgvQ3SWD7rtxPerY53aEz5HxG17T64tSuuE5MVjCcuWAr/MSZUkEYHNVMThOTLPtGUffqgYdQTF14balS1ix2K++9TIauOcyNGyVtzmD7ZM5HcrdjibL6biOTFgbWCbOrgCHX0Px4S2aiAJtXfgLn83hxjDa73P75fgNBOqfomKxwrHSXqzN1PLbDb2a/tJViKbaDyYGkHRpTxaEjrMMqKdOX4Pb3L7/nnPJyElEYVIImtutLZmaSX69bhpv8GMbklUEf2g/pZwjmavV8ZPMTKRmP1gbvnnWbimdTv4UqefqRRW6Hp3lcpWelQpaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S8teuha7JaL6hVRo5+QiGmDWfeFmMHqe0z96XjuNWws=;
 b=cMNV2NzFnMYgRFlxR1DWU1mKoRBV+nYZSZIjgnruStnYOxCL9R/m3zy2rxjCnIa/gM5mX7S1CJQAYRZT4zev862h5H53Es9hrvgbn9L4zWd7HPunMnM/xCUG/u9ujPHE/lOk5QER8HjC0R/deEAXOKsdScM//j0O/oXix/ySYk3nTlfDnQOrkIEs8Zzo1G4kv5L4vCbmErJMaeEsVUl3cUO0p0nRR1KNtFaVLpGI7PLt5mOtO5O4cfSbqIP7FVIe+lq6ckAOS6EGgcxijgrfP3Q5w7THwdaZ6rJ1OQQMJEkYtO6uIoOHmSe2KiCTgOegkZrmmkNfcCAPTnNIsX7eMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7925.namprd11.prod.outlook.com (2603:10b6:8:f8::18) by
 IA0PR11MB7306.namprd11.prod.outlook.com (2603:10b6:208:438::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.292.23; Sat, 8 Aug
 2026 03:05:17 +0000
Received: from DS0PR11MB7925.namprd11.prod.outlook.com
 ([fe80::60af:89a0:65dc:9c84]) by DS0PR11MB7925.namprd11.prod.outlook.com
 ([fe80::60af:89a0:65dc:9c84%3]) with mapi id 15.21.0292.022; Sat, 8 Aug 2026
 03:05:17 +0000
Message-ID: <50bcc6cc-39c7-4207-aa0c-0b1007d97b30@intel.com>
Date: Fri, 7 Aug 2026 20:05:13 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 09/10] x86/fpu: Allow restoring signal frames with larger
 xstate_size
To: Andrei Vagin <avagin@google.com>
CC: Andrei Vagin <avagin@gmail.com>, Thomas Gleixner <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	<linux-kernel@vger.kernel.org>, <criu@lists.linux.dev>, Dave Hansen
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, "H. Peter Anvin"
	<hpa@zytor.com>
References: <20260615193716.1843340-1-avagin@google.com>
 <20260615193716.1843340-10-avagin@google.com>
 <a4cd65c6-da2f-4ea8-96d0-993abde004e5@intel.com>
 <CAEWA0a47n5VUKsMTOOuXMwOZgPDMAt+1kBzbHLELAaK7oc8OkQ@mail.gmail.com>
 <358834b6-86da-4f7f-b2b8-cda31663682d@intel.com>
 <CAEWA0a7_5++M+aqpnzxK0PkiiaS=hT1cCBrEKYhFMydzxFC3yw@mail.gmail.com>
 <b3ecd9ab-fc00-4e6e-94b3-9f7c351edc97@intel.com>
 <CANaxB-xp9wfpmueemd4vz13h0E7yWHNCzYtNG5=W00oycbuGVw@mail.gmail.com>
 <CANaxB-w3m4jps=SWH8Nw19nFRSnvAhuiN=FtpebYJcULB7NXUg@mail.gmail.com>
 <1bc74033-ba54-49e1-b548-6742deedf1bf@intel.com>
 <CANaxB-yGA+vy5TiKqAOfN82EeXEcgMWrKrYGx-A6Tw-hJ_GEpg@mail.gmail.com>
 <0be62adf-a225-4c35-b526-6b216355797d@intel.com>
 <CAEWA0a414V4=y4Ks7TjNUGV1R7vQCo82vRcb9_iQbGaS+C6ArA@mail.gmail.com>
Content-Language: en-US
From: "Chang S. Bae" <chang.seok.bae@intel.com>
In-Reply-To: <CAEWA0a414V4=y4Ks7TjNUGV1R7vQCo82vRcb9_iQbGaS+C6ArA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0019.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::24) To DS0PR11MB7925.namprd11.prod.outlook.com
 (2603:10b6:8:f8::18)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7925:EE_|IA0PR11MB7306:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ca42bd1-9ceb-4ae0-aced-08def4f9df5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|23010399003|376014|366016|1800799024|6133799003|10067099003|11063799006|4143699003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: mAKrOxpy31pIEw08uZvknb+btkTC0pAxYk6xMsr3jxup30n6VE8esUy6PmoIZlUqZzG1DduOR/kNqHAVs/lIDyXz6kX4aG3LMnGGgZIa5gkCSjYmwa4ccldp9olgZVbQ/6wdyKjhe8f+z569ofFZgu44tE332yujuhIHGOqx34vC59qgFWMQ0KUkV+AOzUrnqEzvqdoddoSvoiRKfQox7LrYUtM+xSyY8T5EdC7dKPH9WLmypLgsUR2N/EDm9K86evvu9haFedE8QYaPfH4cRD9HCIQ4nsLKp+Bmi2OlblKu7OUMcEqqdySLsbghrgVgEZZVf5G2aP0dX+DZowMXonCER67+Yjp2IeRCQreiNOIbnytNxxTjM6Le17B1e8+3hfioIbrwIJtePNNgBlOquM8wDQQtQnHiEQ47WC3iaJpQfcV+NIq40rwmzpa3aTE70ZpqNcEguCFfYg175T72Ct6At1RNbm9EhQ+f2Nenl1ggXqvWqq1ZaZqH+OhCFwWVjxcCkgzPNSF9elqRUm771re5GzxZ9SGpkqJIH/py2OCAnFhKUndjNpFhQohha+pVQBntq3ToWyUER9vKWMuyAgGsDj515u30eQQq4EyUrAv/ilo+HeQO554AHI+zNGuulb3oiEJFZY9YT8swXBd30uvBFNP9JdDwqX3xE6EhPCQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7925.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(366016)(1800799024)(6133799003)(10067099003)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Nm14ejV6T3VWMHFxU2RNYTJVZGZvNk5XalpsenJpbUJQL3FHbTY1QlZNTnlQ?=
 =?utf-8?B?YVVndXdrTjcwa05ySjk4K0xtMGxoZjBkQk9KemF4NUt4WGtubEI3c1Z5TlNE?=
 =?utf-8?B?Vkk5QW5lQ1ZWeDFIUHRHR1c0TFRaMXdCdDhVdVRxeDlDZzNZUlB2OU1iKzhx?=
 =?utf-8?B?R0RCbEtaNU53dS9BMzVwSFpsbm1MejUyTnVqeFFaK1BGUmxzdzRndXhVMDZk?=
 =?utf-8?B?emVGY0hrUnp0MFh2Wi9VOG1aQlIxZEx6YXVrOEtnaHN2NTB4N3d0bHpzYmVE?=
 =?utf-8?B?Z2VseUVrcUttRUd3L2pwb2ErTDUrY1hUMlFoR1JaZW9yUXBPRmgybkhUZlpS?=
 =?utf-8?B?a1RLWVFGcEhaU3Z5ZWwyOHFZQUd1b2tqNEJwU1UwU05uOUQrTldXMTlLUUsx?=
 =?utf-8?B?NHp2d3hmZEVlMDNPVjJScjg0RmRyOE9NUjRpSnZRdzRxUDBoQWU0b1dTTFNG?=
 =?utf-8?B?TWhWYjFLemIrTDB4N0pzUTBMRGlrYkVlbERDQjduVWNKeGx3STRnOGxxNUtv?=
 =?utf-8?B?c3FoR25xVEhhaURwbU9DdHJGY1J3VFhJMHVMMXc4SndNVndjYVE4L1pwekpI?=
 =?utf-8?B?MVE4eFNVL0FucTlTUjMyelB6REltLzZGQWQzNDVoUmhXaTdvVVhWU09jNjBC?=
 =?utf-8?B?eEVIRmdES1E1YWt6STdmZjYzZFZ2TGY3YjlTVVowM05qWFdwMTBMMFpoQnh6?=
 =?utf-8?B?VldMcE0vYmxYak12R0cyRU5HblBLMVFKRmNYSjJ1T2pJRnNWQVpWVkN3LzJ3?=
 =?utf-8?B?K1QzK2ZvMTFaTXU2UE5mU3RLdDBWdnpwbGpaTFdGSGoxSGVoRVBPYWJENnk4?=
 =?utf-8?B?ekF5N1ZZV0YyWWxrQ1g3SEhNYnZyUGY3WEU2MlpDbUorcTNWSDJ5TXh6Skdn?=
 =?utf-8?B?UExoSHBmY0lMZVhFSDlnc3hiUE9ndVZBaUxwVjNuV0JiWUJFYUxEMys4MWlM?=
 =?utf-8?B?TlhQMEVKdUMvTzQ2cnE3M210dlZlSmtYOTdnZ1NEZXpEaDZEeEl5ek1ic1d6?=
 =?utf-8?B?WXpyK1BLL3oyYkxaN2FTaTdDWWZLdE1OQVpxVi93MjRWZ2Rkc243VkQ4K0hp?=
 =?utf-8?B?UHI2ejFOTGJ1akRBcUJDNE5WTlREcjBUelNEb21rSW0zWXdQNlZMMkE0TmVE?=
 =?utf-8?B?U1lqL25DVHhRZENMbVRZczg0anptcUJzUi9ZRTc2V1RkQnRMemVvaE85Nmh0?=
 =?utf-8?B?WS8zdExwTmgwNTROcjNLc2RIQldCbE8vZkxwTlFRMTJMR3E3c1ZTRGlMREFC?=
 =?utf-8?B?LzdENlZDZjMxdW9KSWlwTVplZ2wvbU9xdXZJRDV0ejVkTXFWRVVHeUVkSEhD?=
 =?utf-8?B?NUlIKy82R2NtcTRZTzZjTytQRTI1b3FXd1RBZUdnczk4TXRYWURYTnk0Qjhw?=
 =?utf-8?B?S25sTk1xL3JnZFdEWTZTTVVNVndyV1VjVXBsWlNTYmZUVHVKQXl1dXlGYmJo?=
 =?utf-8?B?VDJWYS9wSEp6UFg3RkYzQ21OVEx0eWZIZzgvSDJ1ZnpVQWpFS1U0bExXYXZl?=
 =?utf-8?B?b2VXS0FDQUJHOVRBbzZ5RXJQVHRLS1RLQzB5RElZZk1haStjT1k2NzVrQ2tC?=
 =?utf-8?B?Um95MEJaNy9pRFExL0JtWk5KdTNBNDdnNTVDMjNrcm5vRzFDZmZNUXhHbzRE?=
 =?utf-8?B?Y0h2ZjNON09wWjZEekxxdEE5UHBPRi9WV2Vtdk10YjNzcnE0YWNuVXhhakNH?=
 =?utf-8?B?TTI0djR0MzlOek1FTnBSMjNnNHlvampPYnQ3Q1ZrTzE2U2lJSVdBWEJVOXFz?=
 =?utf-8?B?eEc0aENBZUlIc3dwL2dYU3hQaVNNNmRSUVFGZEs2QVRxbmVaSFRkZlY3UlR1?=
 =?utf-8?B?dXV5TmR5U3MzRldRY1c4ZlRmQ21UUzdkSUYrZ3BjRjM2aDBEdU5uRWptaXBl?=
 =?utf-8?B?L1JRQWNJcTRBMk16anNjdDF3Q3c2VWp1NlU0RTk0cG1pVHRKZVRsckdDM2k0?=
 =?utf-8?B?ZDhMSW9yai9ON3NSVFZyVzI2NDFaOEVxL1NmNUtXMElYYnNYbE1VcG1qYURK?=
 =?utf-8?B?Uk1iZFdRSjNCbDY5T1UvQUs1TkpCTGprNXA2NHZ3aE4xL1pvdDcxaHZuWTAr?=
 =?utf-8?B?SlIycGtwcGdJTkJhMnU2MGVqeDBySHFFUHpRcFl6TlhqRVo0NUd1SnJoUGxt?=
 =?utf-8?B?dUZxT2h5cXpDNXdNY2dTYXU0b0plUnZITWhhWTBoNGdIUmdsajRYTUgrUWRG?=
 =?utf-8?B?OFlURDR2dlhrQ1NPZEdUQWp5YldPMkE5YzltM1hkd1JocEFXWWd3RXNLSytL?=
 =?utf-8?B?MGx6dGdQWkZScFh6VUwyVVV5TjVhQU16d3R5ek9QYWMrWEhzSThnVytpVmhw?=
 =?utf-8?B?WEpPa2lERzNFc01VUHl6b2dvU1h0ODA0dUYzc3VocU1qZyswK0wwdz09?=
X-Exchange-RoutingPolicyChecked: KGZeje5YtxRUQ8P60yLzhwW8iJ/P56viYEd7TprFr76GddookFsg2nz0l2ikP+QeGo711akXmSJEdDfQWcLUz0UxOVQf14YGJhiYbvPvNlVGefoCEqUFGwqhuyfSDOTC5Ml2YwD3lU2VlpCI+trsjrgNXjomefkOF59j9H2zBDI745/VI1/yIhnmvGdHiMtdLNjUkkA9LqB28YUEp4ksJ4GC9H+nZWoPTKcWZ6HHmwOFmBWdscLhIUaihs6ZegRcmM/A6hbIhzXt64m0TljWfAxMFg55TFlIp/LzwUgQax8+Ms6KiPzj+/kJfn4LANlIr2fGKG5uDv4JB+hZ9cqBfA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ca42bd1-9ceb-4ae0-aced-08def4f9df5c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7925.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Aug 2026 03:05:17.0719
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zVBl0W0B87gQ2AtLxFw+SkT8Iy2Md1Lx6eDIx5l7wz2/pQPQx05AjjvSFN9DrI8Ngn5AJy/PlzSggiBQ0l87E5FwetF2T2TQW1HjYT4O0Hc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7306
X-OriginatorOrg: intel.com

On 8/7/2026 4:12 PM, Andrei Vagin wrote:
> 
> We definitely can trigger enablement of dynamic features from
> user-space, but the issue is that userspace currently has no way to
> query what features are actually enabled for a task (the kernel only
> exposes fpstate->user_xfeatures through signal frames, which is not
> viable for C/R). 

https://docs.kernel.org/arch/x86/xstate.html

-ARCH_GET_XCOMP_SUPP
arch_prctl(ARCH_GET_XCOMP_SUPP, &features);

ARCH_GET_XCOMP_SUPP stores the supported features in userspace storage 
of type uint64_t. The second argument is a pointer to that storage.

-ARCH_GET_XCOMP_PERM
arch_prctl(ARCH_GET_XCOMP_PERM, &features);

ARCH_GET_XCOMP_PERM stores the features for which the userspace process 
has permission in userspace storage of type uint64_t. The second 
argument is a pointer to that storage.

Do you need something else than these?

Thanks,
Chang

