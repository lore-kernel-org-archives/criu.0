Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89853F0A94
	for <criu@lists.linux.dev>; Fri,  7 Aug 2026 15:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=192.198.163.11
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1786118210; cv=fail; b=SizMOx9bbdumaW4Gv5xpiBJ4QOd2C4WmK+lk0YD49JKk6rQA/sikB5vicur/yYdddoyC6GbBDcNhC+nDPdo8tC1GuimS3JFNRKUmcSbH31s58tLpX0cZpunUXezFBbRYPMeRpcwxFLWwHwgW/q9CLQUuwtw5c/5Je49Uyc0As0E=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1786118210; c=relaxed/simple;
	bh=Ix8R86wa/i9ZHsMHCWDPqf9gakpYoWDntk+6O+rAO0A=;
	h=Message-ID:Date:Subject:To:CC:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=ti9BszUAfrMX6yZDxwpova4Jnm7JOerh9L2+l8gf1czJ7wL3uTLRqB4nK+6BiWTYGpToKvj5DfCZZJc0tIpm8PukCl9y9hcxHXrHwFAhwXmJmwT7dLS3HPYAbTcMZA0RvW9bEo23HZWjSSU2lOIWg3B4ib8v0nFfSLvGcShxDuM=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com; spf=pass smtp.mailfrom=intel.com; dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.b=OioW8skm; arc=fail smtp.client-ip=192.198.163.11
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.b="OioW8skm"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1786118208; x=1817654208;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Ix8R86wa/i9ZHsMHCWDPqf9gakpYoWDntk+6O+rAO0A=;
  b=OioW8skmZVOZx/Y6EADo6PqsQ1N9+IA7hfqDLfKiA3sHUTSYm8E/LZ0G
   8d8c/LR1AOw52Hx5m7/ouHuxC2s4NOeOPPmt7JKCxYc9ymsgicYDdrtvI
   WsGKIzmMuEVNfTordIhFW1fWbBvH2HTm6m9jaEeoon8spcFyj6ct4W181
   JCbBq6FcEWpd8DFGTEKUusqAV3LI3UqIkZF1JfRlo7FTYzYvLKaXKX+Xx
   a/IfINVchqwD6PrzBn3/ASxBEWzuJ16boC7ai5namjaLiJippZYnvxr9d
   Zk/Ec32+4SYUVIGdFSaWMpM9mJwhDjDP9x4Drrrddjtd8FPeWRdbc5WYd
   g==;
X-CSE-ConnectionGUID: hCaPxNQxQoe30auX4bv1Aw==
X-CSE-MsgGUID: mxzq+YqsQeONUOkBujfxag==
X-IronPort-AV: E=McAfee;i="6800,10657,11868"; a="97326996"
X-IronPort-AV: E=Sophos;i="6.25,210,1779174000"; 
   d="scan'208";a="97326996"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Aug 2026 08:56:47 -0700
X-CSE-ConnectionGUID: Z2Kbic1KT/iwPxdQXFUA3w==
X-CSE-MsgGUID: hLSm593aTwWcVoUJcA4LZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.25,210,1779174000"; 
   d="scan'208";a="300634575"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Aug 2026 08:56:47 -0700
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Fri, 7 Aug 2026 08:56:46 -0700
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45 via Frontend Transport; Fri, 7 Aug 2026 08:56:46 -0700
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.52) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Fri, 7 Aug 2026 08:56:46 -0700
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VxmOT/zgXedgrVvKDdNAmFlQiOyvilYNxEetwF7zm5y6uTEATcFiyYonB4bLkioosG/rWD79bOGbkOVQn+AwnFHoRd5Bv0hyqu5lSNIZ5Gj/noE5a39s4fuLlh+KHlOXdp7nsqyOvmryW3IfKZNiZPlPgF7vOM+HQmcCmQzdZxlzSGe9ohowJCUv0KKUL32JZSCcCJ98H0aT6YoCK9boY5lwSH9ktqEZrEVgSxbo1TN0BrJGjM5AQs4K1LkIKcxQgFNY+E6Iw6hAOv2GmfFZCuBGnI8R+3U5PAmXAwULKPTT+yKQy4LorgooKSVPx+wbQnnV71Zq+DonhcFOVwIOJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pOWBOW3LMyr1AqfxYfxlWPYPiM49HfqMQBov9hXCTZk=;
 b=hhTUdNduLU16VLEHf7FZmlRbUuOjXTVAjq0lUo+Ix+e1i1BvkqrdpW2/BvDg6bRQqa+rbkBxBsXYNNSUyddCEqTf5AHLbfA28JlL2Dl779RaV2SnEH6acCY0dkWdkpmbpyaQwkXkVp1NYGGuHvlwkVCGFpnJWqra5yc7M6pke4BM80/Tf0r025470Kha0Kw9ZTVlA3N0CNuUpKEsShsuUt/sT7yHo5XQuVJiQBab/Q5KXHs0MJ1/qXmujOhmYAb05b2e2UiqaXmcxunkYrcjGCh623d8VF4+T5R5ph7BDsn6zGoLv9k0QHKJwTO2tgOBEB0w73N1UR4FQ4LVN8XAtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7925.namprd11.prod.outlook.com (2603:10b6:8:f8::18) by
 PH8PR11MB6660.namprd11.prod.outlook.com (2603:10b6:510:1c3::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.292.23; Fri, 7 Aug
 2026 15:56:44 +0000
Received: from DS0PR11MB7925.namprd11.prod.outlook.com
 ([fe80::60af:89a0:65dc:9c84]) by DS0PR11MB7925.namprd11.prod.outlook.com
 ([fe80::60af:89a0:65dc:9c84%3]) with mapi id 15.21.0292.022; Fri, 7 Aug 2026
 15:56:44 +0000
Message-ID: <0be62adf-a225-4c35-b526-6b216355797d@intel.com>
Date: Fri, 7 Aug 2026 08:56:38 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 09/10] x86/fpu: Allow restoring signal frames with larger
 xstate_size
