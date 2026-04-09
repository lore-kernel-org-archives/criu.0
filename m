Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012008.outbound.protection.outlook.com [40.93.195.8])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121D83A5E62
	for <criu@lists.linux.dev>; Thu,  9 Apr 2026 13:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=40.93.195.8
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775742021; cv=fail; b=qOSXS0PjtvjUUiTOVV8lNNb8y6H7rg3LtsZNSr2YWtKZ92NsuO7eEF3pEJCu5VhOmByDRRw0fi6fqCghT2aCz7oyH0Wco5IsJKRmqxt5KLsbdNwm6yVzywn3FAsz/kFAqOKj3zxlNAlOiSJdf//UU8VqFSt838/fpE1nEw2pSO8=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775742021; c=relaxed/simple;
	bh=YxZYqH5+YJUaktJgUVAQBs7HlKWp+IlFndedw49/gCQ=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=SxnRCe6DsstahtMrz4HaOqW0R3k1HLFW5rLh1ZGCqiMNtccAydLczP7sdDI8pDv53zJ8OhElaVuKhkcfTcd7e/YzcwOH7n9/L83OOtr9rAovmYJyY/YGqcG7eFzdMGu/rlwjLqRAwgdz9/bI4kyn3yaJMqUfj84BmzAo2IaH4HA=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=1xO0Ka6t; arc=fail smtp.client-ip=40.93.195.8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="1xO0Ka6t"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mUybn8OGGO2JRntdlg8BrMSVVqVntkf0OJMa/IcFRQkq4RQdO0UHsa92FDYKFMyCUjtDVTmKJIY7QwbslTlitM5TejH9HivZpysRV7FNVMaNNhwN1vh+L0WklcTWJTn+nzAUyEg29+h1Zb1KA/pxbIZHDNOgSWlkt9JUMs/ENYclNx4IeXQLvPs3ZV4PiJmUXiEg7HRuhB0o6q4JtTEcpyD2LFFziycPt8cpT2TseoSNH2gyRBaoD530I2pWTRWWZVRyFApFWJ2JazYQs5wpLAmCN+8agrwEdCnDxLS4zrPOewKMtD927n8cu6gsPoISJojuFf60zcyF8ZydbSg9aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QBhKoMxzoNXSG+UE3BFUjs8b8/AP1TZhx+wVALCeWpE=;
 b=B2FNnwwQMDZnJmSiu180SWv7H3oM04SBvZrT2jFEeOMTfrFGqYxT/0mVEkeHY5Xy1na8uS+kVC7hIVjAE2kUKGaSVaRVrOrIq+mwOENDoWqOYqqHCLweMln+Fwke0EqV6S8IACa0hpnkpH9978084ZlTCnnqcmo6CJFHcQ679kEPIjuLjbUzU5eX/0MTMEfZe+ifADnZBWU1hQTLtO85GAMJfjkbrU5VDdetBzPmNaF0RiIs9Tnn/6sX5xJdnfF+8nxbevQvr9Da6AYSUcM87kWjMt25qmTpO70492S8YRVgB4lCDHLPgBlh6Z0mKcp+Sgn0nfiC8kcXfDEHnH4/Ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QBhKoMxzoNXSG+UE3BFUjs8b8/AP1TZhx+wVALCeWpE=;
 b=1xO0Ka6to+7fEBZ0kUJe9Pmi4y7Uwijm0Fy2ZhPfxKgwAzBwxwrz5QiF17ZDSALwm8/5DJi2cETAbYxAJmkHfk1RVeZ/CXlMXMNDaETv99pr3PbPbZn3UoEigsF6l8oi75Jzs4dkH1oM/UWUEy9LY2pWUUePNSpHajM6mWFM1tQ=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by SJ2PR12MB7962.namprd12.prod.outlook.com (2603:10b6:a03:4c2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9769.18; Thu, 9 Apr
 2026 13:40:11 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%7]) with mapi id 15.20.9769.016; Thu, 9 Apr 2026
 13:40:11 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [PATCH 00/25] Amdgpu plugin cleanups and fixes
