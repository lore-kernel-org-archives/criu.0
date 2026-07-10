Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A67642EEB6
	for <criu@lists.linux.dev>; Fri, 10 Jul 2026 22:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=198.175.65.21
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1783722288; cv=fail; b=hUOsnpq52QcvEnaS2GwIt2NCboks8a2dneQ6WAG7c4qrq0YbtYCjr3gvB7Ryruet3Y3eowL8U/PWkkoENcSgecljFjTnFraNX3j5kGcNcwS89/FE4IFN2n/RyYkOS/AzqK/sQe+er0gAv1iULGNVYtlXQrA6hOLFNstP2AixD2E=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1783722288; c=relaxed/simple;
	bh=l5Qwoz2jrljNFFQy+yal9foOpyQBsvVmqzxwcPtRdWs=;
	h=Message-ID:Date:Subject:From:To:CC:References:In-Reply-To:
	 Content-Type:MIME-Version; b=Uk8LIQVDQOjWlK+2b4X+oOyrF2UFhRLPsaHb7uBtIjs/7aWS2pFv7T6ACDSbmA8ExwXps7Vra/sFv9ZO6UU+EvALPV61g/0W/WQPT3RbJKR9Y1INWoMjaKLbx0CpSQ9X+abSZDcpVhhDApSI0ufMd96XOotvEe1grIbu9Bon2Nk=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com; spf=pass smtp.mailfrom=intel.com; dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.b=FN8hvnRz; arc=fail smtp.client-ip=198.175.65.21
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.b="FN8hvnRz"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1783722285; x=1815258285;
  h=message-id:date:subject:from:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=l5Qwoz2jrljNFFQy+yal9foOpyQBsvVmqzxwcPtRdWs=;
  b=FN8hvnRziyicFVQUwJJduOTmKUlzoQM8k9XOQBgEmX0IDcQD/DKOHSOQ
   NpgRvQ3dAVHsEbccDPl5gyVnKk60topsPrGCE29HomVaXti0+2k/4Ku8F
   DxJi5IzcIXhLEPokMcqfhWH+fPCB7dtCp09iWDkGhXebMMdmzMzBE5NrT
   CqR1hHhdvqha0E+w9W6l9mhfqcX9zB73Se+PCUM4OFtahiVWz7FHQeh8B
   soohSZul1QV4YxM8dhmdhxHLuWHMXC+ESTaUtcD8Squ0NQF9KsdsOZWHs
   RB7kc3W1Lg0HqcGfQipj4DtMknVq9OVp1rof5Ydk2c9TKhY2bVCq787Fo
   g==;
X-CSE-ConnectionGUID: wZDtVDMbQz2atx99pPg9rA==
X-CSE-MsgGUID: lzIYHZtYRyiHlJndtWEPag==
X-IronPort-AV: E=McAfee;i="6800,10657,11841"; a="84279792"
X-IronPort-AV: E=Sophos;i="6.25,154,1779174000"; 
   d="scan'208";a="84279792"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Jul 2026 15:24:45 -0700
X-CSE-ConnectionGUID: PqjUR/auSYytNb9qI+1mtQ==
X-CSE-MsgGUID: O+uHCifIS/22ORWNoq2ugA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.25,154,1779174000"; 
   d="scan'208";a="253877741"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Jul 2026 15:24:45 -0700
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Fri, 10 Jul 2026 15:24:44 -0700
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Fri, 10 Jul 2026 15:24:44 -0700
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.41) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Fri, 10 Jul 2026 15:24:43 -0700
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TaElgHzlzJd+PbFCbtGoOdTKupqpgVTi+aVfomEjQf6HGScPL6kqg0mu0WLHpEOuIrp8G3p5Ye1u0ozSHs/BJfYkQOeLmBIdntZNWDDYq3Y0pGeL/BIQvi+0X/oQ6H2xc9LWz3lnOErchs9wfxv7YK9S2jl6vhzsd0e0eVhUb8evfoJrp+QHeagV+pWhxFviHxv32zIwc9gkfOHIZZPuPoimFl/0VSrgSD88pRLIn465mxG0xJ7kM13ya7YJWrz4sq3nK0jnZD6RyKgQ5b5GbaDpnMNlgFTwoKP0qUzBTwZBZAnLeTb7waOwmp0a8n5eaCFUFirBp/N2eYuB1JkuwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nd8X8bKqlKBv2xnkrNqW05II7KrioDapjV6nRTmYo0s=;
 b=aDjzTfq0CBDZpO8FmppnCKQgCG4U4TmJ43sQbi9WPOqnPx2fQZRE59HEiO6F62G6qMGFi+FqllKCxpf9J7LPN2zps6uy1Glr1e7zxnrFOgS1JsFqKZ/dT0GULwqVEvJyayjlgbj3PunQLgKRg9BxKJc4n3z30IaRkl8icLoEInbVQudQjPyS8/ZVGdwSbfFUX1yucB0K6p3dv9N6RN6lqBX5y6Q0fECFTOYkqj+SOOXAiQ57wXadIZb3xsW53vOcBkF43KsyjrFGlzwAau3gR4Us0M0BRToSPsnN40KZTgo21F4ZqW3CqkofTRchUqZg+A249Nwh8BkQ8cv0SF5EKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7925.namprd11.prod.outlook.com (2603:10b6:8:f8::18) by
 SJ1PR11MB6276.namprd11.prod.outlook.com (2603:10b6:a03:455::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.181.8; Fri, 10 Jul 2026 22:24:40 +0000
Received: from DS0PR11MB7925.namprd11.prod.outlook.com
 ([fe80::60af:89a0:65dc:9c84]) by DS0PR11MB7925.namprd11.prod.outlook.com
 ([fe80::60af:89a0:65dc:9c84%3]) with mapi id 15.21.0181.014; Fri, 10 Jul 2026
 22:24:40 +0000
Message-ID: <ecd95f49-0628-427f-9891-a22202f41ac1@intel.com>
Date: Fri, 10 Jul 2026 15:24:38 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 09/10] x86/fpu: Allow restoring signal frames with larger
 xstate_size
