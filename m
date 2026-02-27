Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011041.outbound.protection.outlook.com [52.101.52.41])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4346747B427
	for <criu@lists.linux.dev>; Fri, 27 Feb 2026 20:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=52.101.52.41
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772223116; cv=fail; b=YztNLS6gNI+Zl592V3xqAoXGoZi8syjDfK32H5GwL20IBL8k9IossNQru4hetVsn1st2WS2k7X38QsZL5xo6Dfxf/cyrY77ihZe37MYOFcKqjSrP6zxMaKdqK1fWqt5CEZbCVTG78jppDPrKaqqSZzmYJXd4Te0A9Mh/sbiTdwk=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772223116; c=relaxed/simple;
	bh=BjHv3tKWxrrpLkmMM/i5O5fFR+rYiXAoUCH/6NBeEV0=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=aOzDmpccKQw65hJ/k8ga20ea3NKZp/p1dTitXCTq237DNctsvxkgLDKgCfVq1z1GRWQVMs/8wE7CvlgMmcxhHJtHOv0mce/FhnzyYH8LiCYIcsQ80UV49kjlL3ADdwnskDXNd2oS6UzwhtWuC2xaV2PAmjkM7I/E+EtWfx6E2ZU=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=eDghzJsZ; arc=fail smtp.client-ip=52.101.52.41
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="eDghzJsZ"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UPDxk/Wfy6xYELa6l8ReY0VMr0YGAcHRXaOLfsV/Ij065tt/8N2vNCMYXV14CNEMSLq+5SBgYAaGtoaxvFhFfDxwNIpTe/WvLOOykOFI0w5g5UHUL7ARe5MpvibgsN1DUprcZ84m7D5cdGwUsHr3HMEShXpkgD0lCzKHPKBfOWb77HFCqVtBwttztTPXSvY8N1YEo32JdNDk6WaBBUMZOnZo9DuWtayfT6QiQQYH7Y6OjA1Q/vD443pI85bnrWeRlHZkYWMR3k6xD8GyJIHlLz106Wdg7TFVw/On4E/XfYjt9qG4LNgd7jfzusgWO326Iwzw8n94TkFFB0ZfzFgXcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vgl8p2zpTvpLs9COge11/v8W9IFzvSr86KEYGEVofKU=;
 b=huP3bMBQq3L2VCOgYvz0pzrA8NrVhPdyFGTFo1dYKmJU2mdzLDbaw2vTr9rS8g4/hI0fBdntTBy5ZCd8ESk6RbqCnhTAQJjGi3K4VyuODHw3s6ynqYen9h38dckeUlEkYiHc2EVcQsw8IhFxGB6rFjgg8tWzcvaNCu/kpxmBLr2fIwsrGCpfGk5MBVcUajH1rULfYDgeuNjbXMaq26mK2Ce9gr54u1TDhapqUPFkVhC+m2znLRmRep6hCNGugS3kRwHKNt332zZjx6Xvo+WVXdF2zrUIAZXGNH7ogmyyVApsZRjqPot5t5mBzoRHHuIRJYxesgsEoMC4DnQR1MSTbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vgl8p2zpTvpLs9COge11/v8W9IFzvSr86KEYGEVofKU=;
 b=eDghzJsZPN24xuG+iBA4xQEFwizN+Sw53B0KUliQH/IkTBzR3Y6gAaM9L4PegZcVjeW3c6bI5dYLyOjCEV15V5PNi6K1WIODozG4jAI6aJt8kSjYpCifRbI0pYw9luFhAxfRwTuZ/EYwJz4HL8w7EoYxVTJc8neKNqMg6p+/nIY=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by PH7PR12MB7020.namprd12.prod.outlook.com (2603:10b6:510:1ba::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9654.14; Fri, 27 Feb
 2026 20:11:52 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%3]) with mapi id 15.20.9632.015; Fri, 27 Feb 2026
 20:11:52 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [RFC 13/26] plugins/amdgpu: Consolidate vm_info collection
