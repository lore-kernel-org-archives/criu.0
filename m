Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011051.outbound.protection.outlook.com [40.107.208.51])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB93C3750DD
	for <criu@lists.linux.dev>; Tue,  3 Mar 2026 15:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=40.107.208.51
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772552242; cv=fail; b=GfSi2xK3GCuDID6z0ZsN9fyfE8h7EU9F/9GjwcH2KsiLonk88gxsAJsAE75+nGkTuYjXeoqGBCiLcvzSS15eG6jAjuAxewHsyXxIyYoFWplt7y7g9UnF/TkogZWTHqIktazZ6cfDgpuqmmsVOpQobWYHiWhBlsbMmrTOJmIqz5A=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772552242; c=relaxed/simple;
	bh=CMBzdMtaOw5LQTLg5dLRcoxzhe173QYwky8f1vh7MOQ=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=fGkC1bh7RlwzkHgXuAiZUzCVV7Fn036GlZ39obpImPIsaL1iRrgVK5Crq4s6oU18PiqAuuyNfcUrwq4Mby1v2DN5AXgzQ54aQY3yxgjqnO/bT58DkIMk2KkGkOE/Qfbh+V6NDbzWABuZqZ758htvCXtgXpPJDJkmVqZR0U8hXd8=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=NOqKH2qx; arc=fail smtp.client-ip=40.107.208.51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="NOqKH2qx"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=USOauUHsKJJakoqId7KjFuIt9BdN/2wKQeHfcXVjWiXQbxKMFQOHRYlcVVVduYxGRzTvlJHLNhBoInCFhy7JDU4O9R+iJkY7zIDMQH/I6Qti+cpKu9meaA9S89BIA/TmjGcmLOm6+LxVg1uvDzkTRfBdn8zS0OKvqygUpotvY+kbT8ATHuxwsE9hZ0nTtwrg2XL0FhImOWjAtechauN0nHrg7pZ4d77cagx1XoZ4Y/p5buloxUqHVMHB8kbHgbw63gtdqP4WKUaM4sBZ0/KX5H9zAOd35VCU7GOYPmql9S9h1PAi+emx0FJu/IJhDF+OHVA7rtSEO6rzfP2ks1WCRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lp8FPoIPnwFZJhN0GOT0dMTdyDHPmGvEtXqh9xnLN3A=;
 b=aIlHTpCHgVC7+jzXBNDg8cqUeaKX00EH08rjKggMc5Hj+3dfeDQssd2XOTmMWRKVb5x1LJ3tyiyd6OYOz3Fo3Sh0ZN2/zNpbmO64TTCInMtGJkrt0wbjyXMsRdWPv+9PpLoFWck4KkdlfKHiaFBHtWEUY1OuRZklSFFme6wEPO8hl1Dj5p+n+palJEuY2kv2iR+G8kG82RlquDq2bQ31bDFLweLrXP+VETWVclh/N4tthQMTw0B7v/sLE2lExfBdGb3QrUnN0+MnL+nUt584raqoH+xi2jWVjDOe8KQtQVh5NxeSaeIbeaiyJt4ATFQE8n4FHnc0L6l1c83rxxhFsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lp8FPoIPnwFZJhN0GOT0dMTdyDHPmGvEtXqh9xnLN3A=;
 b=NOqKH2qxZiPbs6cSvIIYh3vYiuwkLqprwUDuU0qMjD5QG8X7Lr7XvbMeHjpMRej4pxVBv/GuLUKp8a2o3ih7zPcXHZFNHkKHncAi0swXmfKFVacDH/gNr/PmW3z810mB/mcs+x1+ujz8yosPOSffabCt3fqcPImKDOpmNSXaR6A=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by SA3PR12MB8000.namprd12.prod.outlook.com (2603:10b6:806:31f::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9654.22; Tue, 3 Mar
 2026 15:37:13 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%3]) with mapi id 15.20.9632.015; Tue, 3 Mar 2026
 15:37:12 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [RFC 26/26] plugins/amdgpu: Hack to work around GPU virtual
 address conflicts
Thread-Topic: [RFC 26/26] plugins/amdgpu: Hack to work around GPU virtual
 address conflicts
