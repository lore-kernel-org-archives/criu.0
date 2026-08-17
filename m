Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9EF3A8734
	for <criu@lists.linux.dev>; Mon, 17 Aug 2026 14:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=198.175.65.17
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1786976591; cv=fail; b=MsHS7/ZUPsEWMMon5L+yapMlMioB+usAawrZZCVzjyROgKG6p3pRQmaR0BHE871+9Llo06CrFP5641XE+Xmbl1p553gzohAafS6QgvG1cJy9a2S5RqCQq+LvXyW3gNqTxI9hSPBSlpK6MeRVsfGMXGfPUU0NiXZWDifTSxJ6wOk=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1786976591; c=relaxed/simple;
	bh=Mw65GZEQisWH9lbiejgP/NiAZEvlPevRFqdWdKVZWWE=;
	h=Message-ID:Date:Subject:To:CC:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=a8eRlU2lGsxT8YaFjwgVIvUqc1n4w9EXwcv13itNRGrFVz1lWItJOOZ0sfcCGSzvRvtuWiwpZCJ7oHwmQIrWW1knnT7Qph9+WB8kILHg+nRoSu7+35szwDPvjqpXckDDrOaN0iSUedHg5oqBqcIrNnHEwT+QoOTeDJAsfUPYSd8=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com; spf=pass smtp.mailfrom=intel.com; dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.b=ZeCPoPD8; arc=fail smtp.client-ip=198.175.65.17
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.b="ZeCPoPD8"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1786976589; x=1818512589;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Mw65GZEQisWH9lbiejgP/NiAZEvlPevRFqdWdKVZWWE=;
  b=ZeCPoPD8l0u7DsxQ28sPjc4wImbVdS/4WDHV7tVvcEYMLp2UtBNTP+4l
   UbrZN47KS1H/Wm93AjiwlHKxoPJAMtax5tTMBDQiFkOU8UgW6EuCRnVIy
   ehWUC1Qej94NDBi16EfMZC3YedT7GuQWV/uNaAtsz8SEiZ+a/RiMXr7sQ
   L9X48IoJfzJy6uFSS+ELU0+wItAHyS+JUzij74PwLGNrZnbAPBPjyWZ0y
   yk7rMkj6kIkBCLE8lJ5c4DbCTCDHhc6V9j8d8D3b/ZeUOUdnbGHKH/p0x
   1Vl5hzdBCPdU9HKui1BfTgkCXk2USOcQTRImhUObEtAAfuHaLM7i5d0NG
   Q==;
X-CSE-ConnectionGUID: PNmBqqghSHyizhJRvi3xLQ==
X-CSE-MsgGUID: Roiloi8uS2uCf+OjaotkWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11877"; a="87472100"
X-IronPort-AV: E=Sophos;i="6.25,229,1779174000"; 
   d="scan'208";a="87472100"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Aug 2026 07:23:09 -0700
X-CSE-ConnectionGUID: z7GSuKwxTWu4t7yFkzxPoA==
X-CSE-MsgGUID: ZHcQhXx0SVW+fw3+B+pW4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.25,229,1779174000"; 
   d="scan'208";a="264967633"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Aug 2026 07:23:10 -0700
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Mon, 17 Aug 2026 07:23:08 -0700
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45 via Frontend Transport; Mon, 17 Aug 2026 07:23:08 -0700
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.47) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Mon, 17 Aug 2026 07:23:08 -0700
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V4SVxc+ZY+bOp3nBNwWIM1HTvA7OyC3CgbeMkxtpqY55Eg4istTvmQvwZq0T9XZgWqMCfe7WptPOrOSPwxtrPndUWFr5P/jMElXVx6Q2BM4yfLfAfYk/iVv95K7PhLzPvsK47G6MnRS+P41XF60ZiZhvlCke7SLogg0tDz0bgvVrRtzyDuGhm3nZOiFSrg2SALs9d0/bpNe7Ib5nbz2EEtcQ97atVoZOpemPvrzN/NxW4xwOxpC95y6GllaatY7y/MLvREGtmt0Vdob07RhN47BVTet7saso6Q+HRb9+6pPKb5lOVII0jSjSDquV9Nh6oSzIUHlJLbgvDDa8eOvr9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2Gn0Fudk+ZvDBm2VlbtiNbjGzzim7fYlSf35++WuwAM=;
 b=lCPx1TaDVxGkmwbfO7YrhDUh+nF4qm615znTbOMKGnodsQZLfR4ZPQbBD+hMERgfQHQKQfJC019wfATjh9nXwHu8VMORsyPBajelVWG/09CSHqnvPwjs7lZ6+9bNfXHXPT/fkQoPi468wYmi6MGMVpWyoifFNJjPfba/xVAt3YVluwevBcjBah5rtmpktmOvQ/he+6Kpo4PeDaa5QBZ7STPCksAv0DdevB6Sfaqm1Cm6W/rfQ1FuqYvM/GWR7wwDrM/gaeKcDXk0zYREm94oazvXX4KmpknIt7r9qpwMzGD5OQYX8IY0PdfwV7toHJ2qRUB/gjprZXqZrFy9FmZQrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7925.namprd11.prod.outlook.com (2603:10b6:8:f8::18) by
 DM3PPF5EA507B64.namprd11.prod.outlook.com (2603:10b6:f:fc00::f25) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.315.17; Mon, 17 Aug
 2026 14:23:05 +0000