Thread-Topic: [RFC 13/26] plugins/amdgpu: Consolidate vm_info collection
Thread-Index: AQHcomE75KzynHlHKE23ChuS1WloSbWXBb+6
Date: Fri, 27 Feb 2026 20:11:51 +0000
Message-ID:
 <SA1PR12MB8144F8AF87C4A09C27114571EF73A@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
 <20260220120514.4540-14-tvrtko.ursulin@igalia.com>
In-Reply-To: <20260220120514.4540-14-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Enabled=True;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SetDate=2026-02-27T20:11:51.278Z;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Name=Open
 Source;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_ContentBits=1;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Method=Privileged;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|PH7PR12MB7020:EE_
x-ms-office365-filtering-correlation-id: 35b0c51f-2200-4a2e-96b7-08de763c723b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|1800799024|38070700021;
x-microsoft-antispam-message-info:
 wu6p5NfSu+aYvHdVqgKnyXIGeUOABTUHYIbxBwgfXwtk3dWbcroMURs00yKyMiHYQ6v/JI+HyaSBi9OlHD59cU8Ys18JuTAdQShhyaI+1UY+rwdlX8tSjXDX5hG+n7cjzEP8MdCrDADM4Dwz9fc4bD9d6X6Wsz0xWGOJhc7lYZInnHWbTI9y580eHoErDLD7NRug7D5PV4ceeh6X07XyqOEnPDGG9wzyC3vxA0fstg1Y22KB47UTKWjoiYn76W1RSPfhaWkIhffV1ZV6yNbnNDfbXrDjMbcoBvfEijeMwmnx/wgQlQOyypsnoU0OaJIlZCh4tJro2Two6sBdzwYcV8yLyeHuP5gxdS4O7LOeRY9UCJsig70R85v1y9ZhK2ej59iYQowpDXzTU52fPgnCLYvQT7jhTXkrct+RQTpPjUVLeClVjLpsrpH6F00QZYdDUXKlUXxwNUhmVbeyB2FkiZbc3qGP2BzvqPJ8U1+/ch6Nqiof5DNkWL8Hzr4NjatCnFqtvRfHaCLDXJyVWzsGsmREEiGhYqtX7EjcyVkbh6l2G2g6v4t/WmLAOL/9xnh8enBS70XD3d5zKoqCkP7oraFos+XMnZ03nuuXwRAkBupThHRBijbBXuG4Y1fhi8QkIZKrlxU5RhSha6ZaUasIYBSTYezi3iFEk6vqylmLJL2BNwooyj8U166+2gHktBaMfFbIniesd73uRnjVexfOEJlE9V4Y3+1XYHBWSDkrNi0SU2+mrjb5SgWSy78u7Ohfmbaue194f/MGmF+nEmcFM9wAr0O/coDxZGU19MDvN+w=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?2syZXap/mlB/KUmmMXJTwIAE4iQzcC+E1JqVMft9Gi/P21fVCKIiQRIMelPK?=
 =?us-ascii?Q?rkW2B9/ikN82nlr4dAHojxkH7LfvoMS57bXDDJweYCPPp20C9+8WpbTuQJjB?=
 =?us-ascii?Q?CHYmfNDKe70X1i4DOJegbELLzwn4Yna67zBBVO/orNw57Y6Tbrk/nbGtKh8O?=
 =?us-ascii?Q?dhm0SMHcfoPv//HfoBq/BvE0sPbRSnKSAfAgOdiILXRmj31gtMIAZkCcif9H?=
 =?us-ascii?Q?NgnMz0dUH+5Iu/nhrtehKa6KUtGhy06vcvDPYbyyyXXOlB6AOCxUF3Dx79GH?=
 =?us-ascii?Q?CJ2rgHTzj6OXQYIR7haBHmpZVLv1vgL1uwbPBK0k+eCR5LejELSNmOHydEme?=
 =?us-ascii?Q?T646G4UGJc00J730q8JRUxp8OBWI/+iRBhDYlf8uq+FCEkzsM0OkCRXaXkrb?=
 =?us-ascii?Q?Q6HE6Fd8bmjZV4AxQGBrcATPbQCqgqwtTcYJMvFkymKdHIy4GXdV49EzSLcY?=
 =?us-ascii?Q?sRQRlg+CoQBBe7++izq3/k8X2eoVKxTnbYAfkAv9PUieqRsGI+0/qWizOcai?=
 =?us-ascii?Q?12i/w6PebV9qssjtrnsGbBEGe4xmoFaXwzDH+v2Ymme7LNYOWTXmEuA5FSY5?=
 =?us-ascii?Q?g+mm48uu/4tAT8mIX3l/kuGrrcBTd5WuUzouwRhvZwhVFPU+MTrJSg3mBNm6?=
 =?us-ascii?Q?pztq+gO2wr1FIKwZVHCrZwpyLE6mPirfVRFAulVBuorBxRI6NnIvOzJcxFsq?=
 =?us-ascii?Q?jqutC3FcYK4/1LvJj4VuTBst3Ht/2CgsX8VVAeJjnSdC4FkxUYRvyYMKn9iP?=
 =?us-ascii?Q?HHMSm7OyEIfHDLuMMh9HiRNMlVUP2jE3idPxqgOLFIglwnyAwpZdBFQI/N9P?=
 =?us-ascii?Q?jre6jg1U43PNbFIQI8rDVBG33UfeqGEx2aYC09h3JqTGOEFZQa9C/IsTbBJh?=
 =?us-ascii?Q?EekJttn9iVy5IiUo9U/hQsqFlsg1mZQj2gaMLDfJopEQnTaeJ9ZOgOyQExqU?=
 =?us-ascii?Q?YWQalkfoswiBh0LDby9M0DRjbo33Vg/Q4ZCGH2Or1FqwMeYQXoD+DXuooCE9?=
 =?us-ascii?Q?Z4yxgqxmfqkZLsQL5zlf/PioFN1DmOqlvI/IYJs4NVBsasYA9pgMhrF626nI?=
 =?us-ascii?Q?rPvzcjNQk/cVenMr+KzVJ/NGjTR5PIuPBmCzbpz16INLPsHFgVCupHEagtqm?=
 =?us-ascii?Q?1yE0/3quxaSe7FzXQMWFKvc5JjH7bno2ujWHWkzzA4FLACHGb44qU2CmKlKW?=
 =?us-ascii?Q?UlqDuzdQ3CidOJosnydmXZX7X21SzS6IvtYem7lHfTeMQXN5tvTRZMM4xbfv?=
 =?us-ascii?Q?0NWwR1JNZl1HxXOYWhJAUHxkqZxpyLdxkAghsQj5fYZr0fTznap/s/UuvQ+1?=
 =?us-ascii?Q?QAGcgQ0jEQQ9vFSLpDfbAzkrQcxmjf4g8eQC5IZMS4P7az2ayv8WFGsTn9Ll?=
 =?us-ascii?Q?1URmSoOMHgCrAA1ssqSTWi1CVViMVRUvltJBf6Wn2z+z7Os9caqaV5BJh7iq?=
 =?us-ascii?Q?Ye+zd6EWUn8aQfOlHbjEcvRmLD8dszaj2HdkSCqN5F6lx7SU5c4PiIlozArc?=
 =?us-ascii?Q?dqjqHTAqPcDDWgvXRBeOnBjKJRI44GWE/QXt2G1SF6X4ug9ej9bTSH4gI3dZ?=
 =?us-ascii?Q?qTJaorRTEOECspgPfTXGsjA3Roh2NEai4ghegwRL5SzKrIZ+OQ2pB4S6/9T7?=
 =?us-ascii?Q?1gYwluqyCkTT7HZUqTLPF01nG/ITunrQIznq6ghx9ZeJk2ijUeCk/Lmq3Bsc?=
 =?us-ascii?Q?JA3LKOdqXvW4U/5qE/4B7K47W12o/VIY/3zs+2FAEu9FjvPw?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 35b0c51f-2200-4a2e-96b7-08de763c723b
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Feb 2026 20:11:51.9633
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NUl1G3vmiyaZL2xUVLS1rphL7eXo0R6zX3nmxRc52pHd32esJkvnAVZHmpJsREDS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7020