From: "Chang S. Bae" <chang.seok.bae@intel.com>
To: Andrei Vagin <avagin@google.com>
CC: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, <linux-kernel@vger.kernel.org>,
	<criu@lists.linux.dev>, Dave Hansen <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>
References: <20260615193716.1843340-1-avagin@google.com>
 <20260615193716.1843340-10-avagin@google.com>
 <a4cd65c6-da2f-4ea8-96d0-993abde004e5@intel.com>
 <CAEWA0a47n5VUKsMTOOuXMwOZgPDMAt+1kBzbHLELAaK7oc8OkQ@mail.gmail.com>
 <358834b6-86da-4f7f-b2b8-cda31663682d@intel.com>
 <CAEWA0a7_5++M+aqpnzxK0PkiiaS=hT1cCBrEKYhFMydzxFC3yw@mail.gmail.com>
 <b3ecd9ab-fc00-4e6e-94b3-9f7c351edc97@intel.com>
Content-Language: en-US
In-Reply-To: <b3ecd9ab-fc00-4e6e-94b3-9f7c351edc97@intel.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY3PR05CA0031.namprd05.prod.outlook.com
 (2603:10b6:a03:39b::6) To DS0PR11MB7925.namprd11.prod.outlook.com
 (2603:10b6:8:f8::18)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7925:EE_|SJ1PR11MB6276:EE_