Received: from DS0PR11MB7925.namprd11.prod.outlook.com
 ([fe80::60af:89a0:65dc:9c84]) by DS0PR11MB7925.namprd11.prod.outlook.com
 ([fe80::60af:89a0:65dc:9c84%3]) with mapi id 15.21.0315.016; Mon, 17 Aug 2026
 14:23:05 +0000
Message-ID: <b56790a6-e08f-4aeb-8de8-3c1ea740ae39@intel.com>
Date: Mon, 17 Aug 2026 07:23:02 -0700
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
 <50bcc6cc-39c7-4207-aa0c-0b1007d97b30@intel.com>
 <CANaxB-wEO47Yhv-QBuzOohTWMjkofRg2O_iV-7sF3rcvpO9QEw@mail.gmail.com>
 <c551319e-6c79-4659-a5fd-55561b1ae0eb@intel.com>
 <CAEWA0a7ZPk4anW+rk-UXMGRc6QwF_E8D4v-B8Ud5Y0q1W8f4tQ@mail.gmail.com>
Content-Language: en-US
From: "Chang S. Bae" <chang.seok.bae@intel.com>
In-Reply-To: <CAEWA0a7ZPk4anW+rk-UXMGRc6QwF_E8D4v-B8Ud5Y0q1W8f4tQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0096.namprd05.prod.outlook.com
 (2603:10b6:a03:334::11) To DS0PR11MB7925.namprd11.prod.outlook.com
 (2603:10b6:8:f8::18)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7925:EE_|DM3PPF5EA507B64:EE_