(Re-sending, hopefully without html content)

This ioctl shouldn't ever need more than two calls (the first call should g=
ive the right size for the second) but this is cleaner.
Nitpick: criu seems to use "while (1)" more than "for (;;)". Could this be =
changed here?

With that change, this is

Reviewed-By: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, February 20, 2026 7:05 AM
To: criu@lists.linux.dev
Cc: Francis, David; Tvrtko Ursulin
Subject: [RFC 13/26] plugins/amdgpu: Consolidate vm_info collection

Instead of open coding the same ioctl twice we can put it in a loop from
which we break out once we have allocated enough space for all objects.

While at it we add error handling for the memory allocation.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 plugins/amdgpu/amdgpu_plugin_drm.c | 47 ++++++++++++++++--------------
 1 file changed, 25 insertions(+), 22 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plu=
gin_drm.c
index 9df755450dc9..baa560537813 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.c
+++ b/plugins/amdgpu/amdgpu_plugin_drm.c
@@ -302,8 +302,7 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, struct =
stat *drm)

        for (int i =3D 0; i < num_bos; i++) {
                int num_vm_entries =3D 8;
-               struct drm_amdgpu_gem_vm_entry *vm_info_entries;
-               struct drm_amdgpu_gem_op vm_info_args =3D { 0 };
+               struct drm_amdgpu_gem_vm_entry *vm_info_entries =3D NULL;
                DrmBoEntry *boinfo =3D rd->bo_entries[i];
                struct drm_amdgpu_gem_list_handles_entry handle_entry =3D l=
ist_handles_entries[i];
                union drm_amdgpu_gem_mmap mmap_args =3D { 0 };
@@ -333,32 +332,36 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, struc=
t stat *drm)

                boinfo->offset =3D mmap_args.out.addr_ptr;