Thread-Topic: [PATCH 00/25] Amdgpu plugin cleanups and fixes
Thread-Index: AQHcsT3BL+0sIVLaR0WdRStu72x0pLXWp7sAgABCXKY=
Date: Thu, 9 Apr 2026 13:40:11 +0000
Message-ID:
 <SA1PR12MB814439D69EDF9B934E501FFAEF582@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260311095914.69184-1-tvrtko.ursulin@igalia.com>
 <57983c34-1d53-42b7-9ed3-5747b1def8a9@igalia.com>
In-Reply-To: <57983c34-1d53-42b7-9ed3-5747b1def8a9@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Enabled=True;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SetDate=2026-04-09T13:40:10.759Z;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Name=AMD
 Internal Distribution
 Only;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_ContentBits=1;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Method=Standard;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|SJ2PR12MB7962:EE_
x-ms-office365-filtering-correlation-id: adff444f-5412-4cae-c31a-08de963d85be
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|38070700021|22082099003|56012099003|18002099003;
x-microsoft-antispam-message-info:
 2va/yvlLG8Gnu5qdh3GkNJeekhqloDzngVkqNBK9jOyKk9bLP0yiKYYsYr6/kg6K4buli3eGg48wsCIUOXmJqvaolpNr/6hkuFlq/ccu8YnPJjVWqpofNWv0OZ9gIqWVHyhs2yWk2mGasbQ416hFpOw1124PItZ22YjV9NE6JsE57S3AjpQOpktNTsr0O6wePkO+6uURSPCzZBiAnUagxzUjtR9fGKSfdyu/5WZoRwoS75Qkm/Gqxw/TGiLIX2diSgwzkIHTpiwx6biy7NHfYijD2qTPbCVpGL0mp73934JQXPJo5QuQkZi3U75RkixeVau+ikgB/CATQhvJx6GIUtf1yfXQ6xM/CpEAu00SUWR5JiXM0W87e4Y09rjWNdnO7ll3El/s2WMSNy3j45mZJKVxO2jOVi8yAkAMb218FBhyP1rLue/sih7V48/iCjnXgNyf0k3VLmvHFpmJ2mlF3IpJl7qHkNFrTWd9QILNhvrS3bxyYXqyu4rq/9mUbPCBqXKSxkCfNehNopKk/DAoM9Qb0WcBSWIGzYTAGell1vpc+mOq3cFR56oi37liXvSf2EXsjZx6/ntG0fjp5Nt+buln1HqL6IPyPQD1cucA70YeXA24goT/SEP2vPb3J/M1YGqr/7cHUZLKf3yI7b/nWeDo2ZT5kgOEo18mXKLvu/hBqWMpzanmZUoFl1Xred6kBq8K4n9O38Ce1ipCyzVCjkk2oigzPpCs9vb5g20pegCGJOnMjey40ggnmffZDVva
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(38070700021)(22082099003)(56012099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?UEvLGtFwAQwntKm5li4Tda7c5u4tfvYvvEfYYLz9uL3qKOgQnxwi3kckY4qX?=
 =?us-ascii?Q?JAp7fPSSGN+4PAZTweEc6uB4BnSeVjTPNXzojciHVqMKBmo3K8XRSdvLpket?=
 =?us-ascii?Q?Xd3KGTWKn3ucbVV2ZjuZsMy/JKm5Hl5/woqRbWTEL2cMf0g5PrRKz/fQZ/V0?=
 =?us-ascii?Q?HfyYgIxw1OGDzcEZLNWQIBMMgeezY1uW3l1jBRT1RTZAQcwZez33eH4k+2Im?=
 =?us-ascii?Q?8XmP0vR5KCSVWLeFBRmco1QWK2Cx//jk+PwAQ2994F1kGe9zlGoWA//ZNPfq?=
 =?us-ascii?Q?kQbCJ3Y9U5BSrcOB86vts4zWXukUcv90zvK4MBTsGuy/d4JSIZwEPJOyEWIQ?=
 =?us-ascii?Q?nzrNthDrih3rX2dQ7HgQWtVuYvamKGXE9MVZsHIrv1+nzD994Rm17Gs3sOew?=
 =?us-ascii?Q?iW8c48PVGL+n3S7ScH/KMCuKcoYhyix5x+Py6N/Ab5rodTo/8JYkVNbtYvDt?=
 =?us-ascii?Q?zxOQJRCkl1Hr0ibeSKWnAaCLSsq291EHUgtPDWRHiO1LcWpjsbTCN7FEi8Lx?=
 =?us-ascii?Q?dygvb5OLTJlmpiYAmKrePr3kNj4zF2AohT9xMMe62XsLL+0sC/mmXQcXWqRu?=
 =?us-ascii?Q?V7XOIndL4smbX+EYnqEOTmcPftlIwcDSDx//iDGXUeSr3aBxrdYCJkQGKmYg?=
 =?us-ascii?Q?0PdThoQx3QLsqxmopq+RsxNgNQvrbupHnc5VY/8nulfp7U0GYLAn9bVLtsZ0?=
 =?us-ascii?Q?Bq0hiUZRBdx6hjm3WfMamX7zt4exWlxLsF2jeKU1iN2SkjT4ycKrFVwFwWXz?=
 =?us-ascii?Q?R/mFckBeyNiuPEWhn8uoK6U/+HRGhjtAmdMivHe4VryKHAuV3g6xs2WOc+54?=
 =?us-ascii?Q?+30O86xIUnlEURyr7Iiv6MdmYn5z99NubmbkrbRCiiJqtxKuQvmCH+LcY4hC?=
 =?us-ascii?Q?PtTtw5nPhk6r8Fl/Yoz0y+V+IecjFNqtQgyNDXR5fzsKPAHXE0YbLA8976K3?=
 =?us-ascii?Q?7JuUKfkqDu+krSmBUtBJWSpHer0jUWPaFi9kmgzc2BeSgPFrZs/a3q2mB/TQ?=
 =?us-ascii?Q?X1GovKp0Akb7216cfMv+3r8VY3f35Z+TKAE9wY6UxV63XasBF/dpCz2gt71r?=
 =?us-ascii?Q?Ghd2JILCo74v9jaNPHZLjvaec+cUDv3UOPb+uX0iqzzsY8RTkTCBe4nhc4Gm?=
 =?us-ascii?Q?kQSvTM9bxZ/85+RtC3PQCHhaE6ZfPk5XcoD1j2hcHkbBtawax5FoeGokPKw5?=
 =?us-ascii?Q?tMo8e6dpwdPaA7T5B3Ne2DqWcgd8knjjGJOa1f0BJIPj4UwoeeOoU0g9X7Ah?=
 =?us-ascii?Q?kNT3UPq24hGjKxNnzzCsp3sN/ibjzJNRCUuyRlaYDw24OUx7KX9hPahTjw6T?=
 =?us-ascii?Q?ARrqK5S6duoWrnI3a3BcauHxTDy3JXzWDj92SnQIFu0rJnTTRwvOBGUpyt3W?=
 =?us-ascii?Q?+Ux6ZDlxda+jYobK/92TGTC6meCqKGFy9KJ6q380NbfSMd/DA619SrIPWRj7?=
 =?us-ascii?Q?Cy7nPfHpGPrru6NQz9yYQxAG++yceWcdoi+CAeIsJ7o6cmEMYXQVQYRKqzLO?=
 =?us-ascii?Q?N3ZeeE/YsL6rsqPfF2iHYSvUmjZK1pzIW3mjpqrIcRszATJg0uBKTRT+E3d3?=
 =?us-ascii?Q?l3iiedhABEqJ03sp0yaHrZt3xtrGu8YgK7QVYa0Ua570gxBYpA1WlJgWw/WE?=
 =?us-ascii?Q?g7zby8/nq8xpq144KX5BvsbueQVO2nxlJGUzRO7BfBhhDV9yqMTAaQ3zXAFm?=
 =?us-ascii?Q?mDz3mPJmK9s8XVqYISFVf/7kLMi2wDJxS54WzBeCx8Niqa3S?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: adff444f-5412-4cae-c31a-08de963d85be
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Apr 2026 13:40:11.3619
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uN4nQEgjY/G5z8GoOK8a6Exywwim8L54aHL0V8v6sXt1TUrNkhKxoK9/8GXTYadE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7962

Sorry for the delay

These five more patches are

Reviewed-By: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Thursday, April 9, 2026 5:41 AM
To: criu@lists.linux.dev
Cc: Francis, David
Subject: Re: [PATCH 00/25] Amdgpu plugin cleanups and fixes


On 11/03/2026 09:58, Tvrtko Ursulin wrote:
> This series is a subset of previously posted:
> https://lore.kernel.org/criu/CAEWA0a4ghpPeQjg1ETiQysGj5agfWwJRvMbWzhrYL5r=
8WZ5H7Q@mail.gmail.com/T/#mfb4ab4866a0cb440961be7170d0e107fab7eedf2
>
> It only contains the fixes and cleanups with the render node hacks remove=
d.
>
> Most of the patches have already been reviewed, with just five new ones, =
since I
> did find some more problems, mostly around incorrect usage of pr_perror a=
nd some
> helpers not using the errno correctly. One of the patches reduces the amo=
unt of
> pr_debug in normal operation as agreed during the review of the above lin=
ked
> series.
>
> The new patches are these:
>    plugins/amdgpu: Reduce amount of debug logging a little bit
>    plugins/amdgpu: Do not eat the errno in kmtIoctl
>    plugins/amdgpu: Fix open_drm_render_device()
>    plugins/amdgpu: Check sdma operation type early and once
>    plugins/amdgpu: Fix remaining wrong usages of pr_perror
>
> Intent is to hopefully get those remaining ones reviewed, merge the serie=
s, and
> then proceed with the more complicated design work for properly supportin=
g pure
> render node applications.

Gentle ping on the above unreviewed patches.

Thanks,

Tvrtko

> Tvrtko Ursulin (25):
>    plugins/amgdpu: Fix one error message
>    plugins/amdgpu: Remove unused current_pid global variable
>    plugins/amdgpu: Remove unused new_minor from struct vma_metadata
>    plugins/amdgpu: Fix drm pages size header
>    plugins/amdgpu: Fix logging of failures to open files during restore
>      init
>    plugins/amdgpu: Propagate failure to save buffer object content
>    plugins/amdgpu: Close the directory when image probing fails
>    plugins/amdgpu: Close dma-buf image file if the read fails
>    plugins/amdgpu: Check images were opened successfully
>    plugins/amdgpu: Flatten amdgpu_restore_init a bit
>    plugins/amdgpu: Fix error handling in amdgpu_plugin_drm_restore_file()
>    plugins/amdgpu: Add error handling for seek operations
>    plugins/amdgpu: Consolidate vm_info collection
>    plugins/amdgpu: Remove plugin_log_msg()
>    plugins/amdgpu: Reduce amount of debug logging a little bit
>    plugins/amdgpu: Do not eat the errno in kmtIoctl
>    plugins/amdgpu: Fix open_drm_render_device()
>    plugins/amdgpu: Check sdma operation type early and once
>    plugins/amdgpu: Add plugin to inventory even if process has no vmas
>    plugins/amdgpu: Move drm file dump and restore into helpers
>    plugins/amdgpu: Use the load_img helper in drm file restore
>    plugins/amdgpu: Convert away from libc buffered file IO
>    plugins/amdgpu: Use save_vma_updates for all call sites
>    plugins/amdgpu: amdgpu_plugin_drm_restore_file() does not need to use
>      libdrm
>    plugins/amdgpu: Fix remaining wrong usages of pr_perror
>
>   plugins/amdgpu/amdgpu_plugin.c          | 763 ++++++++++++------------
>   plugins/amdgpu/amdgpu_plugin_dmabuf.c   |  17 +-
>   plugins/amdgpu/amdgpu_plugin_drm.c      | 124 ++--
>   plugins/amdgpu/amdgpu_plugin_drm.h      |   3 +-
>   plugins/amdgpu/amdgpu_plugin_topology.c |  21 +-
>   plugins/amdgpu/amdgpu_plugin_util.c     | 106 ++--
>   plugins/amdgpu/amdgpu_plugin_util.h     |  17 +-
>   7 files changed, 540 insertions(+), 511 deletions(-)
>