X-MS-Office365-Filtering-Correlation-Id: bf1b5ccd-7201-424d-6da1-08defc6b0d21
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|10067099003|56012099006|11063799006|4143699003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: mOChL/ZNrYEn++WeSw0oGMqxDIlaIe2SlG9aclXxgtlfZJ/EE52fnGSBEz+VzZHPca44Uj3NrK1bZdOOHW3wchApflypmojoIqLRVCt/oHHzTI/2rGfE7k71XdqTM/FLWpzjkmP4EsKcBvSlXduoELRYbTg4YArKj6z+TGeQf2vEhfZGGK9t4tCtL8GyRl9768WlYa/LT4pXAhCfp2SerTyNAdlODPG64BWPSt0QQNt90kKy6Bxned0uRFPvH0ZhzSoOhp0MUSSeI5cyXt4QKZ5qZTig6yBbovG1Mr3+Hjl9jLqEx7zQKQXu/EmgW0G0Nc1++Sgsd5gUMel9z/+8n6VPmb0e983ZiXaX99rPqjVg22QdtOM/Hn8x5bw56lwcvtWDwefvUWRXO17quEmJRKi2lqtaEFW5TEHNiz+mShGqcKvfv6Im6uLUHIXYnp1Y9nqIDbpkhF/YL5Hfh6DZgmOvGMmrLNO0Lys6SdvMt5PX5toA4DgRWUM70ZrbNAZFKYcGLHfseVyaOIo/99GpgkUHIzIiOiimWIgI+BFlEEQrATTjwfkMsFNcKyjOjtXyAXkFr5/tRHPdDsQYvLwuqd7S3iKd2Oo0rxS/TWFL3n9OP2IRe+UekFP9qYWUBoFt
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7925.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(10067099003)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bitXdGp2LzF1TEJIYjB6aEt1dHlWdU1KWDdROUlnNUoySDNZS0hJSGpnUmJt?=
 =?utf-8?B?bkVoblNURzJDSzJKYUxiUDJSRXhpUitJM2JaNklqT08wR2pTaFYzY2JqOWMv?=
 =?utf-8?B?SXpGaXNOTW0wSWtOYjNSYW5wOHl1VGZvOVllbzFxZ2Rva3JjdVgvT0txcW43?=
 =?utf-8?B?eHFPOHVEWHduTitaS2cwK2U4aGVTQXE5akpmcnZQdlk3V05GQ2hHbVZMd1NE?=
 =?utf-8?B?R2NoUythYVBBWldnajg1YUZhZUlKaEcraGFYS3dzcVNPcVY1K0lGVFRhUVU3?=
 =?utf-8?B?eTg5a0lSNElJU21RMmxSY0hxUEt5RGxrQzZIMzFtK3lDNUdEMFc5YTlHdUk2?=
 =?utf-8?B?c2wrRDE3QjNreENRbEkwTnFQMm12cjdoZC9nOEordElEb0oraHluakFiNTkr?=
 =?utf-8?B?czFJWktJVnU2bTM2VnFXUDJ4OTh4NW1qdFhXODZHRGpVVHZ1TFFUV3pSak1S?=
 =?utf-8?B?R3diTXhta0dSSHFPOHRmZWc3VXFFazNtTTlmWHFSaVBiMmt6K1FVN3hROHVV?=
 =?utf-8?B?UlZIK0ZMcUhPRWl6OFNacitvang4dENBYTVoRDk1Z0xiR0VhN3pUaVdmblFs?=
 =?utf-8?B?WlBwaGtWdWMxZE44bGN1dE90V0Q4RE5mM1Y0blk4S0xkSjhRdXQ4Mnk1bTFW?=
 =?utf-8?B?WVM4dUVMdnlacTZ4QlR5WWJkK1A0VHFtUGFhVWlnUVAwNThQNXJpUHNSUS9x?=
 =?utf-8?B?THFYSEI2WGJrbTN2WTVrZlF6eW9SN0RBOWNGR0dIenUvY0MzZHZMeFNLeTF5?=
 =?utf-8?B?OFM1eFhUQmdaWEFDMlJPVklqdHhFbFFCZ3hnYTdQZjAzWFo3YUU4RE1BbHA2?=
 =?utf-8?B?Tk12a2puTjRaMjR1UC9BbVRMZzJOdGtpV0s5Zk95VjNkTGhJZ25qOGgxTDBh?=
 =?utf-8?B?QXNlNlR2TWx5aGRiYlJOM0tRaWRzcDFYcG9nNnVLT0luNWR5SUdweEJFQlBS?=
 =?utf-8?B?QlVlbEJHV1FPaUhzZmc3dkJHT2p5Rmh5QzYvREhCeE4vNXlVcHFQek9mVlVV?=
 =?utf-8?B?M2V3K3I1MUVibkd4ek41R1Nta2xrbm54ZkU5dFVOQ3pWRFVpRkw2YjdFYWZs?=
 =?utf-8?B?M2hNN2RWTUZ4NCs5blpzNkN5VmtNYXNocG1WVGdYVDZrZ3YrMGIxQ2NUaHQw?=
 =?utf-8?B?Qm9lUklaNW8zTXFJYUd1cTg0dEtNWkZ1MElXd21aVTdRQ1lVVnZxN1Y0djNn?=
 =?utf-8?B?bWREVHo4SVROSzVzbEt1bHM5L3lzWHJTODk5UEVQOHJOa3JxWkVNdERmZ2tK?=
 =?utf-8?B?RDN6RVllZ0M1UVVIdWtaRmpVMTFaQUxzS1piWHJVVmpTTFJRN0MramorcUV2?=
 =?utf-8?B?a3VuNzQvR0RNSlBFT0p4YnQ1aHlaYmUyQjBpc0VyS0crbUpLcGV0VTdkMmFh?=
 =?utf-8?B?UUZra2IraThZWjB2WU1kUHRGMkdrSHlqWjgwMXRMQ3RqbmYzdHZxZ3grR2hs?=
 =?utf-8?B?UmFNWGV3Riszb3ZYV2txL3lENFpVN0RNdjE2ZVlXM2sxeGZhMDJ6SmpaeVpH?=
 =?utf-8?B?WEo0ais3S2Y4UHhvd0w3M0pHWGpPYnFkMlcyTGs1dHVCOTdBcWNsZFVOQnpP?=
 =?utf-8?B?L2lBOGpIMnVJeml0SmVZOUR2VDlIQWp4OTcrN3hhT1lPK1FXWmd4dFkzamIy?=
 =?utf-8?B?ZUtZYXUxS1gyd3l2WWR3Z200SEE5NHc2MldvMm0zZThuNXEvRGc1OTd4RXRp?=
 =?utf-8?B?MkMzb1pNSk14dGtwUkp5V3NuY0h0MzRWbTRMMlZEdXJVYitpR2VFWFkrK0RP?=
 =?utf-8?B?Z2ZEdkhsTjlGS1hjanBhZGJ4Yk11WHpYVUZ0ZzlqK1B3dUNxaTNQM2MrRnNH?=
 =?utf-8?B?RW84UHR0UjEyMXlQcmI1d2ZjaHBtZTZOSUhhbG85QnNOT3JGd3VjTmhnVXg4?=
 =?utf-8?B?ZEJEZVh6TnZjMHdZVmNFbWZRemd5MU0zRFRnVmsxYlpaSzJDRjZYWU0wUmt4?=
 =?utf-8?B?c1h4cWtPOCt5RmZMQ1ZRN055U2lTTitXQ3lIYVV1VDhXUEhwTTNCdFc5T2Zt?=
 =?utf-8?B?N0hxWTk1NmF1U3p1VmhVSXY1L0w4OE1zYkFJS2tlVFBUNDk3TVBkZWxZbmFq?=
 =?utf-8?B?enpHUHhaVG0wdGI0QXlOZlFzMTZLYVBBRnVoNHA2U3lReFdJWWdkWDZkUjVH?=
 =?utf-8?B?QlFyMXQ1cVZEUjgwSVI5dC9tVDBVU0VpU1hxbXhCYXVxQmxUSHpWQUVJdjVP?=
 =?utf-8?B?MWNacnlWWTFmZnh1cmEyQzF6UG5EcW91QUJWeW96SWxCWm9ocUxOa2w5SVVF?=
 =?utf-8?B?b2UzQjNjK2FaaTdSWEtxTVNuMUgybUlLTUJFN1NrM1BCWE5mNm1ob001LzNM?=
 =?utf-8?B?K0ZMUkg5ZXB3Q1hVcG1ZRUU0SkQ5eXFxYU1YSG9jSjlvZzA2RjlmQT09?=