Thread-Index: AQHcomFB/DXGihpyvkqSjMR0WCyU2bWbuGtRgAEsRgCAAB230g==
Date: Tue, 3 Mar 2026 15:37:12 +0000
Message-ID:
 <SA1PR12MB81449E272657E24694A84D2EEF7FA@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
 <20260220120514.4540-27-tvrtko.ursulin@igalia.com>
 <SA1PR12MB814439C199122A178086D940EF7EA@SA1PR12MB8144.namprd12.prod.outlook.com>
 <50682a65-77df-4f2c-b1c2-4cbad5cd3afc@igalia.com>
In-Reply-To: <50682a65-77df-4f2c-b1c2-4cbad5cd3afc@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Enabled=True;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SetDate=2026-03-03T15:37:12.247Z;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Name=Open
 Source;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_ContentBits=1;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Method=Privileged;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|SA3PR12MB8000:EE_
x-ms-office365-filtering-correlation-id: 2d1dd711-46ea-4198-603e-08de793abd86
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|38070700021;
x-microsoft-antispam-message-info:
 dTRs7p0/aH2aCx+VgRL+RikgYnmkS8AzLw22f32YwbjcyP0SpmEEYMGKSKpQL/qDXU1MyaCzTOGJUBKr3fGtHty6GZzEPaUC7ffK0xUOzUUoHseztPVVUecmxvjy3Xop62QLxNIEa6QuWzka4TLgyJGXG1WTUZI9x/2jcGiQQ7ivFQh+29JQSVZtZvna9S0zRRGG2sctqY2ezQQtxHuC+ejGLOsoAgNcsYQ0LaMWWVXQr+MBqh2x3NwAxVVLVsO4ESYLuhJlAwmNLsb2fa9icV19y8zk6xUiPHt0HtvPtH3YPQod8fTijJxJzKItIFmNmyYNixPA1Ui7gTmovkHEjUi9sWRWgrlLpP19hCOtwfILnBHoF+XuXyP/BxZQav9hNM1UVF6kEVUucb1IjKcmWKVYpjBBXQl0s6avFMo+S5sNp8LL0IVq9ya2YRDK7lwLxJZ8DFNFrWT+1dnBCICjAaiPql2QpW9/bXSWrEGWfHBrRjQo9m3NjKPYOEEhz/Ht3MlV7FAXFVWRmjBBsmt4bUnu2b3483xKq2fTtwC6a8cXxd2byaBIgNhR4d6uMwB3VxZMjBFIr4BKzQImJ+5SB2oYfWqXcHwJHSvzCo0xwn3dcgB89F5UB4gXnqibHRGM/nVxG6nyMhso9ROlGIFbmb1FRZpRH2+0xh3Cu5V3/xIOu4KabnYogUdRW0jkVa9gdVT9hniKb+CrXpn13sLYpp40HqGO9+kXVdFxWFCo4To888qQRT/1f6aZLZzNtnSdbheK6nPvr2G9yjvSs4fGv66GDXOn8Gm6xDFoRgATuZE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?AxIGBYxg9snFO0kyXr9BqIOAM3xaEiq/q8zeNG1K6LcJxUuxF4HzivKclfP0?=
 =?us-ascii?Q?w5Bx1rozgNlnJOguyJ8ZQirXjG9tYEo2vJYoj2PQvvBvcdpUVznDNL0bXIpS?=
 =?us-ascii?Q?6YidduZ+IxR8ZVUR4ND0Z+kemys5AQttwHvyNUPF4NFsuGCs3cLHfXZUjTyY?=
 =?us-ascii?Q?WDVu5k0SeiGm83bSylmLFqKg6AHj+ki5Uiv83JeIkGw+JB3kRjTaASo2itA6?=
 =?us-ascii?Q?mrJkqTsBNeqxccnK7rb2TYy7fwJO/pdfWPw0tE+qMppRs38GRWiyaEvxgoRh?=
 =?us-ascii?Q?3rMLu9i9o1WR2f6aOEgW4mgw2jNVGEy2A+M8NEHG773v2FcRKNdvml3lR1gM?=
 =?us-ascii?Q?+TZYBlHbvGT0K9rk11t+7o/WSnupYav0oqLXRD6A6bXqYbbtElpLMBmknzpT?=
 =?us-ascii?Q?ZUwCSPUXQoVG7HDlS/CHb7dWj+uoFJIM5pLfs6yAvnFS626o9CrQNWiHkQL2?=
 =?us-ascii?Q?yS8MnTTlYDTWh/boIGFhWt1GedWdUNruNEk71YKo6wLbCTKSnf+q8QN7kSuA?=
 =?us-ascii?Q?Qp4Y0WRIXl+4vZJaI+0r6/gv5GATwcuiMxRQLNSvzhRTMiR6TlI5+UU+nVrV?=
 =?us-ascii?Q?6M78Az/zx33Zhfy25HTjVf3WXG+WsBvMNOOSScGoU4+Qct0sJxolTJhnE+yk?=
 =?us-ascii?Q?HEqCCb4TK5n6OyXzKxMy72dp2S0J5BfU/moCSdTVCFLxvmYsaGTH/uLqvwD3?=
 =?us-ascii?Q?MYJh6Khl4LPrKwBb1E3m9IWa3gxfFcWVllFnzR55Mi/XbCUbdfhfwl5b6aXB?=
 =?us-ascii?Q?izMJh/Y1gRxZTirg01noWOeZ+J/0BRE0p8QKXMyh8o6Yzy85XHMzwi2O107s?=
 =?us-ascii?Q?7Q37Ai7SU+fwbKoXHXB6s7HzWXm72GZ4kzNoi1kef8Uu21nYUx84BQHbXb+Y?=
 =?us-ascii?Q?fbWKUfmyU4umt5RycdZl2OtHS0O+jr4Z3+u7uwFLREjeapYMBNmXbAc+jV9R?=
 =?us-ascii?Q?WGF8WjngYf6ghF+4JKfMkGSqtp6xEE9Fk6ZWl5PmoIeOTfRWjblwXnGefPCj?=
 =?us-ascii?Q?SFcy1kbVBPK6x68+bqzStNOBK6nX/ChSopGDXkR3ZG6XWDD+HxzpSEDFap1W?=
 =?us-ascii?Q?J5yBuimcEKjcCXObIgfSlmnJGVeRGNXTGIbpbtgM6z+u9EaFE4U+HBZwhapp?=
 =?us-ascii?Q?IL6xQkHCL2eX8pVPuMTMxH6Xq1/IeUV3cwKkNAgQ14HYuCkP8RDVKz50UoTU?=
 =?us-ascii?Q?OA9maUJq4OVVDxFiixLKV2PfyjtRLCA6dhQ1gv9VOJ+4xTj6WDuAzHqagYog?=
 =?us-ascii?Q?lbpewLrTwEluwLKwowRvdqi5wQbHV8MPpx0KuMFZTsAWh5hE10cqFrh4Vghe?=
 =?us-ascii?Q?ywngiSP1549h3lHryN5715w0IELUdIaZWBEcI7/5djSpyWBONtIq8SttBLzD?=
 =?us-ascii?Q?Jk/Qgh4O+rzRrTR87rQtFe7NNg2JAsLof7uUrEotHEnsMXvxqlIdoeC/hMA+?=
 =?us-ascii?Q?1i0xB++mzXz+IiZt0YcgDGqHULf3pi62KOdxcpp6CLQQMkmcfte0D2CR09Um?=
 =?us-ascii?Q?K98YWW6p8B8OErYQTXO1ATPONBZ3xZ3YPqcJoSXkDTRiVXdXr/UGfxjsty43?=
 =?us-ascii?Q?oNPHh4Ss7GUasicfzDEuBTvba0cdQHBud9yOQF7lYW7NL1rEwXxWIvOcCN4v?=
 =?us-ascii?Q?vHXUbkryxMpVmZr12PsHhU4EDjh1FQzK4pDvtsBOzQEyHLZ11UFjnwSKfN21?=
 =?us-ascii?Q?5hRn9ILWQv61zUELk6/wjITog+F7d0DGnMhie5DVLryx8bre?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB8144.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d1dd711-46ea-4198-603e-08de793abd86
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Mar 2026 15:37:12.7535
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jDZUvG/v/wQsrdLvD/9Da7PsTsFtUNjDXVzeLpPcrZUsPnmHh7wUXZ2gUgy+dIT7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8000


