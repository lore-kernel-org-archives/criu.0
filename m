Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013034.outbound.protection.outlook.com [40.93.201.34])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C223DA7FA
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 16:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=40.93.201.34
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775837584; cv=fail; b=I45JdA4s2WJYCP3xrFewNV9cb2DC+yp05g7rN9HeI50++TfccvUX6dRyKutZL6vsS36Vgz9E5vnx1r2Ui/K8dWg5qAciJxZDMbWZcsjLv56ZO8mghRZNitCEPXmE7ZQhCIVWUEssyXUbpZTvj+Tc3fdn4fCdAiEigSQ1Pf2ziUc=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775837584; c=relaxed/simple;
	bh=211JbYOFY/D0yb7skXvKjGgwmerFpIMS6ZMdqUlOpws=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=Nn3lXWL2W3O3CfjK9zQVhDkVGoPjjf0zf0zLtYKNObhJG5l23i3L971OUg6UBrYKOx2ylN8QnksaK17VQ6UThqEj8e95RMhJJhKJS764uBsCdZX1//NDqp9O3yVZAg17nBI5HbWgU8SF6D/b5hBxAjlKFVkb5HEg2TjD8foD5As=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=qUZI+IGP; arc=fail smtp.client-ip=40.93.201.34
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="qUZI+IGP"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nA4iv18IImUrpzfSrqB7mzSeQfGEZDUtgKKAll86gFhRmIoMEFg7/e1FZxjvH3c6Jqi9Hl1hCQhf4M/ttrFsagE3zugswkQizsoqj45kqeSc3LgaxrfXrl5CTkpCQpR5v6OzI1+x9NbXy1y/sxah2Ola9519pK6D4mLi75mu/aWpBIEbeV23ilhJ/1q6JeOtZe7zuK0x9gpBssFjNgz3hH1NLEoUnmn2/cYnH26YTnqOmLI9giMfv/iUNYM1NlCU+32oWU17yYhLRCASsPaJ6vtgR4osSIpacWgzSTB+VJQ/AcKhTQIMZTi0c1JMnBqXv/ZW4AGGZmnPrzJL/eYBcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I4s4AzVeQ/jY0+yU30a5nSmGSJKGBzzwIvzRtv94+i0=;
 b=C5I7d2zsMAS7S4CSgvpVYYdt68iGvtklFSX/JOD67mO/Ax3UXbSEjOQwzh7tuzko0AFNEc14X0L9bFxB/eKR8edQZFCvw3n+Vf/PacNWzkKR+Zk5kc7BIbTmDtk0JxbawexqHOdBmtnMQioIZel5nIejbUNDVsgSpSUzy7dn6HzW5HIq9eGBvASAwcrarVO9wctSsVEjh9fxB6suqaZ3zS1grj4f/zDWjAQmQUS5SIeUCctTyJ9OPdQJoZ381Jtsa2Cz4+pros36yGwJU3wgBzN13oG0/PJjv4eRAw7jVcIrFYLQEqRsLGHd5Cfeo9rXRfd7tNBkT03O6L5m+PVi9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I4s4AzVeQ/jY0+yU30a5nSmGSJKGBzzwIvzRtv94+i0=;
 b=qUZI+IGPj9Hw3vzsM32hLyGKIPg8VeBPx0fuIKTGDSCTFyJK9CNd/rekAfpV/u2cKSayDLjfKHD5xBPuYR9Z7+LcUkaQZ4bSroLucOcS0aMArBFlH7GtCqE5lWBs48kffId6Y6WeH8AZqtgI8PjxLdSpIOXjUYdwq+9DgLIw8K8=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by SA1PR12MB8920.namprd12.prod.outlook.com (2603:10b6:806:38e::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9818.15; Fri, 10 Apr
 2026 16:12:59 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%7]) with mapi id 15.20.9769.041; Fri, 10 Apr 2026
 16:12:59 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [PATCH 0/3] Patches to allow amdgpu restore without kfd file.
Thread-Topic: [PATCH 0/3] Patches to allow amdgpu restore without kfd file.
Thread-Index: AQHcyPisPmLLX/mV4kaaU3k8nHsXrrXYb2WAgAAAsreAAAVCgIAAAmWP
Date: Fri, 10 Apr 2026 16:12:58 +0000
Message-ID:
 <SA1PR12MB81444AA6B671778335C34304EF592@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260410144509.738903-1-David.Francis@amd.com>
 <6774cb52-1090-40a8-b860-feb19d8dc1bf@igalia.com>
 <SA1PR12MB8144C2D74F85BD4C825B8F0AEF592@SA1PR12MB8144.namprd12.prod.outlook.com>
 <409eaf5b-1fe6-4195-93b8-7188026fa17b@igalia.com>
In-Reply-To: <409eaf5b-1fe6-4195-93b8-7188026fa17b@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Enabled=True;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SetDate=2026-04-10T16:12:58.481Z;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Name=AMD
 Internal Distribution
 Only;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_ContentBits=1;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Method=Standard;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|SA1PR12MB8920:EE_