X-Exchange-RoutingPolicyChecked: bBUF9QxZyWSScrBe/ZtFHdCoFnCB6J/b1CWVtVEnhbpMwqswL1aCu7JtIVnNquDvzVBoO0d+xmrbbtj38g8zse/TSP5fNlrPOMVK4H365UZfMYnJX5J/tG47QB3bLsfZ+Ecr9iScth4qdVplHutVSEq5ynCwSYF4kEa/F1sKQ79eCO59WgbOrXWKkTiJZn2kEt+1RadJ2H3pgc1668z9s2ea7X6XkKD0N6zx3JhWIEhaqLtT8to+ISRuJu/ATLD7ol+gxWm2dzdQqy0FEeByOc5hQNhRDOqSNUk3+w7EDVduNnlyYiX7GWRfvZX1FLrMN+nvwyzKNHgbmewKusT7UA==
X-MS-Exchange-CrossTenant-Network-Message-Id: bf1b5ccd-7201-424d-6da1-08defc6b0d21
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7925.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Aug 2026 14:23:05.5192
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XW7J7oe2ahTIpmhzvwLhJqWrAaY2lhRKbXBEvVlKjnSX/fziFB+sW9LC7JCEAd+hRgAJFjQsbO+jbhCbbl2TkjFRFgvJDzL60udJtPdPIxg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF5EA507B64
X-OriginatorOrg: intel.com

On 8/14/2026 2:00 PM, Andrei Vagin wrote:
> 
> That sounds reasonable. I will send this series earlier next week.

FYI, Note this merge-window guideline:
   https://docs.kernel.org/process/maintainer-tip.html#merge-window

