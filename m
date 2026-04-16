Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011038.outbound.protection.outlook.com [40.107.208.38])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F69E330324
	for <criu@lists.linux.dev>; Thu, 16 Apr 2026 18:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=40.107.208.38
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1776363997; cv=fail; b=bxZRXQUn/BG+TuRBT1tWXAZgDSWsUv5qefiOfeYPWyS1vSaqmNXmT3A6K5fmL5Slbs23s9W2rQWo1X+S6Nn/o+h0JUfV0eTQ71w6tzdgSTlb85n8OLmIWrAEdKkpn8bbX0hSW2lVaAjSBOLHT4SEW6fvPKR6OI4Mfs2cNSCtrlI=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1776363997; c=relaxed/simple;
	bh=v4bJUpdnyRLcRWe9h9GRnsaGb79CNMGmnYUegGlUNnQ=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=GZEorDmbxvJGd2n/i3xVv/diJF8o/5hL4gE/10q/sUOA+NuhRrsT715PEHcWqJHXTc5FW4c5JCRTQb+5yycNZMGTOwVpSYg5x18Ij38goBjKwFGRNynFpTXY7c4pfH+4R6od6wmaLI2SoZTOw3x4OWjFtrsR12O3iOrHZ9HB9h4=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=zFm9O3An; arc=fail smtp.client-ip=40.107.208.38
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="zFm9O3An"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ClGD+mVDR1j+iLMo+Khr+oxtLPftGI4zw1aBmPqjsUkad3pMIc6tnhu9vWqcuIk5LkGWpBpeJDAVJFiU9mEZz9f7CRcXkORACtnv4dwy9pPpOL8kBLPC/7nPUXP52B3c7HtOlJa6a32kRCi1bbPYPQcukVVYzpDzRi7gUiku3gWfxkY7HuYfDJIiGRnP0LIJGwxQSwXW4obatGXzABYWt4MZtwizAegcNtjs/jjoKRrRohMVZy1nPv/a+gKK4hmPHkfQoHXD8gar0XDptl2EGZxXJkwQ1yeRkcHTiMTec5yulDL7/pfnTYlycbtZ2sUnsrGNE2HNOAce/nah8zM4wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oeAWPLNDz0u0xmm52Gigd+d/Pfcrl827dPgxnn4YtdY=;
 b=T70UPfw7JJiWVCI9l4UciKy17Y4Di4tIx09wllo1TTYpc8eDeI/4eqGGkEuPKLBDPCoKE84cmQNTcindUHGreVIaU9x4ojcQ4uez5quOT13RdJy9yr9WOhvkop6lj1i5ICF7tLEJgOyjbeSP3Lr6C/l6QPSqEUi0HPMps2eAqhojmh9CP0IXB3BzGY366TMSGp0JZQ+oCXeQpECTr3Wl7WDQLJJMxhhoiHYFspIfcKFssVlgZmYoxudooWlFz5OCeJ9PzQTuq1DkqFFr/bsAOuduAbkb1wIdfAItpGUZPNaoKtX+K/Oz8Xki1YsxYPrEllOI4hkfQaDZ4AqQWptZMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oeAWPLNDz0u0xmm52Gigd+d/Pfcrl827dPgxnn4YtdY=;
 b=zFm9O3AnM1hQHkXyFuX4jEuq9DoawJUDYG7ccVvDpn75tB3YANebb9DnPOhFO67W5gPah7bbm+Qc2+UoEjIILym+rtujvnX/NMLacyGbW+OBN1n9RHPsMnguAuWRg15LdrsR/z8gmx4aGq95VyFZpxqY+plMkuJoboq7gcgQvEc=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by SJ2PR12MB7894.namprd12.prod.outlook.com (2603:10b6:a03:4c6::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9818.20; Thu, 16 Apr
 2026 18:26:32 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%7]) with mapi id 15.20.9818.017; Thu, 16 Apr 2026
 18:26:31 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [PATCH 2/3] plugin/amdgpu: Add topology dump file
Thread-Topic: [PATCH 2/3] plugin/amdgpu: Add topology dump file
Thread-Index: AQHcyPiw+0XE6VAF+kySm1FOibVQRLXhz/UAgAA6rk4=
Date: Thu, 16 Apr 2026 18:26:31 +0000
Message-ID:
 <SA1PR12MB8144A5EA95A0C61DF9B24E67EF232@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260410144509.738903-1-David.Francis@amd.com>
 <20260410144509.738903-3-David.Francis@amd.com>
 <8bcbfa6f-3836-4db5-824a-51c95f7502e0@igalia.com>