x-ms-office365-filtering-correlation-id: a19a3f18-3928-4ffb-2521-08de971c087d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|13003099007|38070700021|56012099003|22082099003|18002099003;
x-microsoft-antispam-message-info:
 cbLei4upIZcn47SSqhurejFMlmVu8BW1qcaplsLx+VRwtXQKsS+DLG+GFcYsi7xO15/aQlq6MQlzJ7u6e5dP9UKEhtWo6/PqndUhQ/nUB0RFIiwh70Rvz55LyzZ3LOp5BiO7vXwGcbgb7gU0ljvJeeoT+sY5qrfsq6XM0ocDo2dUAQBoYCdUUkDCalwwxRRCrf1qcWAfaT5ZfMwdm0X2Mtm0E+2LnScj8xY6sxTZ8m0JHkEqkTfY/3b+r1Ntc0Feaixhe8U2YVQPWxw9YSJ3HyTQYpUadD0PmH+GunUh3q8GcYMLxlOelGMH20TutTOdxJjlRap6oy9GijU6PeoigfUnuq64kI/+qRn0Dmr1fBOvrvyuHOmMfuu39ZV5T2ISNp+g1v/hPtxmCtL72gzoWSebBTWXuELeglW0ONYLIsqN4f769cM1+DCfscWPvyb2b+vZ/TQ1K+2Mjkm0asETJML2zsL6FodcQQhdp0r6mVey4BJIVcvt0XsTe0/t7hqQyty/kpePv66MjYpSFuEwW3Jgxxlg+JCA7f2F3eubqSdq+aa2ihAzUKXzYErGZikDVVKomDAESqbU9IHZjayCI1KzIuIptEyCVXUqSDgnIvCFoaea/jaE9S+Gi0jTGhaXm9Vf7kMJBvc8sAoldnA8KnCfufWmucR0NLuBFpkzRoGsritl9LaQCH+11fJEVrHHd6x0UDFHbTP9bgtP1KI6t7sxML4Z1pb5wlZITHkvXyBzkh9LWHBt8dHVdNJrHeP+
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(13003099007)(38070700021)(56012099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?6iEhGqgAGvRqq5A3NGEYoLvSTVNKmynSE8WTlVR2Rgpy3/cn8EauKPAQemby?=
 =?us-ascii?Q?CnGS/hydI+nalJjwzy9b4VByK6hsMKJbOTZQGdl2zz/echKWIUruBvj8mZpc?=
 =?us-ascii?Q?nZjxWf7C5XO35qFPapUNopmPzPYqj6rGVLRqfM7aMMCh0shaU8l8nM/gjfo2?=
 =?us-ascii?Q?349weRnJqM8UlnggxTy7Lt/Rkwy1x1HggE/N0UrPth+wOFUARQhSEd5Lq8DI?=
 =?us-ascii?Q?NKE5rPlc3gp4mmHk95ov7aLiya+86TfRDjflEX3LWko8LWZBimXG+/bZKMnI?=
 =?us-ascii?Q?MbLFktFDkISsC0C3S+R8GpLI1dQKTiBE8d9EUYrof1A2xunxwblAkjSPrPlQ?=
 =?us-ascii?Q?QzK4ZQbs4BbG4Ay+f7Kf78VupS8M09f611yCrDuNrkVos8sBdiG05e4rNVIv?=
 =?us-ascii?Q?gUDm/UlxZxuvTnCJRi3MXrmfGC2KfJy/48igeo9yXrQXul9qFNn7YkS3pyp0?=
 =?us-ascii?Q?zmN8YSfYnKAndiWZFuuBoZRl1rGbbRrD5PU6uJy3gNkIeMgMHrwTP48PfVXa?=
 =?us-ascii?Q?IA4zcOauwQu1N89C22NucMLdDMfiu8vw3koDkkL+ku/U+lJgXUm2mahuTUXZ?=
 =?us-ascii?Q?RI3BiAV+mq+6GbETFZ4DzFgEox5vHQvVZVwUAwFpddTJnvTJs5YLmIre+wPz?=
 =?us-ascii?Q?YB8AyXQnQXZTAs4kETbSZbYmEzv8yz5W81MruZIoLlSS5SDf9Oj5Goopihrw?=
 =?us-ascii?Q?E7YlpOUFAySb5pJ6APZf9u8qxImSW7tJypxsza37E/73rx/u/vXVCz7nLVs9?=
 =?us-ascii?Q?/svXwufuLX81Uc1j58t8Jz3Up1JlRI9ggQaydYoNCYmBlp2lVCXDHXOaU63P?=
 =?us-ascii?Q?UC4O8cr0CROIZQgqkAOrdBWe487+cCUQYC5Gs34IiyVHLvUXM+vlYFibnPkn?=
 =?us-ascii?Q?l5JnLN17KFmE8IOLbS8CH6u4t1H2BpEnaa+SgfJoO5F4WLhaAt5as5KOBIJt?=
 =?us-ascii?Q?rOimCc9zikkZYyoBZviPcJOJYSeLSDBXqWTSUgk80XwLW7kdQUDHR3bmBW/K?=
 =?us-ascii?Q?YX4aZ5giUUh2gP8FnpBtg1+BE1cRbLbh3lcGGDw4S0ymFBA2+T8n0sui46tV?=
 =?us-ascii?Q?ZSYLHUzIngvYKWXYyo2QHxbJ7I6duS76OOXC6f0wrvFW8Ikv5r8cKlrOzRKc?=
 =?us-ascii?Q?6kZJ+QKJEPE9Rtuy5HoZ0zxXwLT15zyCTbjvecVDHnthaCHpwDyYjJqDAgQK?=
 =?us-ascii?Q?y6O2AMYIuFmnT0tCWgWPtqyq4nC75tab4xhT/djFTfGtzfdaplCzLaOpRLxn?=
 =?us-ascii?Q?rkoxUR2qkm3vTdgDyGDFo0Do/vd0HNnaIT2iA4yQP1vc9i/HHXGMNaW+E/hp?=
 =?us-ascii?Q?XsHCVL8riBUa1vNggWVhaZkFjuyT/aDqUXBJdbg9s3jP7K4mlLpYT3/Sq05a?=
 =?us-ascii?Q?qPCd8g4laY/D4bGu9D6/9rj5byD7Ufu6/va3FvhxineoKC7YOd+w+HDfZ71X?=
 =?us-ascii?Q?IALrfh6ZjziOS5zShSw9y4MNknfTBZO3tqn/3fyz5Rhv+O3wEG63lOu4P1Vg?=
 =?us-ascii?Q?bAWYcOFGSxVOdgrzUCNFBHGwhQdACdLLOSrmeTxHACYqpX4uxAHd1pESkNSq?=
 =?us-ascii?Q?hegn4CNZilmrtNVm9WPwral7uGmD/uV5NFL9Y/0gUh7Lh8gjxYKuV/H0JldE?=
 =?us-ascii?Q?E0pGminoeD/0F+h+uOennl5tXdVXoF0MngdIgP5KenBGAb1CjPbWxkaXwV1l?=
 =?us-ascii?Q?eKHFQ8BQCkHwdw4r1SdztUcYsXxBv9KxXDRwo46BofL88Hjx?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: a19a3f18-3928-4ffb-2521-08de971c087d
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Apr 2026 16:12:59.0057
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: afkzfYApWDNo1zrj9DxUtvTsEoN/idxSB+Q6GjSw9Os7WZ15Scik9pb3jYKdMmhI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8920


> I meant the first test case from
> https://cgit.freedesktop.org/~tursulin/intel-gpu-tools/commit/?h=3Damd-cr=
iu&id=3D24487611e08c753e73b3fc650ca85793bf053f4d
> ie. igt_subtest("open")?

Whoops, misread before. Yes, that should work

David

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, April 10, 2026 12:04 PM
To: Francis, David; criu@lists.linux.dev
Subject: Re: [PATCH 0/3] Patches to allow amdgpu restore without kfd file.


On 10/04/2026 16:46, Francis, David wrote:
> Haven't tested with having a BO created / mapped, but since that code sho=
uld already be in from the dmabuf IPC work, it should work.
>
> That's what I'm testing next.

I meant the first test case from
https://cgit.freedesktop.org/~tursulin/intel-gpu-tools/commit/?h=3Damd-criu=
&id=3D24487611e08c753e73b3fc650ca85793bf053f4d
ie. igt_subtest("open")?

Regards,

Tvrtko

>
> David.
>
> ________________________________________
> From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Sent: Friday, April 10, 2026 11:42 AM
> To: Francis, David; criu@lists.linux.dev
> Subject: Re: [PATCH 0/3] Patches to allow amdgpu restore without kfd file=
.
>
>
>
> On 10/04/2026 15:45, David Francis wrote:
>> These patches allow processes that have renderD device files open
>> but not kfd device files to dump / restore.
>
> The series allows the first/minimal test case from my IGT to pass?
>
> Regards,
>
> Tvrtko
>
>>
>> Mostly a proof-of-concept / baseline for future work since there's
>> currently no way for such a process to dump / restore its queues.
>>
>> David Francis (3):
>>     plugin/amdgpu: Add plugin to inventory even if there are no vmas
>>     plugin/amdgpu: Add topology dump file
>>     plugins/amdgpu: Make next_fd without kfd
>>
>>    plugins/amdgpu/amdgpu_plugin.c      | 113 ++++++++++++++++++++++++++-=
-
>>    plugins/amdgpu/amdgpu_plugin_drm.c  |  64 ++++++++++++++--
>>    plugins/amdgpu/amdgpu_plugin_util.h |   9 +++
>>    plugins/amdgpu/criu-amdgpu.proto    |   5 ++
>>    4 files changed, 180 insertions(+), 11 deletions(-)
>>
>

