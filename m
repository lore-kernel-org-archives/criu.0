Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010026.outbound.protection.outlook.com [40.93.198.26])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4C6224B1E
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 16:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=40.93.198.26
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775837747; cv=fail; b=RgJ1tbwhJrRvixgQ6NR+FXJ0Ye5rTdjWlEOl89AuUXCnM/sPjNmxfjAi4SN1Y7K0UyaQZbJ9X62Uauy/BD9hgkyJfbd2oP1KebR3JijEQCQMUtvnDrIhJltilqt/MTad3C79dpVlVlOUl1Kko+CeBvrZQjH7j728/2fyEB/RWcA=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775837747; c=relaxed/simple;
	bh=34Y22FUwumpYJhqZAWjPHA3sIhpN62clGgSlWSsKPJo=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=AnDVX9YuHJuX9tomVSSghx+79aeE1/p7WsHaPdypuM59eJK7jiSIh8Cr2B7Lx+lgW4uQDSdDajvUI19X9LStTuLdJgTToD3ZMXlKlXftdpghqVt0JKXviUlPy7CBWNO8VECGdF8m26051eLWlIWuwJlYQgTloAAqNZ8gam8g0CY=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=B9Tn9u9K; arc=fail smtp.client-ip=40.93.198.26
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="B9Tn9u9K"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iR3BUIhdZBRqgdZ7Wf5G70hERLTz/WO/zvNztGsZVqGMK5xyCnSptHk7x2aL7Ct5zJxVWiMrewucuQf95T2XspCmfHuFtekjHwq1IR8G6dbZloXeD92FTjqhsaZJ97xhOXndBQhgiawBVHLf4kPLZOpWO7wUFrD+cYPn/NWNhEbRJ/wVfPVBoM1gRy0GIehhg9vM0aomooc4bUrJ+9p/ksBNKomyIyMyhKMiNN1kPryggEathVEUP/0Qml35aegPH0bz5mUoqTXAlwEnQI+sF0MyOosV+IY0DuU7+az3C2V4vBzvyMjAmnlspLvmRaRsAxaDOU07h2yCIuN9HsBgKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3cKGzcxUQ38QUEJVvw50I7WBgnE7kXtkYGi7R/0CmlY=;
 b=cLw4bXVRVGvKG4SCZiE3ZGDt01499T8S3Dt64bcAIm34VdJPJ0lrvJ5tAlgjrSPS3Lrf4KXr0+3PfxKKmwzRQXYXIHgpSsGFzkpHREJGeGH4GedccvE9zbAA7HWjPVReFAnDMcshLKrWx8LzhmA5Y5ta+yarRq4Kha3cb0mNHKoD9rJRupkj6Y6qH+2jZtucEv4cDZPqAiRl8NcCg8fl7H2a13uPIma3LCuwsb1+CXMp5XmLGPb14SU3bb1NiAM+3SESS9fHbnfD9URgXKAx/QIyTzpjc4ZJpJlgpkNABqjtJTbWj/zUE97XuCgIwRaAKPlhGoY/9RvNrOVP8che2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3cKGzcxUQ38QUEJVvw50I7WBgnE7kXtkYGi7R/0CmlY=;
 b=B9Tn9u9KoUjoZ2i2DYgMqyCY2WmtBJY/sxBUVxfcbyifr36SS2/LuG6IgGnHQqHlf/jQOot/hgCF+NbR34nh2YY/e5uN7PWK3EqauVZdWT/877w6cvvXf85bSSoj6xNmJx/CxkyCOnatmtryvCIJAZJ7AuytHb1MivEUBL3mks8=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by SA1PR12MB7245.namprd12.prod.outlook.com (2603:10b6:806:2bf::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9791.33; Fri, 10 Apr
 2026 16:15:43 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%7]) with mapi id 15.20.9769.041; Fri, 10 Apr 2026
 16:15:43 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [PATCH 1/3] plugin/amdgpu: Add plugin to inventory even if there
 are no vmas
Thread-Topic: [PATCH 1/3] plugin/amdgpu: Add plugin to inventory even if there
 are no vmas
Thread-Index: AQHcyPiwpgjLf0Z4/U2KjrGNNKHBprXYcIUAgAAHkKk=
Date: Fri, 10 Apr 2026 16:15:43 +0000
Message-ID:
 <SA1PR12MB814456FDAAD6513F172260DFEF592@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260410144509.738903-1-David.Francis@amd.com>
 <20260410144509.738903-2-David.Francis@amd.com>
 <fa5ca9ff-aef0-47cc-9ba7-e5b5aabe410a@igalia.com>
In-Reply-To: <fa5ca9ff-aef0-47cc-9ba7-e5b5aabe410a@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Enabled=True;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SetDate=2026-04-10T16:15:43.067Z;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Name=AMD
 Internal Distribution
 Only;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_ContentBits=1;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Method=Standard;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|SA1PR12MB7245:EE_