In-Reply-To: <8bcbfa6f-3836-4db5-824a-51c95f7502e0@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Enabled=True;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SetDate=2026-04-16T18:26:30.340Z;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Name=AMD
 Internal Distribution
 Only;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_ContentBits=1;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Method=Standard;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|SJ2PR12MB7894:EE_
x-ms-office365-filtering-correlation-id: 09b8b053-97c4-4151-9740-08de9be5aeb8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|38070700021|17002099007|22082099003|18002099003|56012099003;
x-microsoft-antispam-message-info:
 A/5HddUNiWNod/qUb9dVDjr/WOFsQICD1GE/CDMoNQXAroCVOZj5Jg9t8K5MDdBmdJIB1u8R/1KHUP4nApU0bpnCuHJJMTdOVVcRsHlcoLjqkBM41gIJPkzoUZHL9bwGmlJ4ASQFP1XJZRSwd09Xnw3+nEgpE4lmyf0sgcX2M8IxUYCK+IX6oGFL+F3aF3vkPukAoE3AhE8HzINJ4BF469E21yqoaW1umRIAg+VR3vbGlStVrT0wReR44R5/SS73d7Wv6wXl0f5Yr6vdQUGQ0VoMkq3/OssNnTTy6AM+3AKkW0GY3b+XXyg0bHDealJr+rh+gg0Su1ZIDvUlxgZvKFHNoTUJ5DBtQ9cvnau7MPLJsQwr9QSNWR0XayeUtaWGPDG6Gw0Pf6dXrdz8G/VzuTZJ0qIK8QaofCT05e4mg8S6k8iHssg1wfaltmNbdbc2OQta4DUTL9znRNvHzG/uZRfiMK0nkYA7K3Hk6rSudYchx0bevygc193SQssrZAQXUyyDK+75MlNyukPXX/f2bzZUB76UJ7CBzPgRZ52/enaeIbTu58Hvyab6xC3kDDlsP8xVCJXeBeinJbKolQJW7glXLJq1zJBz2I/0S8Ad1ckMPLBacN6jjJiVu2yhy2yvozh3J+SCqftm1O/gUyiHl6/jKBVZUr/91CD3Hz5MwdkLHKh+J4Fglzvz/jVdlja4PEYxz9psriYst1B0nFCkDoxoGO6eagY48edQ+R6WJ3n8zEfVYZ5ZHdNnSoJ6uKM2i1pRlPTsvK7T9/+pRkMwQVq9y3Kn/kCHyUkKqBoOwh4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(38070700021)(17002099007)(22082099003)(18002099003)(56012099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?WEuZLn+kYUmEqc+wVHZcA3REhmXSsZw/qyepGxdOmX61y/pflr4zOZne2fQE?=
 =?us-ascii?Q?Eig0U1xWRIlr2Rlk8owXvPq3FwNm/rK/gWDXeol3jZse99OspxKDB9HqhrP0?=
 =?us-ascii?Q?XpOtPK6VhJUeSktJFBe40BIWbL3kSy/vRd2nRYV0mMAgY682tRFUb0HbBzRg?=
 =?us-ascii?Q?6cKX00K+KaEe4XT4cBKt1E/cGJ+nGeEyeJTVATRd7QNCxHIWqvz2VQSfkQ1X?=
 =?us-ascii?Q?RLCn1B0dXumIj/vvWX562Za6nFM5sAlulMKmbnkpBqj1Z0Hif51yBCeY1kRh?=
 =?us-ascii?Q?BtiSiPCVIhlpLN7tedA4hnl10Nfk5q+fryajAGqeqrBZw8JMNrI7gbcWnuOq?=
 =?us-ascii?Q?ukDfZtFKmRxkYLI0KOqckG8KNCxay3lSU5UhoBBe/7Xv+fZ7yvCPxG4+FO+9?=
 =?us-ascii?Q?y520Ic6YqGaL00V6pF9n16GU5Jd8TGtI43WPJdXA1Zh2Zz8opT693IgN06ve?=
 =?us-ascii?Q?VjqQiFlhe0b0qop0DSY4PizXQXt+Rs1zDXJh+S6Qqw10Rwq1wyXtxAXVz9qY?=
 =?us-ascii?Q?UmPvMW6C59nKVz/hwAFiXSGsviN67sSyCuyAx7kTQeQUVxYf8O38SKlW4dAr?=
 =?us-ascii?Q?TGvnd0t5teLVRX2WrU9tpezc4OjuUkEgGa8Z7jPWiiXUGeJPUIf+tX4si4M+?=
 =?us-ascii?Q?bWzfGyAUYfrfP+e9+L7scmu4JKw1QpojbGIPlKTp4KcrBmt/048mLX19+Apr?=
 =?us-ascii?Q?Su/2JPs0D+vu+gTjWfkwdQIlADBmJyZ75FOZ9hCH1bEvmvtDjwQhNxxP4hYu?=
 =?us-ascii?Q?8pZAF2dAxYwYzhRjwiuv3KRnIZeNxjT2cuTwPXYH/1BzubRO9TKtlV6WQJMd?=
 =?us-ascii?Q?I7zs0fl2Hr8VGf4154QkcWp9I/K6GJVoEPcVoPIDJKvvP+v7CdE6rBzWSghK?=
 =?us-ascii?Q?TvC0vKbEgGVMv/74lFKA4BvDxkzspuslr5rN3yCc6RXm4ATsRuSo2U4tqqNp?=
 =?us-ascii?Q?IBGZLBeadgr+/54zURV6QBJuEUW6wfnFq3phuqSz9/RJnHMejRelmPKeLuZ5?=
 =?us-ascii?Q?jL4Ile0rtHNnZxJcGGr/QJ4yvLE88W977JedpAXI0tLwwkytDDbiXomPvWTh?=
 =?us-ascii?Q?xGGc4qHzz88d6l0ZxthErFEgDdOYiOpBc967TwU3SrMYcHeqM67gi3DxZ4Ql?=
 =?us-ascii?Q?46sRe/tcmsu4wVt7M9fRXJDAaTpBDOf8jgip9hSAtL1yREqQ0C5EAB/RSNEL?=
 =?us-ascii?Q?gLl6mWfwbKpU7gIUaI0u9L5kZ+bHcs7Iw3dSfAHzURfslIv+9OLZOlOTN+qw?=
 =?us-ascii?Q?9eNlMug4uD+iDepSD9iFjvjAWcbRlw9vgKPQBj0G7zZTeBBMPzbyJKeR/eUV?=
 =?us-ascii?Q?MwYrOUhhePhE8vQqTEQTEHe70fmS9vFBgjCbtGIPFXT4ufSwOS+hYMbiuH0v?=
 =?us-ascii?Q?V/Dwnsi2mV75WWgQRpU4AdLuGdmn10aVmHoIxKSgr8n9XtfiYyPdnnv9tVnm?=
 =?us-ascii?Q?zBxHzL1ACSrzkt/T2oCOPxrp9G+oKv0Ep0Y8uuBFq7wQF+tTY7CKgZrpgLtP?=
 =?us-ascii?Q?4ke8qngANH8F3MLx5N9ACRg/2EiG0LJeOv6IzFrrlkB7QYawGy6jTcReswLV?=
 =?us-ascii?Q?nFdkahjVhqd5lfdSFqoHZyq9SaCtnRcCZMTX3CzIwQhsZ2vbX0tBeRIPp/3S?=
 =?us-ascii?Q?Tk4f4VEAjcS4PttoZRiMbB1Nl2gVBuB9XCRORezvhhmqnnLiSdVs/LzuZCp5?=
 =?us-ascii?Q?gFto1Vm102YKfbBH+FX+41zlDl4jtFw+k8O69Ooht4EZ7SbM?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 09b8b053-97c4-4151-9740-08de9be5aeb8
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Apr 2026 18:26:31.4181
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: W1XUZkDizjTtd7n1bQKUZUN4BN196gMWuKp/wAxordZzcdAAaM7T1SS5AHaraQZV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7894

> Ah neat, but I am guessing the data comes from kfd? At some point we
> will need to bite the bullet and start designing uapi for an amdgpu only
> world.

No, the data comes solely from sysfs in this case.

No urgency on merging this since it doesn't do much without more patches
but also unlikely to cause problems on its own - if kfd is present, the plu=
gin
will continue to make the same dump it always did.

Review would be appreciated, thanks.


________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Thursday, April 16, 2026 10:54 AM
To: Francis, David; criu@lists.linux.dev
Subject: Re: [PATCH 2/3] plugin/amdgpu: Add topology dump file


On 10/04/2026 15:45, David Francis wrote:
> The state of the source topology (the GPUs, CPUs, and links
> between them) is saved by the plugin as part of kfd dump.
>
> If there is no kfd dump, we need to save the topology anyways.
>
> Do so in new file amdgpu-topology.img.

Ah neat, but I am guessing the data comes from kfd? At some point we
will need to bite the bullet and start designing uapi for an amdgpu only
world.

In the meantime, would you like me to review this in detail to perhaps
have it merged in the interim? Although in that case backward
compatibility gets more complicated.

Regards,

Tvrtko

>
> Signed-off-by: David Francis <David.Francis@amd.com>
> ---
>   plugins/amdgpu/amdgpu_plugin.c      | 84 ++++++++++++++++++++++++++---
>   plugins/amdgpu/amdgpu_plugin_drm.c  | 64 ++++++++++++++++++++--
>   plugins/amdgpu/amdgpu_plugin_util.h |  9 ++++
>   plugins/amdgpu/criu-amdgpu.proto    |  5 ++
>   4 files changed, 151 insertions(+), 11 deletions(-)
>
> diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugi=
n.c
> index 89ab10dac..1e9785440 100644
> --- a/plugins/amdgpu/amdgpu_plugin.c
> +++ b/plugins/amdgpu/amdgpu_plugin.c
> @@ -91,6 +91,9 @@ int current_pid;
>    */
>   bool parallel_disabled =3D false;
>
> +bool kfd_dump_complete =3D false;
> +bool amdgpu_topology_dump_complete =3D false;
> +
>   pthread_t parallel_thread =3D 0;
>   int parallel_thread_result =3D 0;
>   /**********************************************************************=
****************************/
> @@ -189,9 +192,14 @@ int topology_to_devinfo(struct tp_system *sys, struc=
t device_maps *maps, KfdDevi
>               devinfo->node_id =3D node->id;
>
>               if (NODE_IS_GPU(node)) {
> -                     devinfo->gpu_id =3D maps_get_dest_gpu(maps, node->g=
pu_id);
> -                     if (!devinfo->gpu_id)
> -                             continue;
> +                     if (maps) {
> +                             devinfo->gpu_id =3D maps_get_dest_gpu(maps,=
 node->gpu_id);
> +                             if (!devinfo->gpu_id)
> +                                     continue;
> +                     } else {
> +                             devinfo->gpu_id =3D node->gpu_id;
> +                     }
> +
>
>                       devinfo->simd_count =3D node->simd_count;
>                       devinfo->mem_banks_count =3D node->mem_banks_count;
> @@ -238,9 +246,13 @@ int topology_to_devinfo(struct tp_system *sys, struc=
t device_maps *maps, KfdDevi
>                               if (!iolink->valid)
>                                       continue;
>
> -                             list_for_each_entry(node2, &sys->nodes, lis=
tm_system)
> -                                     if (node2->id =3D=3D iolink->node_t=
o_id && maps_get_dest_gpu(maps, node2->gpu_id) !=3D 0)
> -                                             link_to_present_node =3D tr=
ue;
> +                             if (maps) {
> +                                     list_for_each_entry(node2, &sys->no=
des, listm_system)
> +                                             if (node2->id =3D=3D iolink=
->node_to_id && maps_get_dest_gpu(maps, node2->gpu_id) !=3D 0)
> +                                                     link_to_present_nod=
e =3D true;
> +                             } else {
> +                                     link_to_present_node =3D true;
> +                             }
>
>                               if (!link_to_present_node)
>                                       continue;
> @@ -386,6 +398,11 @@ int amdgpu_plugin_init(int stage)
>       maps_init(&checkpoint_maps);
>       maps_init(&restore_maps);
>
> +     if (stage =3D=3D CR_PLUGIN_STAGE__DUMP) {
> +             kfd_dump_complete =3D false;
> +             amdgpu_topology_dump_complete =3D false;
> +     }
> +
>       if (stage =3D=3D CR_PLUGIN_STAGE__RESTORE) {
>               if (has_children(root_item)) {
>                       pr_info("Parallel restore disabled\n");
> @@ -1552,6 +1569,7 @@ int amdgpu_plugin_dump_file(int fd, int id)
>       if (ret)
>               goto exit;
>
> +     kfd_dump_complete =3D true;
>       if (!plugin_added_to_inventory) {
>               ret =3D add_inventory_plugin(CR_PLUGIN_DESC.name);
>               if (ret) {
> @@ -1908,6 +1926,60 @@ int amdgpu_plugin_restore_file(int id, bool *retry=
_needed)
>
>               pr_info("render node gpu_id =3D 0x%04x\n", rd->gpu_id);
>
> +             if (list_empty(&restore_maps.cpu_maps) && list_empty(&resto=
re_maps.gpu_maps)) {
> +                     AmdgpuDevinfo *ad;
> +
> +                     pr_info("No restore maps found, making them from to=
pology file\n");
> +
> +                     img_fp =3D open_img_file(IMG_AMDGPU_TOPOLOGY_FILE, =
false, &img_size, true);
> +                     if (!img_fp) {
> +                             pr_err("Failed to find either kfd or amdgpu=
 src topology information\n");
> +                             ret =3D -EINVAL;
> +                             goto exit;
> +                     }
> +
> +                     buf =3D xmalloc(img_size);
> +                     if (!buf) {
> +                             pr_err("Failed to allocate memory\n");
> +                             return -ENOMEM;
> +                     }
> +
> +                     ret =3D read_fp(img_fp, buf, img_size);
> +                     if (ret) {
> +                             pr_err("Unable to read from %s\n", IMG_AMDG=
PU_TOPOLOGY_FILE);
> +                             ret =3D -EINVAL;
> +                             goto exit;
> +                     }
> +
> +                     ad =3D amdgpu_devinfo__unpack(NULL, img_size, buf);
> +                     if (rd =3D=3D NULL) {
> +                             pr_perror("Unable to parse the amdgpu topol=
ogy message\n");
> +                             fclose(img_fp);
> +                             ret =3D -EINVAL;
> +                             goto exit;
> +                     }
> +                     fclose(img_fp);
> +
> +                     ret =3D devinfo_to_topology(ad->device_entries, ad-=
>num_of_devices, &src_topology);
> +                     if (ret) {
> +                             pr_err("Failed to convert amdgpu device inf=
ormation to topology\n");
> +                             ret =3D -EINVAL;
> +                             goto exit;
> +                     }
> +
> +                     ret =3D topology_parse(&dest_topology, "Local");
> +                     if (ret) {
> +                             pr_err("Failed to parse local system topolo=
gy\n");
> +                             goto exit;
> +                     }
> +
> +                     ret =3D set_restore_gpu_maps(&src_topology, &dest_t=
opology, &restore_maps);
> +                     if (ret) {
> +                             pr_err("Failed to map GPUs\n");
> +                             goto exit;
> +                     }
> +             }
> +
>               target_gpu_id =3D maps_get_dest_gpu(&restore_maps, rd->gpu_=
id);
>               if (!target_gpu_id) {
>                       fd =3D -ENODEV;
> diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_p=
lugin_drm.c
> index c1dfb2dd4..a4c650753 100644
> --- a/plugins/amdgpu/amdgpu_plugin_drm.c
> +++ b/plugins/amdgpu/amdgpu_plugin_drm.c
> @@ -467,11 +467,65 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, str=
uct stat *drm)
>               return -ENODEV;
>       }
>
> -     /* Get the GPU_ID of the DRM device */
> -     rd->gpu_id =3D maps_get_dest_gpu(&checkpoint_maps, tp_node->gpu_id)=
;
> -     if (!rd->gpu_id) {
> -             pr_err("Failed to find valid gpu_id for the device =3D %d\n=
", rd->gpu_id);
> -             return -ENODEV;
> +     if (kfd_dump_complete) {
> +             /* Get the GPU_ID of the DRM device */
> +             rd->gpu_id =3D maps_get_dest_gpu(&checkpoint_maps, tp_node-=
>gpu_id);
> +             if (!rd->gpu_id) {
> +                     pr_err("Failed to find valid gpu_id for the device =
=3D %d\n", rd->gpu_id);
> +                     return -ENODEV;
> +             }
> +     } else {
> +             rd->gpu_id =3D tp_node->gpu_id;
> +
> +             if (!amdgpu_topology_dump_complete) {
> +                     AmdgpuDevinfo *ad =3D NULL;
> +                     unsigned char *buf;
> +
> +                     ad =3D xmalloc(sizeof(*ad));
> +                     amdgpu_devinfo__init(ad);
> +
> +                     ad->num_of_devices =3D src_topology.num_nodes;
> +
> +                     ad->device_entries =3D xmalloc(sizeof(KfdDeviceEntr=
y *) * ad->num_of_devices);
> +                     if (!ad->device_entries) {
> +                             pr_err("Failed to allocate device_entries\n=
");
> +                             return -ENOMEM;
> +                     }
> +
> +                     for (int i =3D 0; i < ad->num_of_devices; i++) {
> +                             KfdDeviceEntry *entry =3D xzalloc(sizeof(*e=
ntry));
> +
> +                             if (!entry) {
> +                                     pr_err("Failed to allocate entry\n"=
);
> +                                     return -ENOMEM;
> +                             }
> +
> +                             kfd_device_entry__init(entry);
> +
> +                             ad->device_entries[i] =3D entry;
> +                             ad->n_device_entries++;
> +                     }
> +
> +                     topology_to_devinfo(&src_topology, NULL, ad->device=
_entries);
> +
> +                     len =3D amdgpu_devinfo__get_packed_size(ad);
> +
> +                     buf =3D xmalloc(len);
> +                     if (!buf) {
> +                             pr_perror("Failed to allocate memory to sto=
re protobuf");
> +                             return -ENOMEM;
> +                     }
> +
> +                     amdgpu_devinfo__pack(ad, buf);
> +
> +                     ret =3D write_img_file(IMG_AMDGPU_TOPOLOGY_FILE, bu=
f, len);
> +                     if (ret) {
> +                             pr_err("Failed to write image file %s\n", I=
MG_AMDGPU_TOPOLOGY_FILE);
> +                             return -EINVAL;
> +                     }
> +
> +                     amdgpu_topology_dump_complete =3D true;
> +             }
>       }
>
>       len =3D criu_render_node__get_packed_size(rd);
> diff --git a/plugins/amdgpu/amdgpu_plugin_util.h b/plugins/amdgpu/amdgpu_=
plugin_util.h
> index 69b98a31c..ccfe30b49 100644
> --- a/plugins/amdgpu/amdgpu_plugin_util.h
> +++ b/plugins/amdgpu/amdgpu_plugin_util.h
> @@ -2,6 +2,7 @@
>   #define __AMDGPU_PLUGIN_UTIL_H__
>
>   #include <libdrm/amdgpu.h>
> +#include "criu-amdgpu.pb-c.h"
>
>   #ifndef _GNU_SOURCE
>   #define _GNU_SOURCE 1
> @@ -59,6 +60,9 @@
>   /* Name of file having serialized data of DRM device buffer objects (BO=
s) */
>   #define IMG_DRM_PAGES_FILE "amdgpu-drm-pages-%d-%d-%04x.img"
>
> +/* Name of file containing the source device topology (generated only if=
 IMG_KFD_FILE is not)*/
> +#define IMG_AMDGPU_TOPOLOGY_FILE "amdgpu-topology.img"
> +
>   /* Helper macros to Checkpoint and Restore a ROCm file */
>   #define HSAKMT_SHM_PATH                     "/dev/shm/hsakmt_shared_mem=
"
>   #define HSAKMT_SHM                          "/hsakmt_shared_mem"
> @@ -115,6 +119,9 @@ extern bool kfd_vram_size_check;
>   extern bool kfd_numa_check;
>   extern bool kfd_capability_check;
>
> +extern bool kfd_dump_complete;
> +extern bool amdgpu_topology_dump_complete;
> +
>   int read_fp(FILE *fp, void *buf, const size_t buf_len);
>   int write_fp(FILE *fp, const void *buf, const size_t buf_len);
>   int read_file(const char *file_path, void *buf, const size_t buf_len);
> @@ -142,4 +149,6 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *=
storage_fp,
>
>   int serve_out_dmabuf_fd(int handle, int fd);
>
> +int topology_to_devinfo(struct tp_system *sys, struct device_maps *maps,=
 KfdDeviceEntry **deviceEntries);
> +
>   #endif              /* __AMDGPU_PLUGIN_UTIL_H__ */
> diff --git a/plugins/amdgpu/criu-amdgpu.proto b/plugins/amdgpu/criu-amdgp=
u.proto
> index 7682a8f21..6e44e22aa 100644
> --- a/plugins/amdgpu/criu-amdgpu.proto
> +++ b/plugins/amdgpu/criu-amdgpu.proto
> @@ -93,3 +93,8 @@ message criu_render_node {
>   message criu_dmabuf_node {
>       required uint32 gem_handle =3D 1;
>   }
> +
> +message amdgpu_devinfo {
> +     required uint32 num_of_devices =3D 1;
> +     repeated kfd_device_entry device_entries =3D 2;
> +}
> \ No newline at end of file