> Yep, the tail of the series opens up many design questions. I am not
> suggesting to merge anything after 22, 23 the latest.
>
> Some of the design questions, and you do not have to discuss them, I am
> only mentioning what needs solving to make this work:
>
> Patch 21:
> Probably acceptable on it's own, even without new kernel UAPIs, *if* we
> say "Lets allow users to force restore on a single GPU system". Because
> why not? I checkpoint on my system, I can restore on my system, and if
> things go bad so what. Probably gated behind a command line flag like
> --plugin-opt=3Damdgpu:force-single-gpu-restore.

> Opens:

> 1. Does this sound acceptable?
> 2. Is there a way to pass plugin specific command line options?

Sounds acceptable to me. Plugin options are usually set as environment
variables, see amdgpu_plugin_init. But best to gate it behind an option
so we don't support restore in situations where later we have to declare
a failure due to topology mismatch.

> Patches 23-25:

> Patch 23 is not very useful on it's own. It's premise is that the 24
> (the topic of how to reliably handle VMAs) can be converted from a hack
> to something better. But I am not sure if that is the case. 25 is
> similarly a hack which may be avoided by rewriting the VMA handling
> completely.

> Opens:
>
> 1. Is there even a way to allocate shared memory at the point of
> CR_PLUGIN_HOOK__RESTORE_EXT_FILE? It cannot be done via shmalloc and
> manually via mmap crashes the process.

