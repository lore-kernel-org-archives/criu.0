Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010005.outbound.protection.outlook.com [52.101.201.5])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827CE374E4E
	for <criu@lists.linux.dev>; Fri, 17 Apr 2026 13:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=52.101.201.5
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1776432108; cv=fail; b=cSlZTKKbUVrRvoe6Woy6FyyTGYEbDFpryCtKX7Jfnm3ekRezRr5T3F6/7LkMU1/4HbjZ2WwfjOGM1cCC5cBxLuDBsvtqPR/hyp4ya8A280AMnYYvy0RepFZiAuxKaguBXllrO4TGR9DIvJ9XXL8PDEazUHc4ZCZDeYIXjvgqo/A=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1776432108; c=relaxed/simple;
	bh=JcuqUTuhv1LMmfW6BoeRX+BR7GpUl04dUzC5MAfjpQE=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=Tylt+pVHRvVwAjo05Zibq1W7x23oMoSnhnmdCrNUsfaVdpkhhRwn5JJW/YgQS+vByCCjam0xmLys6zFhl71mwIq1eRAevagzsYan48QJ9Y208B55geUkd2XaXhef7+jQHqKLylyJonigLpqYGF8MBRw/niclnMul3Wsn0E5NWG4=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=vW8BdWui; arc=fail smtp.client-ip=52.101.201.5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="vW8BdWui"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DI9sR/SkmBsm9bYqlJ+XLuNiTy4PCQ6LSKOu5VPW+7s4z9skMfwKjhR4imUmZhie7GI3F4yUaE8Z/2swiebWfVUvwE4dC8p/SIhQzF/kF/7wBBIcr4Pw18mrMzuiHFiXc1BQC6fOlR20yDrYigqH3QRhRBZ6rhE/T9OAcPkFstUPC8LC7nk7fkTBeHjR/dIuGCm3Wfh5eVIbLMizZV6SIuF3SRq63BprnGTFCBvIy9F2dzmeOOP6fKyXh64pYmlSB/VO228gu+sA/03Kkb5OoqbTyfMoZ2zQJVgHHc/VGKRJn7ug0qdbSqudwx4sjhwf6MVN3a8nx54QAKS3k+xkMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2DF3dC0ye5BlxCdi0wRKYAra2wM9pv/R1k0NzfV68Ao=;
 b=cX3jL3LFvYa44/omL4thWQG5o7YGYjDbRQowiZaG3T4rCYVxiS3qARFDSHZ/fS7b+WlSPpTMZPw7ujuysFc/fkPmfjRGDalZQUtCKDSK6jusp+nLytB0RQT3NYb5QMByM6BJKXD9O5OxnstbKNfrHpFJTiXfq6JGoeyaXhhsBKiuHcnr0FWL6snoqq7XFL3K9Jr+a6NN05CsqnXLmgjCuixEOytYKgJZO4/GkSr3r2IPbhs2qGNofyGIlydVANS5QSDiLcULDKKkoORtjhc7ufTA6HKzvCFIiL5PS8nhNTllYjnyn1QIJFrQF9JXoV9JrIL1xXK3py/qlcgtSFl7JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2DF3dC0ye5BlxCdi0wRKYAra2wM9pv/R1k0NzfV68Ao=;
 b=vW8BdWuirtI/j4S4sT8u1NbhipeliwTmSwXgW2H33xrcwwGO54j/s9PMJb/yxaUMXS+EJUldNRbhTyFXUarlWIU2nL6II2S664+PTIMruPyXxAPl0k0GcC36RSpWUTU2PICtkqJCqjRIFQ7eDP4GP60BLbW+qwhZqiLC2eGZrOk=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by MW4PR12MB6874.namprd12.prod.outlook.com (2603:10b6:303:20b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9818.17; Fri, 17 Apr
 2026 13:21:39 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%7]) with mapi id 15.20.9818.017; Fri, 17 Apr 2026
 13:21:39 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [PATCH 2/3] plugin/amdgpu: Add topology dump file