To: Andrei Vagin <avagin@gmail.com>
CC: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, "Ingo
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
Content-Language: en-US
From: "Chang S. Bae" <chang.seok.bae@intel.com>
In-Reply-To: <CANaxB-yGA+vy5TiKqAOfN82EeXEcgMWrKrYGx-A6Tw-hJ_GEpg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0116.namprd05.prod.outlook.com
 (2603:10b6:a03:334::31) To DS0PR11MB7925.namprd11.prod.outlook.com
 (2603:10b6:8:f8::18)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7925:EE_|PH8PR11MB6660:EE_
X-MS-Office365-Filtering-Correlation-Id: 8304cb8a-2180-4c34-24ab-08def49c7a6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|4143699003|18002099003|22082099003|11063799006|5023799004|6133799003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: OxXZKsj7HoQquHep6fPG6oZj7eONVpxbZxlBW8mm3lmNegI2IAI+uRpCgJU+zd0BPhKDhsXCXUujGatErR3P85Uqtd5BcZRyuFiaHV93nXrCnecmwwithHZwv0kOCqlrgh1xoM6PBPwwiPDPITiQA5HkMNXXzo9aXbHE4kRVc3pns2YnrA1+6+JNsUAFLdpEsbyllUlprvr8dSM7BPM/Dtn1SGFAoV8/tn5LoWwyAJyCLy0PUDmcSWQgqo/+7S/j5Iu5IrXS0j1Zx1AODoQAITl+6kYpl2H0xcLleGUVWqHd6RADrpj+AeUHwGa6tiG4I0GbBrTLc5HwS/msX0OsGwaGj5xHJcocr0PPOi6tmJyFtsU8gT1OI6g3iIS4pQFaq6MKISTyiMnUEwtj0JWuRgnujHu7IgxfxjHyCqfCPRmFbIeXpNdKO7WXckc9jw7FaaWSefvcgYAq1FdhDzcK4Fn7zfKnfhYx5G5m1frL/10jjse5RrSZSTqrOaxSFUWIAFnb6dzdaxImUCImPvQXkjb5001qYn4XRnxKu8M9fhj0w6oyRRw3uAmY6JRk7Aec4Zrf+WvhO5SIwZrl3ewzRr3SWcBFHuT7Ahjo7btpyElZr6qKxobhGZoE3QzaoP989JFA1vK6kWx+mlh3xlxWceGnob3UTDfve/DcZvRCeJM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7925.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(4143699003)(18002099003)(22082099003)(11063799006)(5023799004)(6133799003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YVgyOTJ5RnhQOEhidXZHYnpxOUo0QkJNN01ldmNSWVQ1empGWStBaVJCSjFt?=
 =?utf-8?B?b3lNdWxSQm9GS1RSK2o0N3QyTUt5RTI4ZWdwbnI0bmJITjJTazJkVkFtOTJG?=
 =?utf-8?B?eUJxYnRYV0VBT3VPd3ZtSkpZaktyTnN4VVJWKzZxTFdlb0pja1FsWGRWWXVP?=
 =?utf-8?B?Tm5hSnFpRGtVYU9RU3J0WWFFWHZyd25CZkdQME9tUWN3OFN5YzhKSFp6V2tU?=
 =?utf-8?B?UndLaHAvZFhjWExTbUw5WG1RQStJMElnTjR6NUxRYmNZT0tQdHRIT3JYRzVw?=
 =?utf-8?B?SlZxWGhPd3c5NkljcG9Fa1J6TnEyVm0rTG1CMUlvYVMyNGtuazAvdzlEY21k?=
 =?utf-8?B?N01PVG5xazdhR3pkSnczQlJYakVOZUxEUzFzV0UySGhMUnpzd3VXa0c1ZGtS?=
 =?utf-8?B?dUtQOHpGWFZLVm5qWmVBTElzMnExZUNyNXkxU1RIK08yYjdTNjJyYU9BTlVX?=
 =?utf-8?B?d0V4aUovcFZVREJ0Ykp0bjZKQ0YvOXBCVk5qTnQrd2JlYS8zTEpvR3ZtOUR1?=
 =?utf-8?B?anZBTHY2T1dCd3h0SkJJQ3hkbTVlSUJwSzVsL1pqMTJ3NUZNcGkrMEVMQUxB?=
 =?utf-8?B?cEFkMWdybE5TYUsvamtjS2lWaWZSbHRpYlRxVmpEdHVFR0ZzeWhXU05kOVU4?=
 =?utf-8?B?ZmhhZnowQWh3dHNKbElNSHE3ai9ncDRsMHJ2UldjeUhyaDZ5SEtrRWg2T1Ix?=
 =?utf-8?B?VUd5Ym1iVFBDTk90djJmR1JNV1YxNW5ZbmdmUnlZSTdoYU5yMkk4eWd0SjJl?=
 =?utf-8?B?L0luZmdINDdzNXpzdm1SN0M0UUtudGMwc3lLTzZVTkpEaStuQ1dRaEd3YTBP?=
 =?utf-8?B?aTEvaWdHd2l0VytidWFVNkdpS0Z6YVF4MTlQenpBK2VxeHVKMmM1cjZzNFV0?=
 =?utf-8?B?L05vdy91R3hMMGhHWWVZOXl6djZTK0JBVDZKckcwRG1xRjNYeWZqeStHMmdU?=
 =?utf-8?B?ODhZVkU1djJOaDdqamx0NHpMbXd4T1ZWelFPSy93TnJzUXlBc2kvSFpmVnE3?=
 =?utf-8?B?N0FvL2RIVnhjSnI3SHRLa1JBdGk3a2RnYktuTm83M3E3WGpRdDgvWmJEM2kz?=
 =?utf-8?B?RU1nQWNCRm5Mb3lCQzVmWCtQazV6MUtha1RpZm51c3RlaXRqV2FVSjFyMWF4?=
 =?utf-8?B?dUw4QmlEczlsWldmUnUyNjlaUUl6Z1E3c0llaURKU3RtRjNnT3J1bmIzQWc3?=
 =?utf-8?B?SnBGYkN5TlEwNDNYQ1RqblQ1dnhyS2o1TUVoUzBKVXlocXRqR3FiTDJjbzFs?=
 =?utf-8?B?ckFlRk5ZUDV0UW1qbWZYRVNYTGpQSC9VRWhPTEZjU2ZEZXVPcE0zNE1iTmRm?=
 =?utf-8?B?aXo1bzlzMWl3QUpxelZxajlDUHViVmdnOXF4cEtLcWFvSjRDbUdXVTBxOFhK?=
 =?utf-8?B?bnFyajlZRkFEMWlJc2ErV1ZGN2RqeHMwT0xiMjgwM3pnemtRUzdtZ09vZDJS?=
 =?utf-8?B?STdxMThybXZxTlRxYlJDaUhxdVNGTjhiNkgvem0zVGRjby9Sbm5XRGRqUlhL?=
 =?utf-8?B?N2E4NlY5UlQ2Tlk4eHdONTlHM210RTIyeXdTSlJ6elBPaXJPVHp4eDJwZ1hQ?=
 =?utf-8?B?YlBScXNPQWtpYnVCQktBQXkwZFRVS3FwSEl1THJCNlhBWXgzMmIrT3NUZGVi?=
 =?utf-8?B?WGRLaUVCSDBXWFJxNzJUT0ZWQ0laMUlZajFPQ0NjVXZIMWlNaVRXL3VGakhP?=
 =?utf-8?B?d1Vkc2VrR0lOdGlFRk5KQ1BaOTU4Z3Y5ZjhzQ2pNeVRXY2xSVTNIbXNxSUhH?=
 =?utf-8?B?OXJUbnl1M3RhKzJNS3lENlJrYTdJYnJPeS96SXNId3VpMmNoclZ0UVZTbWpG?=
 =?utf-8?B?Y1UwS2ZJZVVlUCtDTnRxaFFUc3dyQkFDN1QzSDd1SWNDM1hVcDZBSy9vZXdJ?=
 =?utf-8?B?bG5yaFZUSXIzS3k2VjRweStQR3ZrTktEUlM0dmNObUE2M0xid2tWU05MNDRH?=
 =?utf-8?B?N2RobWhYSkhDK1puOFcreHV5U1FjT2ZYc1M4WTNoa1krTSsxeENkNkd6aDlU?=
 =?utf-8?B?WFZxOVZKZ0o2YzdBUGVQMHR2LzZOZzBFQkpiNUh0VGV5a0haVE80cjE5bWkr?=
 =?utf-8?B?SWp3SnZtUG00cUxsdzJLM1N1aVYrV21JZjVnNVZDWHl6S0MySVBsR2VxcjAx?=
 =?utf-8?B?M213QWpPN21KSE5qWFN0NGZ5cjY4VDlxcFVSZVpFcUlpeVBTY1FoVTVUUjRC?=
 =?utf-8?B?NS8rUUpqMXlLdmRRL0dUcXRUd1FveG0yejgyQ01obTd2aHYwRy9XZDZDVk1Z?=
 =?utf-8?B?RENKTGRZbmEyNUJ3b0loSGpFNlFqZng0SUtsVTBidzBTbDNyTU9LUkptSHJN?=
 =?utf-8?B?dnBYWElyUVhkZWprd1JBK0tRbURiMmRUM1kxZXFqQ0RqS0xkc09VL2JCb3FN?=
 =?utf-8?Q?/F1C7Phm5NE0C9x4=3D?=
X-Exchange-RoutingPolicyChecked: qCMSxc1cr4Db5WKNVPVhVs2o7nd3eU2ohFDeCKfT8LWHFA30yYxK1XeGsvNvM9iMVmn0LwgJ2p944WAttIXbYk8aLqyDhAq5cSB3KwGW6cizOs25w03jaJqTHXcN8134PfyOTUnrS3GdxhGq4QA4fgWC4jC7JQcOreisAbuufjqRDwVMIpqFkCfRNRrJKqnBM+AJVN2KaFhUF3gcgDSLZYDSGqkB/ClsjelD9gbkdar6hW6mm1csa3R9mokauESS5nybuF9uEsVo/fqmkXXVaX1n5Y3JhV07ijIyN9bKQZ9AWdyhS1g2n5hNmHoUC23ZRla1AkTmsmIbdtQQgCuv4w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8304cb8a-2180-4c34-24ab-08def49c7a6b
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7925.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Aug 2026 15:56:44.3687
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0iwzWcfX6SCizy26uFRV/5RMyt0+psNRLScSybWQvhK+mqx10IRrGQJrN/3NdfZe9Izy025p+EqXUzl5ES3umK98lTsjVvmEF1d3pTwhyXk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6660
X-OriginatorOrg: intel.com

On 8/4/2026 1:30 PM, Andrei Vagin wrote:
> 
> We can do something like this in check_xstate_in_sigframe():
> unenabled = fx_sw->xfeatures & ~fpstate->user_xfeatures;
> unenabled &= xstate_get_host_group_perm() & XFEATURE_MASK_USER_DYNAMIC;
> if (unenabled) {
>          if (xfd_enable_feature(unenabled))
>                  return false;
>          fpstate = x86_task_fpu(current)->fpstate;
> }
The inner function __xfd_enable_feature() is currently invoked from two 
spots: (1) the #NM handler on the first userspace touch of a dynamic 
state, and (2) VCPU allocation when creating an AMX-enabled VM.

For the latter, this was a chosen approach for the simplest AFAIK. Along 
with the same lines, the ptracer path deliberately does _not_ expand a 
ptracee's dynamic state.

I would expect ptrace to be the first place to adopt such an expanding 
context injection. I'm not suggesting it at all; rather, the fact that 
ptrace does not do such suggests there has been a conscious effort to 
avoid adding complexity around XFD/dynamic-state management.

Given that, it looks less convincing without first demonstrating that 
this cannot be handled in userspace. More importantly, since this would 
introduce yet another way for expanding the XSAVE buffer, it deserves 
auditing possible side-effects.

Thanks,
Chang