-               vm_info_entries =3D xzalloc(sizeof(struct drm_amdgpu_gem_vm=
_entry) * num_vm_entries);
-               vm_info_args.handle =3D handle_entry.gem_handle;
-               vm_info_args.num_entries =3D num_vm_entries;
-               vm_info_args.value =3D (uintptr_t)vm_info_entries;
-               vm_info_args.op =3D AMDGPU_GEM_OP_GET_MAPPING_INFO;
-               ret =3D drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_OP, &vm_info_args=
);
-               if (ret) {
-                       pr_perror("Failed to call vm info ioctl");
-                       goto exit;
-               }
+               for (;;) {
+                       struct drm_amdgpu_gem_op vm_info_args =3D {
+                               .handle =3D handle_entry.gem_handle,
+                               .num_entries =3D num_vm_entries,
+                               .op =3D AMDGPU_GEM_OP_GET_MAPPING_INFO,
+                       };
+
+                       if (vm_info_entries)
+                               xfree(vm_info_entries);
+                       vm_info_entries =3D xzalloc(sizeof(*vm_info_entries=
) *
+                                                 num_vm_entries);
+                       if (!vm_info_entries) {
+                               ret =3D -ENOMEM;
+                               goto exit;
+                       }

-               if (vm_info_args.num_entries > num_vm_entries) {
-                       num_vm_entries =3D vm_info_args.num_entries;
-                       xfree(vm_info_entries);
-                       vm_info_entries =3D xzalloc(sizeof(struct drm_amdgp=
u_gem_vm_entry) * num_vm_entries);
-                       vm_info_args.handle =3D handle_entry.gem_handle;
-                       vm_info_args.num_entries =3D num_vm_entries;
                        vm_info_args.value =3D (uintptr_t)vm_info_entries;
-                       vm_info_args.op =3D AMDGPU_GEM_OP_GET_MAPPING_INFO;
-                       ret =3D drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_OP, &vm_i=
nfo_args);
+                       ret =3D drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_OP,
+                                      &vm_info_args);
                        if (ret) {
                                pr_perror("Failed to call vm info ioctl");
                                goto exit;
                        }
-               } else {
-                       num_vm_entries =3D vm_info_args.num_entries;
+
+                       if (vm_info_args.num_entries <=3D num_vm_entries) {
+                               num_vm_entries =3D vm_info_args.num_entries=
;
+                               break;
+                       } else {
+                               num_vm_entries =3D vm_info_args.num_entries=
;
+                       }
                }

                boinfo->num_of_vms =3D num_vm_entries;
--
2.52.0