x-ms-office365-filtering-correlation-id: 6538cd9d-5150-473a-ce7e-08de971c6a7f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|1800799024|22082099003|38070700021|18002099003|56012099003;
x-microsoft-antispam-message-info:
 by4BydQbp4sr89cB1hlSVNJOPJ9WquegvcxLQI++HTbIITHUFBfGKpB0wQ+dDyTcmDfqPMOpzzSBICHxxXEV18yOe/vd1osvYS47a8BO6s4yXR0ayG8qdAXAMqKsy49g2faEy+12riWYsr27+poU4qPun5lQypYLmCt9F6ILJKWnY80cnQilPO1FJce+BSrg09TDjmzRVmShYRf3ak5LWQ/aGwOknE/t4tPUUZ1sMkUQjE7t+FZnrvdFAG4TxvRFL9oFKByuMn8sX7LybzbqG4aY3tCZV8gbx/owQCPTqjmPzCRDyrWG6+Bbfi2mnCNIqItfBxHsWR4rBwGby1i+iCZVa1T1YM6uuqR/sIbrHpL+Gis1pOlSsNnv2B8ncO/0n7QHoLviKwc/vqa9DxBduHAAN258Pc8Q1nEQopT+4DRJSf1CV2w0ODjbIcvyUn6dyOfx3q16NR6nN8R6PoHWtWju9HV1Hk0Xy1yuT2cgdMYoDBczCwU8sKFWC9Q7Tn80Iuy3QkewJyq9zjMCbno99Nim5R0VfgvzADQE0E38YvJTdoWxtjTkyfd4x6cPnY0MfSbojI5zMcyGa/PoQOK7uiuFWUyl6WdPpzGpB5sETjTBIgRb8Gr0ngWfcBVPD+QnicBX1Bgpqck2wH7AgjXW9IrCONP29Yz9LlwfwJ1fVESO+2qQ8cHj6s9dARRJN1RToPUErJvm08x+E0JCc+40Af6Pd4ctKAfBEusYqJtE64iWx0uQ+YjiUkg1iYJVlZMmMUP85rFi28nYWlFoUOcZC3DLw4gavHEHc/m9Q8G90Z4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(22082099003)(38070700021)(18002099003)(56012099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?x3hOSWEBwtsM4yFtaOSmTMvwi9k5L4AnGqaMSnX4pgq6D3pChdt5wkasm06M?=
 =?us-ascii?Q?OXbH4iO79nOMfyoQS8eONAlkeINZIsmMXNLqryGO9OAoM56+YMhciJMFx070?=
 =?us-ascii?Q?HBYpOgV5O7t7TfAeMrhg7ddjF70+s+cLMEjddbjAuKXBcRT8wOyiMCb61Qik?=
 =?us-ascii?Q?znJSiijXZn7GbBjpFb+3gq+/bEc6qV++CJ5/t9W8Q/Fu1bc+rldxInp+0BgC?=
 =?us-ascii?Q?p9lyPtxV2JBJq2Lw6NJpOK7kt+20RFFDacEANG8qMafZxf1K1AXxU1VBsQAT?=
 =?us-ascii?Q?fKdJieYJTno6YxHDFdLv0Jq4dYSfdndNSDHoD/iQEHf8xHj5MO7MEIY6YkaW?=
 =?us-ascii?Q?GEAKCer8cJECeqPaZq7ostYcqn5wT1H0OuVhB86zVf3ANS35Ximk8dAVuuEF?=
 =?us-ascii?Q?smSjvsDtfQ8sONkAZV2I/aNNO0eh7uaITyegcml2HWOX3nDEXOA4AbeKRw31?=
 =?us-ascii?Q?OIZOKhy5V3erQtJgIettXw/rbVriiCu1Mj21XSsc7629RPsIiS+6igKBf8Hr?=
 =?us-ascii?Q?geLKozobElbrKSH1N/sHHTn6uCATRhvFZma2B4AmvXx4DlKeM58c/AxCYhOW?=
 =?us-ascii?Q?ZMgY9S4NSFVFITVZucmzVE4Tbra9U8mFFSANRc1k5tcF7lalNptRUUVR1/Ap?=
 =?us-ascii?Q?9CAR/nNgiknCminnsPG+hArWnepfm8z8F4cD8k1L54IVbGrDFYK3fLz6+Gzw?=
 =?us-ascii?Q?kNrmgmZBNomhgz30BCwj0nFXmkVwotjpTFSaPpTLeS26cNTCF+wmw2z2txRj?=
 =?us-ascii?Q?Z59zsa3GDLTpsqYTnFwJmVdq+bYXeSOA4wKAREhud4vBXlVN/uoX8JcznJyh?=
 =?us-ascii?Q?IU31VJw+yWIzlmjeBKr1s5p61re9yH51SxlQQoxJ5CkspHUUn9RpNUDnB0Mq?=
 =?us-ascii?Q?ow7AUaftEs1+D/8ixhG+RPB6km+aM9/KC30pULhQMxbPjfKLOxbZ9U95I2J5?=
 =?us-ascii?Q?W9pOcW6nAMyIgsvwxLZQ+cu3ErpQEoil8sMJGAqIhUTsEsZi+q5GW5oT9fDe?=
 =?us-ascii?Q?r/uruxbbsTYFxMWfAMfvNR2YzsOIJyWYVylDlNr5stzcLiujHKNwM8RbOgXg?=
 =?us-ascii?Q?mZYVMXq9LueXhx6AU1zXr7oNnVIuHi+8WfsYVSsu+TBgzRKE4sDr/jOZ2PWA?=
 =?us-ascii?Q?mLbO8jlg+M8bY5u6G8QROIpugc5cBleE8Ck/Zx2c+/69ohWgysvMZfUkRewu?=
 =?us-ascii?Q?/54DIe8rY0jfrSes0+M+D5/hqmxCepCQuQz+ijwNkpXahbUM55/hX5OGyDpF?=
 =?us-ascii?Q?amYYed470TIE9mkgFCIuacdM4TgQjqVsMN4vydo4gAC03zvKbkqhi1rjmLKn?=
 =?us-ascii?Q?3TOTf3QP1yZajW7vphUhDEHGtWvgQLktDbKC5ivP3sGkt//cOPHxpX0+bmND?=
 =?us-ascii?Q?KUR9PS8p5FXwC5QXktL5WaWuhX0CTIL1qThrBc33pEAeZcY8Rqv+xNhoGF/v?=
 =?us-ascii?Q?ob52aPG2SewOA8Oa2z8ngJkLLKafzp2TrbDh687T49y/AC6uCLorGejz8QkD?=
 =?us-ascii?Q?Wpjg7HrP32NIktWuRjdw3SHqhMfYbtr7p4cfU+4F8jAnIfal0TY2l1w0jELO?=
 =?us-ascii?Q?V5UMb+tGG1j1cxhdRUhoUFN5NQ0BNfN+vBHflqaQoUUUWt4SnmyCphwXmuFj?=
 =?us-ascii?Q?guvpcHwe+d1ijfG3dNQxnahJYy9LLrNrscFiFOiDwYakbd2r3Xk7d66Ss4C7?=
 =?us-ascii?Q?r1ttOSYDd9AJNmKscYE0uoR5Yo1aTlI4mQFUYyIv25DcaoEt?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 6538cd9d-5150-473a-ce7e-08de971c6a7f
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Apr 2026 16:15:43.4798
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2JMJ3dayBkd5KtvgSvBBkxg+wLSaprPfawypsbh575yQScpXW6Nhgn0r0mOEaUj8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7245


> This is very similar to the patch I submitted and you reviewed. Just so
> happens I have to rebase since when I collected all r-b's the series
> does not apply any longer. I don't mind hugely if you take authorship
> but some sort of a acknowledgement tag would have been nice.

My apologies; I was working on this in parallel with reviewing your
patches and missed the similarity. Yours is fine, or I can add
an attribution tag.

Sorry again,
David

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, April 10, 2026 11:46 AM
To: Francis, David; criu@lists.linux.dev
Subject: Re: [PATCH 1/3] plugin/amdgpu: Add plugin to inventory even if the=
re are no vmas


On 10/04/2026 15:45, David Francis wrote:
> The amdgpu plugin is added to the plugin inventory as the first
> vma map is dumped. But it's completely possible for a process to
> have driver files open but no vma maps. In this case, we still
> will need the plugin on restore.
>
> Add the plugin to the inventory whenever a device file is dumped.
>
> Signed-off-by: David Francis <David.Francis@amd.com>
> ---
>   plugins/amdgpu/amdgpu_plugin.c | 18 ++++++++++++++++++
>   1 file changed, 18 insertions(+)
>
> diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugi=
n.c
> index e3ba0de64..89ab10dac 100644
> --- a/plugins/amdgpu/amdgpu_plugin.c
> +++ b/plugins/amdgpu/amdgpu_plugin.c
> @@ -1439,6 +1439,15 @@ int amdgpu_plugin_dump_file(int fd, int id)
>               if (ret)
>                       return ret;
>
> +             if (!plugin_added_to_inventory) {
> +                     ret =3D add_inventory_plugin(CR_PLUGIN_DESC.name);
> +                     if (ret) {
> +                             pr_err("Failed to add AMDGPU plugin to inve=
ntory image\n");
> +                             return ret;
> +                     }
> +                     plugin_added_to_inventory =3D true;
> +             }
> +
>               ret =3D record_dumped_fd(fd, true);
>               if (ret)
>                       return ret;
> @@ -1543,6 +1552,15 @@ int amdgpu_plugin_dump_file(int fd, int id)
>       if (ret)
>               goto exit;
>
> +     if (!plugin_added_to_inventory) {
> +             ret =3D add_inventory_plugin(CR_PLUGIN_DESC.name);
> +             if (ret) {
> +                     pr_err("Failed to add AMDGPU plugin to inventory im=
age\n");
> +                     goto exit;
> +             }
> +             plugin_added_to_inventory =3D true;
> +     }
> +
>   exit:
>       xfree((void *)args.devices);
>       xfree((void *)args.bos);

This is very similar to the patch I submitted and you reviewed. Just so
happens I have to rebase since when I collected all r-b's the series
does not apply any longer. I don't mind hugely if you take authorship
but some sort of a acknowledgement tag would have been nice.

Regards,

Tvrtko