xmalloc works fine, but otherwise yes for persistent memory we'd need
to use amdgpu_restore_init

>
> 2. Even if 1. is possible, could it handle all scenarios, or perhaps we
> need to re-think VMA handling more extensively.
>
> For examples keying on offsets is not good enough if process has
> multiple GPU devices open. Some sort of the device id + offset would be
> required instead.
>
> Or should we save a more complete view of the VMAs during checkpoint
> time rather than building the metadata during restore.
>
> I will focus on the above questions next.
>
> Patch 26:
>
> Also a hack. I need to check if the order of restore operations can be
> shuffled so that it wouldn't be needed. For example can we afford to not
> map the BO in GPU VA space until after the content has been restored.
> That would avoid sdma_copy_bo having GPU VA conflicts. All objects would
> only be mapped as the last step.
>
> If the above is not possible we will need a way to initialize libdrm's
> VA manager with a list of reserved ranges.
>
> In closing, once the patches up to 21 or so are reviewed I can re-send
> that portion with a minor update or two. But the rest were just hacks to
> demonstrate what does not work and I will continue working on those
> until I have something more robust.

Understood. Good to have them around for testing but not to push. Thanks.

David Francis

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Tuesday, March 3, 2026 8:50 AM
To: Francis, David; criu@lists.linux.dev
Subject: Re: [RFC 26/26] plugins/amdgpu: Hack to work around GPU virtual ad=
dress conflicts


On 02/03/2026 19:58, Francis, David wrote:
> Patches 22, 23, and 24 are
> This patch is
> Reviewed-By: David Francis <David.Francis@amd.com>
>
> Patches 21, 25, and 26 somewhat depend on what the future plan is for thi=
s feature.
> Full support of no-kfd amdgpu with CRIU is going to involve changes to th=
e kernel
> interfaces that will replace the code added in these patches. If these ar=
e allowing real
> workloads to complete that would otherwise fail, go ahead. But if they ar=
e meant to
> be first drafts, I might want to wait until the work can be done properly=
.

Yep, the tail of the series opens up many design questions. I am not
suggesting to merge anything after 22, 23 the latest.

Some of the design questions, and you do not have to discuss them, I am
only mentioning what needs solving to make this work:

Patch 21:
Probably acceptable on it's own, even without new kernel UAPIs, *if* we
say "Lets allow users to force restore on a single GPU system". Because
why not? I checkpoint on my system, I can restore on my system, and if
things go bad so what. Probably gated behind a command line flag like
--plugin-opt=3Damdgpu:force-single-gpu-restore.

Opens:

1. Does this sound acceptable?
2. Is there a way to pass plugin specific command line options?

Patches 23-25:

Patch 23 is not very useful on it's own. It's premise is that the 24
(the topic of how to reliably handle VMAs) can be converted from a hack
to something better. But I am not sure if that is the case. 25 is
similarly a hack which may be avoided by rewriting the VMA handling
completely.

Opens:

1. Is there even a way to allocate shared memory at the point of
CR_PLUGIN_HOOK__RESTORE_EXT_FILE? It cannot be done via shmalloc and
manually via mmap crashes the process.

2. Even if 1. is possible, could it handle all scenarios, or perhaps we
need to re-think VMA handling more extensively.

For examples keying on offsets is not good enough if process has
multiple GPU devices open. Some sort of the device id + offset would be
required instead.