Thread-Topic: [PATCH 2/3] plugin/amdgpu: Add topology dump file
Thread-Index: AQHcyPiw+0XE6VAF+kySm1FOibVQRLXhz/UAgAA6rk6AAPa1gIAARu7n
Date: Fri, 17 Apr 2026 13:21:39 +0000
Message-ID:
 <SA1PR12MB8144AEFF3808F16D4FA60FDDEF202@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260410144509.738903-1-David.Francis@amd.com>
 <20260410144509.738903-3-David.Francis@amd.com>
 <8bcbfa6f-3836-4db5-824a-51c95f7502e0@igalia.com>
 <SA1PR12MB8144A5EA95A0C61DF9B24E67EF232@SA1PR12MB8144.namprd12.prod.outlook.com>
 <c454f975-1e51-4291-a4ab-9b960441ea2e@igalia.com>
In-Reply-To: <c454f975-1e51-4291-a4ab-9b960441ea2e@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Enabled=True;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SetDate=2026-04-17T13:21:38.609Z;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Name=AMD
 Internal Distribution
 Only;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_ContentBits=1;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Method=Standard;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|MW4PR12MB6874:EE_
x-ms-office365-filtering-correlation-id: 840ae5ff-93cf-4a26-9caf-08de9c844208
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|38070700021|22082099003|17002099007|18002099003|56012099003;
x-microsoft-antispam-message-info:
 qCOasK4RT54ZkBhrutaPpiKNd+phc6JNglCxQDtmMXi+947l1kWbkt8nM44FLtn89UFntpv16fP2O3mXjr5f5LnQCDqQCtbIF5hICDEDReykI8JASKvHW4mZVtJOXpF5O837KBHpiiAzdWRbF7xeTEqcGymWWoifIDBXAbjL2kaE6NGvwed74Zu3PnUWiiBvG1ieVdPZo9JexSAyxOSXSGcIboG9GBKNhFT+2GxPdLkCH1YxJz4uJNiDBM3gvpkX6VQXoQ7nVCa2M+GViT+PiNv3V0uIrnlBzCH+CGIncrTzP+sT5liGRmKB2GnAJYeHef1mPiV3OXhaHUPSK7S73ZUrLwOA5Hxn6nHezNRAzq1p5fmeNo7yk7tsH55gdZR1/BzUewShIXOeldC1k3TNNsepQb8/C4hBqfkfQ6ZLLkNBSOujQxMvd74PcLKR8AA4FFpPf3U2KzS3bpNk9UXMN0KOxlV/thE8AtsV6D/yLuu68dTEgG1UWu0Qk4rTcnk0O5lNI7/GIwJsnujl8Fvvmt7vOIMu6AsGmK8xq4NKxmfVdbH4sWFvkVPpyKyGJbGlnMYZIP83RsfWFgQ76NqDIzXEHIUIgh9pviORvSTJvS9PHt4KT7hNb3RkuQoSOODdIBmZiQIa3w8gDWQki6Z9e6X4rNPvek0zvVNOa+gY03gsZ0ppaczdKIaMJh2iTA1SqlcBCmG+R0GVCjXDPW2cG2N/RbD7krSG2pMQwXdLsPc6NYkcFydxt1mRTB2fGl/XLGdyEuR85emA0Tjhfsap6dcCBawNkmrF8u13TgRu7YY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(38070700021)(22082099003)(17002099007)(18002099003)(56012099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?2qC6t9+pBy/R1k6IbcxTGlC2qkusfIj9LORm9jr8Mk9Mgw/WRoOzp2njsb22?=
 =?us-ascii?Q?q79JDIWeGkekA2IbmICJNx38A+KDQd6PDMkUTq4Cb2A8ZKxaxw/DYltCdT8/?=
 =?us-ascii?Q?OXBZUx+9aWAYlXxVu0Ne8rMrLZzjbepnsmjJDGdLVdjmIyMNrDMQ3B1R8Qgl?=
 =?us-ascii?Q?zTiO1piUxUhLBPGeLGRXGFhtzPmJJuYKWVZq0pq9SdsDRWqlO7idccY5Skws?=
 =?us-ascii?Q?uwEkiHmpe6He5LEKcIBpeitrdtcNmlKX+WMF/pY5RbwxsbvDN/EpLi6kEGRw?=
 =?us-ascii?Q?4NI4HPGkADH2LMlpqacNsOr3vrY0Ng31cHFLZIVqW6nEhBIn14hiWP40pDxL?=
 =?us-ascii?Q?tLtYvWktiHOV9AbLCxoKND8qHIscKpB78Nc4dHsRhwFXy6AvTxE7Uejq/KQG?=
 =?us-ascii?Q?CpAHlVnC79Pzo9VilNPrbCL3M6K9MKJYQEoFqT+S4+XetquLZYFNLgpHn53K?=
 =?us-ascii?Q?/z1rG5aI5yCkTUxl+vkk+/PzH5kfYc5T+U3jfBn3UZ6swItFfEUHswaJJW0L?=
 =?us-ascii?Q?qPu0c3NHDiS25FIVwWT9XwscIe3CVZ+gL3OatNp0o3Lj3vhBOFStUVgtVq5+?=
 =?us-ascii?Q?6kra8wlNEdhX6HmgwaTocForv7nj5ZP5fplKYSb19H6mSV3VcLfJWSbW6Dxd?=
 =?us-ascii?Q?swagOlRA+8wSO9P0fmvCnoBq2CFswtp0lW/9K2i+sJ8yB61FADqM2bRdKRdw?=
 =?us-ascii?Q?JN7YGxDNAxv96i9Hl+cb8/U05H/F2gtTyR8oZAbOrJfS6/yFXVgJ71nB0UHx?=
 =?us-ascii?Q?EO63eE6Up6CSjyN6H5cvxHVlhLfnCwXA3DR/HvHXmZzElGGqEk2sNyJ/l/yI?=
 =?us-ascii?Q?v6kSDGR5WrogF55avife7JUFmQfmBQuhC9qAJ3ukE8QQj9VBIlXK0+jGEgs8?=
 =?us-ascii?Q?zI9TcTUVMUaHIsede4rWVx5GicEx90QGpwNwQUSxbjwFt5wLwVlbGguQZfO5?=
 =?us-ascii?Q?Q3OF9Jg0JLqptoXa5q8x0jym9PzAPHC3ipPVys3MCDFHDm5tOvfZmpcYxe5z?=
 =?us-ascii?Q?tVBtOCTB3FiTjNyUJbKNfF1mdpw+9wCRvgf+tYuijzTwqWrBvpGjeOrhimX7?=
 =?us-ascii?Q?96v4gtw6NXwh9dDnQjAwpKEgSSmE24ejYeTa1XenOhYV66AbjeU2fkwjbSSC?=
 =?us-ascii?Q?tJ3lMCZ8IJ5Qm75NyGoAK7UXXU7lkXPX7wDT8fDoVj4QGUTUQJaWHOK+XMzW?=
 =?us-ascii?Q?gIsw4ZqmINy1AO3it9zr3IssV/vEOXhBsExmENd1rCwfZDhtes+NcM5UcePK?=
 =?us-ascii?Q?XDa4i0csJk7zFDDWmmpcYv4Dpw5OkhKr99UTZ5fqkKMbYBucFNATPIacpTP2?=
 =?us-ascii?Q?PZ26W2hmkjMW2iAtIxA2IBPCq0wf+05wvtvkB3//EcHzPBYR2kcSQgEEPfis?=
 =?us-ascii?Q?b51vLRRqw7rPdvVu95Js9D506vOD40nYuumRslGFUBxhcJM3skVfJkiH0Thg?=
 =?us-ascii?Q?f2FpcA+aHK7Kxs/5tTX38sCFwfSzijVPo/BCSpFlsNBm9wEBtQtfKDRaU4S1?=
 =?us-ascii?Q?G2NtzKLMLclkv9qI1SdshagjFkbafbhEjS6hFLgtRFa759712vcV9gviXIQW?=
 =?us-ascii?Q?BfV1FTT6DOPp6yu2sIE4YVWUvZ/GK0XO8Rz3KZZKwdFyeAhu4BSIWnnRihex?=
 =?us-ascii?Q?RI9DOwKAdDkBziDRJFxIdv0NzwEZ8MpBGJ5kP/Ea/+29ibtlUA25cIARKHEl?=
 =?us-ascii?Q?F97yvC7VNPrhc0zRobgAD42F4dI+Mo3p/J9pDhPbSZ9lpMk/?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 840ae5ff-93cf-4a26-9caf-08de9c844208
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Apr 2026 13:21:39.0283
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8EMyFRQeIMHMubeQOE6Po0ZbROh7fDfKrAfO36EIz3b5Vb4W1miuppveoGYQErlv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6874

>>> Ah neat, but I am guessing the data comes from kfd? At some point we
>>> will need to bite the bullet and start designing uapi for an amdgpu onl=
y
>>> world.
>>
>> No, the data comes solely from sysfs in this case.
>
> But exported by kfd, no? Ie. /sys/class/kfd/kfd/topology/nodes/. I
> understand the goal is to migrate away from kfd which is why I wondered
> if it makes sense to add an image based of both internal and external
> kfd data.

I think current plans are to deprecate the kfd device file first -
/sys/class/kfd will continue to exist for a good while longer.

> In one aspect it is better than my hack of allow restore from a single
> to a single GPU system, although even there the gpu id is not stable,
> but on the other hand it does add an image format which looks like a
> dead end from a design persective.
>
> Hm, how does this patch handle gpu id changing across reboots?

It does the whole amdgpu_plugin_topology matching thing to find a
mapping between the old GPUs and the new ones.

The renderD minor numbers of the new GPUs determine which files are
opened to replace the open renderD handles. It doesn't really matter
what the gpu ids are at that point. To target a specific GPU in amdgpu,
you don't need gpu id, you just point the operation at the right renderD
file.

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, April 17, 2026 5:07 AM
To: Francis, David; criu@lists.linux.dev
Subject: Re: [PATCH 2/3] plugin/amdgpu: Add topology dump file


On 16/04/2026 19:26, Francis, David wrote:
>> Ah neat, but I am guessing the data comes from kfd? At some point we
>> will need to bite the bullet and start designing uapi for an amdgpu only
>> world.
>
> No, the data comes solely from sysfs in this case.

But exported by kfd, no? Ie. /sys/class/kfd/kfd/topology/nodes/. I
understand the goal is to migrate away from kfd which is why I wondered
if it makes sense to add an image based of both internal and external
kfd data.

> No urgency on merging this since it doesn't do much without more patches
> but also unlikely to cause problems on its own - if kfd is present, the p=
lugin
> will continue to make the same dump it always did.
>
> Review would be appreciated, thanks.

In one aspect it is better than my hack of allow restore from a single
to a single GPU system, although even there the gpu id is not stable,
but on the other hand it does add an image format which looks like a
dead end from a design persective.

Hm, how does this patch handle gpu id changing across reboots?

Regards,

Tvrtko

> ________________________________________
> From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Sent: Thursday, April 16, 2026 10:54 AM
> To: Francis, David; criu@lists.linux.dev
> Subject: Re: [PATCH 2/3] plugin/amdgpu: Add topology dump file
>
>
> On 10/04/2026 15:45, David Francis wrote:
>> The state of the source topology (the GPUs, CPUs, and links
>> between them) is saved by the plugin as part of kfd dump.
>>
>> If there is no kfd dump, we need to save the topology anyways.
>>
>> Do so in new file amdgpu-topology.img.
>
> Ah neat, but I am guessing the data comes from kfd? At some point we
> will need to bite the bullet and start designing uapi for an amdgpu only
> world.
>
> In the meantime, would you like me to review this in detail to perhaps
> have it merged in the interim? Although in that case backward
> compatibility gets more complicated.
>
> Regards,
>
> Tvrtko
>
>>
>> Signed-off-by: David Francis <David.Francis@amd.com>
>> ---
>>    plugins/amdgpu/amdgpu_plugin.c      | 84 ++++++++++++++++++++++++++--=
-
>>    plugins/amdgpu/amdgpu_plugin_drm.c  | 64 ++++++++++++++++++++--
>>    plugins/amdgpu/amdgpu_plugin_util.h |  9 ++++
>>    plugins/amdgpu/criu-amdgpu.proto    |  5 ++
>>    4 files changed, 151 insertions(+), 11 deletions(-)
>>
>> diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plug=
in.c
>> index 89ab10dac..1e9785440 100644
>> --- a/plugins/amdgpu/amdgpu_plugin.c
>> +++ b/plugins/amdgpu/amdgpu_plugin.c
>> @@ -91,6 +91,9 @@ int current_pid;
>>     */
>>    bool parallel_disabled =3D false;
>>
>> +bool kfd_dump_complete =3D false;
>> +bool amdgpu_topology_dump_complete =3D false;
>> +
>>    pthread_t parallel_thread =3D 0;
>>    int parallel_thread_result =3D 0;
>>    /********************************************************************=
******************************/
>> @@ -189,9 +192,14 @@ int topology_to_devinfo(struct tp_system *sys, stru=
ct device_maps *maps, KfdDevi
>>                devinfo->node_id =3D node->id;
>>
>>                if (NODE_IS_GPU(node)) {
>> -                     devinfo->gpu_id =3D maps_get_dest_gpu(maps, node->=
gpu_id);
>> -                     if (!devinfo->gpu_id)
>> -                             continue;
>> +                     if (maps) {
>> +                             devinfo->gpu_id =3D maps_get_dest_gpu(maps=
, node->gpu_id);
>> +                             if (!devinfo->gpu_id)
>> +                                     continue;
>> +                     } else {
>> +                             devinfo->gpu_id =3D node->gpu_id;
>> +                     }
>> +
>>
>>                        devinfo->simd_count =3D node->simd_count;
>>                        devinfo->mem_banks_count =3D node->mem_banks_coun=
t;
>> @@ -238,9 +246,13 @@ int topology_to_devinfo(struct tp_system *sys, stru=
ct device_maps *maps, KfdDevi
>>                                if (!iolink->valid)
>>                                        continue;
>>
>> -                             list_for_each_entry(node2, &sys->nodes, li=
stm_system)
>> -                                     if (node2->id =3D=3D iolink->node_=
to_id && maps_get_dest_gpu(maps, node2->gpu_id) !=3D 0)
>> -                                             link_to_present_node =3D t=
rue;
>> +                             if (maps) {
>> +                                     list_for_each_entry(node2, &sys->n=
odes, listm_system)
>> +                                             if (node2->id =3D=3D iolin=
k->node_to_id && maps_get_dest_gpu(maps, node2->gpu_id) !=3D 0)
>> +                                                     link_to_present_no=
de =3D true;
>> +                             } else {
>> +                                     link_to_present_node =3D true;
>> +                             }
>>
>>                                if (!link_to_present_node)
>>                                        continue;
>> @@ -386,6 +398,11 @@ int amdgpu_plugin_init(int stage)
>>        maps_init(&checkpoint_maps);
>>        maps_init(&restore_maps);
>>
>> +     if (stage =3D=3D CR_PLUGIN_STAGE__DUMP) {
>> +             kfd_dump_complete =3D false;
>> +             amdgpu_topology_dump_complete =3D false;
>> +     }
>> +
>>        if (stage =3D=3D CR_PLUGIN_STAGE__RESTORE) {
>>                if (has_children(root_item)) {
>>                        pr_info("Parallel restore disabled\n");
>> @@ -1552,6 +1569,7 @@ int amdgpu_plugin_dump_file(int fd, int id)
>>        if (ret)
>>                goto exit;
>>
>> +     kfd_dump_complete =3D true;
>>        if (!plugin_added_to_inventory) {
>>                ret =3D add_inventory_plugin(CR_PLUGIN_DESC.name);
>>                if (ret) {
>> @@ -1908,6 +1926,60 @@ int amdgpu_plugin_restore_file(int id, bool *retr=
y_needed)
>>
>>                pr_info("render node gpu_id =3D 0x%04x\n", rd->gpu_id);
>>
>> +             if (list_empty(&restore_maps.cpu_maps) && list_empty(&rest=
ore_maps.gpu_maps)) {
>> +                     AmdgpuDevinfo *ad;
>> +
>> +                     pr_info("No restore maps found, making them from t=
opology file\n");
>> +
>> +                     img_fp =3D open_img_file(IMG_AMDGPU_TOPOLOGY_FILE,=
 false, &img_size, true);
>> +                     if (!img_fp) {
>> +                             pr_err("Failed to find either kfd or amdgp=
u src topology information\n");
>> +                             ret =3D -EINVAL;
>> +                             goto exit;
>> +                     }
>> +
>> +                     buf =3D xmalloc(img_size);
>> +                     if (!buf) {
>> +                             pr_err("Failed to allocate memory\n");
>> +                             return -ENOMEM;
>> +                     }
>> +
>> +                     ret =3D read_fp(img_fp, buf, img_size);
>> +                     if (ret) {
>> +                             pr_err("Unable to read from %s\n", IMG_AMD=
GPU_TOPOLOGY_FILE);
>> +                             ret =3D -EINVAL;
>> +                             goto exit;
>> +                     }
>> +
>> +                     ad =3D amdgpu_devinfo__unpack(NULL, img_size, buf)=
;
>> +                     if (rd =3D=3D NULL) {
>> +                             pr_perror("Unable to parse the amdgpu topo=
logy message\n");
>> +                             fclose(img_fp);
>> +                             ret =3D -EINVAL;
>> +                             goto exit;
>> +                     }
>> +                     fclose(img_fp);
>> +
>> +                     ret =3D devinfo_to_topology(ad->device_entries, ad=
->num_of_devices, &src_topology);
>> +                     if (ret) {
>> +                             pr_err("Failed to convert amdgpu device in=
formation to topology\n");
>> +                             ret =3D -EINVAL;
>> +                             goto exit;
>> +                     }
>> +
>> +                     ret =3D topology_parse(&dest_topology, "Local");
>> +                     if (ret) {
>> +                             pr_err("Failed to parse local system topol=
ogy\n");
>> +                             goto exit;
>> +                     }
>> +
>> +                     ret =3D set_restore_gpu_maps(&src_topology, &dest_=
topology, &restore_maps);
>> +                     if (ret) {
>> +                             pr_err("Failed to map GPUs\n");
>> +                             goto exit;
>> +                     }
>> +             }
>> +
>>                target_gpu_id =3D maps_get_dest_gpu(&restore_maps, rd->gp=
u_id);
>>                if (!target_gpu_id) {
>>                        fd =3D -ENODEV;
>> diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_=
plugin_drm.c
>> index c1dfb2dd4..a4c650753 100644
>> --- a/plugins/amdgpu/amdgpu_plugin_drm.c
>> +++ b/plugins/amdgpu/amdgpu_plugin_drm.c
>> @@ -467,11 +467,65 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, st=
ruct stat *drm)
>>                return -ENODEV;
>>        }
>>
>> -     /* Get the GPU_ID of the DRM device */
>> -     rd->gpu_id =3D maps_get_dest_gpu(&checkpoint_maps, tp_node->gpu_id=
);
>> -     if (!rd->gpu_id) {
>> -             pr_err("Failed to find valid gpu_id for the device =3D %d\=
n", rd->gpu_id);
>> -             return -ENODEV;
>> +     if (kfd_dump_complete) {
>> +             /* Get the GPU_ID of the DRM device */
>> +             rd->gpu_id =3D maps_get_dest_gpu(&checkpoint_maps, tp_node=
->gpu_id);
>> +             if (!rd->gpu_id) {
>> +                     pr_err("Failed to find valid gpu_id for the device=
 =3D %d\n", rd->gpu_id);
>> +                     return -ENODEV;
>> +             }
>> +     } else {
>> +             rd->gpu_id =3D tp_node->gpu_id;
>> +
>> +             if (!amdgpu_topology_dump_complete) {
>> +                     AmdgpuDevinfo *ad =3D NULL;
>> +                     unsigned char *buf;
>> +
>> +                     ad =3D xmalloc(sizeof(*ad));
>> +                     amdgpu_devinfo__init(ad);
>> +
>> +                     ad->num_of_devices =3D src_topology.num_nodes;
>> +
>> +                     ad->device_entries =3D xmalloc(sizeof(KfdDeviceEnt=
ry *) * ad->num_of_devices);
>> +                     if (!ad->device_entries) {
>> +                             pr_err("Failed to allocate device_entries\=
n");
>> +                             return -ENOMEM;
>> +                     }
>> +
>> +                     for (int i =3D 0; i < ad->num_of_devices; i++) {
>> +                             KfdDeviceEntry *entry =3D xzalloc(sizeof(*=
entry));
>> +
>> +                             if (!entry) {
>> +                                     pr_err("Failed to allocate entry\n=
");
>> +                                     return -ENOMEM;
>> +                             }
>> +
>> +                             kfd_device_entry__init(entry);
>> +
>> +                             ad->device_entries[i] =3D entry;
>> +                             ad->n_device_entries++;
>> +                     }
>> +
>> +                     topology_to_devinfo(&src_topology, NULL, ad->devic=
e_entries);
>> +
>> +                     len =3D amdgpu_devinfo__get_packed_size(ad);
>> +
>> +                     buf =3D xmalloc(len);
>> +                     if (!buf) {
>> +                             pr_perror("Failed to allocate memory to st=
ore protobuf");
>> +                             return -ENOMEM;
>> +                     }
>> +
>> +                     amdgpu_devinfo__pack(ad, buf);
>> +
>> +                     ret =3D write_img_file(IMG_AMDGPU_TOPOLOGY_FILE, b=
uf, len);
>> +                     if (ret) {
>> +                             pr_err("Failed to write image file %s\n", =
IMG_AMDGPU_TOPOLOGY_FILE);
>> +                             return -EINVAL;
>> +                     }
>> +
>> +                     amdgpu_topology_dump_complete =3D true;
>> +             }
>>        }
>>
>>        len =3D criu_render_node__get_packed_size(rd);
>> diff --git a/plugins/amdgpu/amdgpu_plugin_util.h b/plugins/amdgpu/amdgpu=
_plugin_util.h
>> index 69b98a31c..ccfe30b49 100644
>> --- a/plugins/amdgpu/amdgpu_plugin_util.h
>> +++ b/plugins/amdgpu/amdgpu_plugin_util.h
>> @@ -2,6 +2,7 @@
>>    #define __AMDGPU_PLUGIN_UTIL_H__
>>
>>    #include <libdrm/amdgpu.h>
>> +#include "criu-amdgpu.pb-c.h"
>>
>>    #ifndef _GNU_SOURCE
>>    #define _GNU_SOURCE 1
>> @@ -59,6 +60,9 @@
>>    /* Name of file having serialized data of DRM device buffer objects (=
BOs) */
>>    #define IMG_DRM_PAGES_FILE "amdgpu-drm-pages-%d-%d-%04x.img"
>>
>> +/* Name of file containing the source device topology (generated only i=
f IMG_KFD_FILE is not)*/
>> +#define IMG_AMDGPU_TOPOLOGY_FILE "amdgpu-topology.img"
>> +
>>    /* Helper macros to Checkpoint and Restore a ROCm file */
>>    #define HSAKMT_SHM_PATH                     "/dev/shm/hsakmt_shared_m=
em"
>>    #define HSAKMT_SHM                          "/hsakmt_shared_mem"
>> @@ -115,6 +119,9 @@ extern bool kfd_vram_size_check;
>>    extern bool kfd_numa_check;
>>    extern bool kfd_capability_check;
>>
>> +extern bool kfd_dump_complete;
>> +extern bool amdgpu_topology_dump_complete;
>> +
>>    int read_fp(FILE *fp, void *buf, const size_t buf_len);
>>    int write_fp(FILE *fp, const void *buf, const size_t buf_len);
>>    int read_file(const char *file_path, void *buf, const size_t buf_len)=
;
>> @@ -142,4 +149,6 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE =
*storage_fp,
>>
>>    int serve_out_dmabuf_fd(int handle, int fd);
>>
>> +int topology_to_devinfo(struct tp_system *sys, struct device_maps *maps=
, KfdDeviceEntry **deviceEntries);
>> +
>>    #endif              /* __AMDGPU_PLUGIN_UTIL_H__ */
>> diff --git a/plugins/amdgpu/criu-amdgpu.proto b/plugins/amdgpu/criu-amdg=
pu.proto
>> index 7682a8f21..6e44e22aa 100644
>> --- a/plugins/amdgpu/criu-amdgpu.proto
>> +++ b/plugins/amdgpu/criu-amdgpu.proto
>> @@ -93,3 +93,8 @@ message criu_render_node {
>>    message criu_dmabuf_node {
>>        required uint32 gem_handle =3D 1;
>>    }
>> +
>> +message amdgpu_devinfo {
>> +     required uint32 num_of_devices =3D 1;
>> +     repeated kfd_device_entry device_entries =3D 2;
>> +}
>> \ No newline at end of file
>