X-MS-Office365-Filtering-Correlation-Id: cfaf1ee6-cdee-4128-9274-08deded20886
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|4143699003|56012099006|3023799007|11063799006|6133799003|22082099003;
X-Microsoft-Antispam-Message-Info: PZVoQme8wODQUL+3g3Ha7LTAfHHsovTW5iQqlw3liCgLJPU0qMGP4YE3q5rJD3Zl/VU1Uet/2uISEdrUNmgze0lGcDPMUHM92iRbPW9PbLzNnJCiLrwxFN3O4acSdbEL0k+jjqzqnBPdmEWA8o3MGn/UYXiDZ0pLpVa/I23PDlnCZhAkEmEcTQxkHV888wDBKC6HGH+DSX6m0ihZ3iLhkds2hRQF9aFA1wi9Icf2TtACAxAdJgdDok6T7cZDWss1dgUjLGurrki4jJHfZD++CpOjB/vkFYMqQ82aTVhB6DVs2YJtxjgreFXhyHVEktJuYSCqITIgj0UwhkJIJoOuyWG0O18DyPpu8KNZCvjuxxdBlspRk4AbJEjcsvoooXpkUTFlBM7sCCC/yUVCwHo8hMjwufXx8DNLGTbvfTsg5xN03QZFL3KCoOHCmxuklNQA3GiW7nesJwfb071a6y5qCd+XZFWFJY/WmteLHPbNGtYldCc9J3VcnjN3PBhA5JfEQKa5XQ2lE1ZWFkQpUr3fV21zL7IqT1RyQyPKw5MuwKYUUtqgLCiWz/5RBBCxnhtbAvDCbyX69s15EQ61Q5Xjmfl0btPS4hFuwBSGYM3X+Wgj5qdU73IBZiXS4qyKzhkt/SK67WvR8Ax7nD+BB5GAw8gtj+iZb7ZULwiUvFZJRFY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7925.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(4143699003)(56012099006)(3023799007)(11063799006)(6133799003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bDJsQ0tPdjBjVzRJcjhrRVJNQ00rQis3Uk90N3JLcmdmNDdlYzFvYWJXeVZN?=
 =?utf-8?B?VVpQN0t0N2pBSnE0L0tTYTIwOHNYOEpoYU1aUHNoTk1SK2ppMFArTStJMHU2?=
 =?utf-8?B?b2pjbi9VUFhGVkEvNG4yT0dCS25CN2ZmRUV5RnVDMjVOQnRVdERHN0pkbkVZ?=
 =?utf-8?B?UmtRRENTZmlRcGh1R0dFUUNacmEvdVNGTDFERlJpa0pGa1drRHdBcmltdzhU?=
 =?utf-8?B?N25vM2FWY2E3bnd4N2ovY0pSeXV1aGJEZkdQeWd6TThhUXUzSTdKNGtPcmdP?=
 =?utf-8?B?UUJOUktaV3Z4TkRiUjNpdjF5RHZmbEtKUHFMUzQ0SStMWkttV1htdVVHZlAy?=
 =?utf-8?B?MHVJNUdLUGJjOVZFUHdUcVJiekhzczB0bFpYbUV1VHBtMFRCbS8rbEpORkJh?=
 =?utf-8?B?MC9oV1BZK3EzeTIwMmJ5MVk1Nm5wTElWdHRzSDlEcG50c0kvZG1aNElya3hI?=
 =?utf-8?B?OTQ0WHJVUThCdy81aGMxUDZ1QzRmeFd3dDY3a0ZYK2VBRFRnTFdXYmo4ZVlN?=
 =?utf-8?B?VTEyRjZpYVB2dTZEY01MSGc2clA2MFBsUWdqZWpBS3Ztend0VHJraFF3dkx1?=
 =?utf-8?B?S1F0ZFkxL2RZa3lhRmU3Mk0wVHdwdE1nV3BVYnUwTUs1UmhlSXRGa3czMWtF?=
 =?utf-8?B?dTZjbHFqbHdLQWJ5T1ExWjdIcnU2aDZCbWZKN0NhTnZrenc2NHRQR281ZENT?=
 =?utf-8?B?cGZybDZrL3E3bEsrUmxldUNkQXo5SU9SRkxacjNBcnNrSisxYWsxTnFkWXBX?=
 =?utf-8?B?dkVSaFF0VW1qWmVxWkRMZlBaRkJGSWM3RDk4ZzB5UFBHczVrWDdwOEtFQnEr?=
 =?utf-8?B?V2o3eWtwWlh2eGIzdElVMEZnQ1pwc2dHK0xtb25MV1dRdjFqTnp4MnlCbDdN?=
 =?utf-8?B?N2JzdGZZNXpKSWYvQlVjUmF4ZzIreHVvNm1neVpOTFFnV1ZSQ1Z5MkFyYThi?=
 =?utf-8?B?VGJIQnF5MFZDZmlxNmVzWUVXcUNwQitubDA3b3ZraG83NzdQR05jUEhNYUZh?=
 =?utf-8?B?U0YxM1pwTnJ2bTRWVElhWDlQaUhOQThGOXBHMjV4cGZVRUNLV0M3TCtmZW03?=
 =?utf-8?B?UUpwOWUyVnl4ZkxtSHJQdDI5QWJOQ056Y1dOcWszRC8vQlMwbVNuby9KTXU0?=
 =?utf-8?B?TlVXWWRVTjdmNGEwNUVIL01hYjZGaW5xNnIvc1A1cjJwM0NPS0EyNE8vbjU4?=
 =?utf-8?B?ZmE3QjlZSGY2Y2dZdWRFZzZJalFXZWpkY1dtTm0reGFWWnVicVpvYVVpY0hZ?=
 =?utf-8?B?a2N0T0lTY1liUm5LbVpLWURJemJ0ZXFQMjFoNzhiaHhDdDBDb1o3b01XNzBu?=
 =?utf-8?B?N2d5ZURBMUM0WEl3c0ppQlRHVXFaMEJrUmRyWk1ta3NKQ0tQQ080RXpvRlhu?=
 =?utf-8?B?TVloMU5PUzFpd0FJMnUrTUgwVnlCcXZ2b1dYd1F5emdBNWlhMzgvWFFBWDhP?=
 =?utf-8?B?QjJBVlZHb3VCc0Q4WmpuOXpaRGhIOVNrbDBiMURiRGlQN01PU1A0cDY0WWNG?=
 =?utf-8?B?d0RCSkxYeFdQODRnMit2SXM3eVB3dVFTdThkNWZUUjNZK25xYzV4Wm5KOTUr?=
 =?utf-8?B?aGJaSitReExEL0ZzRXlBd3ppeFAweE5lY0lMQjFMa2Q3MVRzcFpwcUFFdG5W?=
 =?utf-8?B?WmNFeVJqbzk0eHdNOHNtRWI4cm0ra3NYTlg5c0lXdERwOFRFSTh5Vm03emcz?=
 =?utf-8?B?S0g4Sy9OMFpHUzdkYktxYW9EZExxb2JsU0MvV0hFOTNTYlFJK2owQXRkQmtz?=
 =?utf-8?B?MGcwRFE3UU1JVUhEYlhIYStGTWxUTHo4cmZqNkhsT0lQdVhLTjkwbTVVSjNV?=
 =?utf-8?B?Z2hxMUdmN0ppOHVsbkE1bFRMY083L3c5SGp3cDE2amVRbmphbDd1NTZ2Q0c5?=
 =?utf-8?B?VVJKckVoVXlWOHJGQ1UzRU82YkRCenFIWXEvRll0ajZGZk15d1o0REx4Skt0?=
 =?utf-8?B?OHJMWlBGVFpZZGRTOWhCM05wNmZlMW96cUoyeWx3YTU0WUhVazNmcWFzd3dk?=
 =?utf-8?B?TDdCVlNPSUVNR0xRT2ZPRWVCM3JxZyt3V2ZBY3piSzdTaHMraW9jNytMdDlr?=
 =?utf-8?B?TlM4YWlzTU9rNEFlRmluWHJ2Q2xoM2o3VkdDaklhNmhtanc5Q29vdGJsam9I?=
 =?utf-8?B?bmk2ejl6WjhXb2pqekdJV3FMTGVpY3p3aTBoZjF4alBvM0ZJdC9KZVo1eC95?=
 =?utf-8?B?MSt3WFJrMDQ1THNyN29WQnV5REdta2hQNnFMVXh3cUI4eVJBMDB6MjRrUmc1?=
 =?utf-8?B?cUFuQVVFTHFOSUY3bVU3Mld6c3NBdUJrNGRnTm1QbzRPTGJXbG5kL0dRMG1C?=
 =?utf-8?B?K2x3b2tmSEhsWlhBZ3R5UTE3eGgzNjJjU3gyQm5GckRBQXYwMFNoUT09?=
X-Exchange-RoutingPolicyChecked: WlLDNYuI6cjCynal7l3NCbBbzFZbd5ILrNcmWr3kSRqojgCxHrCJK07m/+acycoDs3OGHCQVrThpa+/DUSFvniMm0/8ccK8DKPA9w7q9BBoJTh1EfPNCYkUcJieEVJVEQGcoc+nAc4ripMGlDz3xoetqqECm4oeassorh8ydfLfEL9IPPzXYgA15InXofzXKO8vaY1De2pL7BoIC8gsoVEI8q59WuTq8vsRGSGJX2xFyUUd3I4ZLaAFeoBbqOB6s2rFO8POWuYv5JIQeDJGzmKuFgJZwTeGVEzh852N5A0XIHNUlNEG3lKfWESXhITlJ1J/Kqpi/yP2AbkapXwyeWw==
X-MS-Exchange-CrossTenant-Network-Message-Id: cfaf1ee6-cdee-4128-9274-08deded20886
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7925.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Jul 2026 22:24:40.6573
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2cI083pQj87KDOC/K8uKjn/O3hC8xxU4oAPCDZlJxw8SXBUpoU3YZSNVJHTiYDYhNNgn9k+chnpiAdUCrAMfvIStD2wJm9yDRjN49vfldY4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR11MB6276
X-OriginatorOrg: intel.com

On 7/9/2026 2:14 PM, Chang S. Bae wrote:
> 
> Assuming the target task has never touched the dynamic state, if fx_sw- 
>  >xstate_size > fpstate->user_size is permitted, while fx_sw->xfeatures 
> is still used directly as the XRSTOR RFBM, I think it may be possible to 
> trigger an ugly #NM in the kernel along the way when 
> CONFIG_X86_DEBUG_FPU=n. If CONFIG_X86_DEBUG_FPU=y, xfd_validate_state() 
> could guard this by clearing the bit as part of its consistency check.


Bah, I should have doubted myself how the debug option could alter the 
behavior. No, it only emits a warning out if it detects an inconsistency 
between the RFBM and XFD state. So a screwed sigframe could still 
trigger an in-kernel #NM during XRSTOR regardless of that config. The 
relevant text from SDM Vol. 1 Section 13.14 says:

   If XRSTOR or XRSTORS is loading state component i and bit i of the
   XSTATE_BV field of the XSAVE header is 0, the instruction does not
   generate #NM when XCR0[i] = IA32_XFD[i] = 1; instead, it initializes
   the state component normally. (If bit i of the XSTATE_BV field of the
   XSAVE header is 1, the instruction does generate #NM.)

Thanks,
Chang