Or should we save a more complete view of the VMAs during checkpoint
time rather than building the metadata during restore.

I will focus on the above questions next.

Patch 26:

Also a hack. I need to check if the order of restore operations can be
shuffled so that it wouldn't be needed. For example can we afford to not
map the BO in GPU VA space until after the content has been restored.
That would avoid sdma_copy_bo having GPU VA conflicts. All objects would
only be mapped as the last step.

If the above is not possible we will need a way to initialize libdrm's
VA manager with a list of reserved ranges.

In closing, once the patches up to 21 or so are reviewed I can re-send
that portion with a minor update or two. But the rest were just hacks to
demonstrate what does not work and I will continue working on those
until I have something more robust.

Regards,

Tvrtko

> ________________________________________
> From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Sent: Friday, February 20, 2026 7:05 AM
> To: criu@lists.linux.dev
> Cc: Francis, David; Tvrtko Ursulin
> Subject: [RFC 26/26] plugins/amdgpu: Hack to work around GPU virtual addr=
ess conflicts
>
> During the restore process buffer objects are created and mapped into the
> GPU virtual address space to their final addresses, and then their conten=
t
> is attempted to be restored.
>
> This step is done by instantiating a libdrm instance and the associated
> userspace virtual address range manager. This manager is unaware of the
> previous address range allocations on the same file, which in practice
> means restore will simply fail.
>
> To work around it we add some retries to try different addresses a few
> times, but for a proper solution we will need to either add a mechanism
> for reserving ranges in libdrm va manager, or rework the order of the
> restore operations so that the buffer objects are only mapped into their
> final locations once their content has been restored.
>
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> ---
>   plugins/amdgpu/amdgpu_plugin.c | 10 ++++++++++
>   1 file changed, 10 insertions(+)
>
> diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugi=
n.c
> index 239eeebc5111..b2f192a80f65 100644
> --- a/plugins/amdgpu/amdgpu_plugin.c
> +++ b/plugins/amdgpu/amdgpu_plugin.c
> @@ -573,6 +573,7 @@ int sdma_copy_bo(int shared_fd, uint64_t size, int st=
orage_fd,
>          amdgpu_context_handle h_ctx;
>          uint32_t *ib =3D NULL;
>          int j, err, err2, packets_per_buffer;
> +       unsigned int retries =3D 0;
>
>          buffer_bo_size =3D min(size, buffer_size);
>          packets_per_buffer =3D ((buffer_bo_size - 1) / max_copy_size) + =
1;
> @@ -603,6 +604,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, int st=
orage_fd,
>                  return -EINVAL;
>          }
>
> +retry_src_va:
> +       retries++;
>          err =3D amdgpu_va_range_alloc(h_dev, amdgpu_gpu_va_range_general=
, src_bo_size, 0x1000, 0, &gpu_addr_src,
>                                      &h_va_src, 0);
>          if (err) {
> @@ -611,6 +614,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, int st=
orage_fd,
>          }
>          err =3D amdgpu_bo_va_op(h_bo_src, 0, src_bo_size, gpu_addr_src, =
0, AMDGPU_VA_OP_MAP);
>          if (err) {
> +               if (retries < 1000)
> +                       goto retry_src_va;
>                  pr_perror("failed to GPU map the src BO");
>                  goto err_src_bo_map;
>          }
> @@ -639,6 +644,9 @@ int sdma_copy_bo(int shared_fd, uint64_t size, int st=
orage_fd,
>                  goto err_dst_bo_prep;
>          }
>
> +       retries =3D 0;
> +retry_dst_va:
> +       retries++;
>          err =3D amdgpu_va_range_alloc(h_dev, amdgpu_gpu_va_range_general=
, dst_bo_size, 0x1000, 0, &gpu_addr_dst,
>                                      &h_va_dst, 0);
>          if (err) {
> @@ -647,6 +655,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, int st=
orage_fd,
>          }
>          err =3D amdgpu_bo_va_op(h_bo_dst, 0, dst_bo_size, gpu_addr_dst, =
0, AMDGPU_VA_OP_MAP);
>          if (err) {
> +               if (retries < 1000)
> +                       goto retry_dst_va;
>                  pr_perror("failed to GPU map the dest BO");
>                  goto err_dst_bo_map;
>          }
> --
> 2.52.0
>

