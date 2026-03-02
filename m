Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012029.outbound.protection.outlook.com [52.101.53.29])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C89F2798F3
	for <criu@lists.linux.dev>; Mon,  2 Mar 2026 14:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=52.101.53.29
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772463253; cv=fail; b=BM/az3Sxc7cBPhJenrr7Y1lH1zUKzPSt6OmrlMNWOVDg0vSoMHQCZFZQtUwZ3r5f3W+S5h2l/oJoLjMhU7PTUj12iJTChN/6KeHJ35bAins2exp+X3xBA0xCArZPSg97W7ezylvfMZRFd7gF95wg/1vvan1J9wE4mDulw8/CWWw=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772463253; c=relaxed/simple;
	bh=SPJnh4uw8H/niZSojUrhBRZPlFbGy9bIA9nZz5x6+3k=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=g3RkTyWVrvkYtw5NwiCCFz8mwOOzcPuFsSyk28yiUCh1wLCESXUBB5QL6ybOzaFrima6nWKKmLHmXQ5elEN2AvcVmFCdPtWFscXhKbwTsMiYGpju3LnSKmp19BAs784lP/Y2lXignrNWlDUCxN4xiDL/ikr5mdzThabhFFa79Bc=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=nK9UXNVL; arc=fail smtp.client-ip=52.101.53.29
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="nK9UXNVL"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vqd2tIVwbgOCeoV4fEmYHeGLRoqSqH3DMCOqI4HYTQHZk9LpsjqmC9QtPLyP0dcp/g8dI3MZSJ5Guer4UQ+hqbbZ8YLtpVB56cPnclIoy5EIcBZyWm4Pgr5dVMDTPZW4VJtU09I1X8cBMFZpDKHtD+WCaFCKN7C3uSgTm6b3Mq8LWSTV484o32+99sYQd51+TC+NbhPFR7kdhVsVqZPgLH0PbKQNUz5VPb2mBZWT5lp0kMW5UjdGlh7FgbjT/iPPN5R0SxoIZxtooPkqaCb25n5AzPjB8qwqBMScEmQKr5VG9WaNwLlvA1qgMEeqVfPg8BIxvkY73cjAfC0TuH4TDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0zlL6rsi8jtVe/YUszoCqD4LUYclUwmf+WzZ964GTh4=;
 b=HvkNzjOCWzoHRLC6/6H5VHrSS25hDJNAr33nuxPUHoe9P5KFDu9sZTkLrv698gCCCeYbGG+hEMs96fkhfxBCo1fGYj1sjzoeFU1Lbg7jcfvrZ9tZacoxj/mra8Fj1mLMuSzJev9Eo5arWy3bITQbtTg7gCh28hYlsgScL/qxT04Vw+Ha8XZ2yFbs8NV7iTwBHBpIKX3yul7QI2lkTmei+6f/Kp42MmqE3biO6/Cq/ukjGWjfKmmLrLYMorivd0AtwNEn8rDnk6+6yPUGOz73gRAMBEjCHGT2wadblV0Xd9ss6I2qDMcSEoasiclpl216keE+xUrRjEAMtoSLBzeyuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0zlL6rsi8jtVe/YUszoCqD4LUYclUwmf+WzZ964GTh4=;
 b=nK9UXNVLNU3alX/9oFMIeCSLPmvOIqQQC0JD+5aXIQEyEkj0IO+RhR+ednT+e5ozRVOxTIl0uxR1b4R5cU5vgG9fIAxF9mJ1sTVKybPX6VmYVfzhqLh/wsUIQvi/A+7GmfEmuvDn9F7ZX7391gLka2zYvK+NF0Rg3j7+v4TKC5w=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by SN7PR12MB6815.namprd12.prod.outlook.com (2603:10b6:806:265::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9654.15; Mon, 2 Mar
 2026 14:54:09 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%3]) with mapi id 15.20.9632.015; Mon, 2 Mar 2026
 14:54:09 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [RFC 19/26] plugins/amdgpu: Use save_vma_updates for all call
 sites
Thread-Topic: [RFC 19/26] plugins/amdgpu: Use save_vma_updates for all call
 sites
Thread-Index: AQHcomE9/gWar+tFokO8WtKmjiqJa7WbY/q+
Date: Mon, 2 Mar 2026 14:54:09 +0000
Message-ID:
 <SA1PR12MB81441E36D92E0AA52EC901F1EF7EA@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
 <20260220120514.4540-20-tvrtko.ursulin@igalia.com>
In-Reply-To: <20260220120514.4540-20-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Enabled=True;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SetDate=2026-03-02T14:54:08.448Z;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Name=AMD
 Internal Distribution
 Only;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_ContentBits=1;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Method=Standard;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|SN7PR12MB6815:EE_
x-ms-office365-filtering-correlation-id: f47944c3-9eea-4934-c5c0-08de786b8f13
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|38070700021;
x-microsoft-antispam-message-info:
 dZMjRKHA+puh0Nx6solaYPVGrN8mGsrjcI9xcSnPz6Nu9I9PgBuNBcsIA0SQ1yBqdMPKpXLldqoaisyxUCCtc0Xg0Tnf5hFpYyLYPStajUx1jDCDdzlJEFkafMxa54iir+ZtOQkd7+w8N7XL5YAt8rUfHuwnflU55i/a4N38MwMh+aWUNvhauExLBz3VYzS0hQB5VFvd1UIElBV767dkOOwbE7sZWIoCiLb5VdG0qpsfvLcLxfXE0aXcMbOHklmtrin+Qy/X2ZseP47Sxxb6UD8YH4u6EkW3TeXg2K0sVD8ctsGqDemoySbVPdWiB2TPqfMLD5i6qWWAbIvKwM5CJ188vWLtRQNACNRmj+/c4zVMLru0kl6rr1x6XO1h2mi1DC6Gd/VjxxtpmNCbBoWIYElLzNAaDQ683iVoG8EqSVTCOYm9eOCf95tbDl4AOjePZszp51ybX59tMH+ztn546DjvEwMxbzia57bOptFYOFUDQnyTeoP4+AMiV8JPttzJ+nrj1mv3rHdHwOgqAGaezONiKRZgDtrE3d/sgB/LR4MGkZbdOUGnf4gzjOqs2+6DGkxiC+zjI+KbTuhZqCDkXF3sCFcy+rhvfWtnuNUpe0/HAd43ufDzuu7IvG4f1+1pwsBfA1/a6fYQpnQg3wgkmS8jhpPDtiATF9zG9NlSo9+txM+fJu3bxsSpNgSWXyGkTUVheCtHC0smt0hcacrplIGN2H+qfIxLcOm8z1rC6fM8yve9Havpz/CtpwLQqc+x5MSJLn5egiWu6jTlCAum9cV2VbavkuWDb6g33A1IFIQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?3lmRsrrfkZxxVbL+ynoKL5zq5Nx9ytwqRQmvyE7tY5gJ2eSPk0x1M/HaAzZW?=
 =?us-ascii?Q?bepfckEPKe5geLryHelshH8p9CVySyS7kv/Owy3zMwn6Xi2tpSfpcOgtgNin?=
 =?us-ascii?Q?FTJMA0aVKSf87HCf/bTvoTkAgmfl7ls+ubFZKWQ5euyW8/eA5Gh4Fy0Qi3o4?=
 =?us-ascii?Q?VzDFwADei6sDrpnzbMxdBXaRhEUgtQmD21G1DNLOVimkG+veiwYdsXlMP1c3?=
 =?us-ascii?Q?IMZkETwtjCiOdo00nUO1Nrg2UzLs/2Va64hDg61fhptCxX44A/kd2bzbG56z?=
 =?us-ascii?Q?eRXOGcQe1x2/mh9S3Id1AAif/ITMMQRVYIuDrP6Z04pHNvsyUx+EtqS41lNU?=
 =?us-ascii?Q?xgaVStGl4jFPvamFp6frDZpMH5FzhyO4E0zMxUNvK75HQinal579zyfVzLUx?=
 =?us-ascii?Q?onNaUT/ihPNCTemhpjNUToohZL4PpP5UZUyHGfS1Kyy58CCN9hxWKGvvAAG8?=
 =?us-ascii?Q?pn259rnKQvEnTpDT7sod3Ei1IfGUv+N9ZJSpOGd+9ojLdyDJZHafZLYOOjU6?=
 =?us-ascii?Q?6m5kIbHvmgwnJZ1amqFQYyiARkC3mem5EpEGKyFgRIIYoAHfxDoUnpXQu+m0?=
 =?us-ascii?Q?Hmw5EFoEv8McQUA7Q+ETB0S+ljeyit2AufY76Kggky4BHnFO32HUjkBWljdm?=
 =?us-ascii?Q?OJ72FNJsE+QFhttueQnqzt4eTKDY7UsgaSYFfj6tIYZ56kELX98re1CmqTAh?=
 =?us-ascii?Q?3i9GU9HH/+QSDwmj2cLeYmKgR75gQ087uOzfJc09ERAqyMpnemRTTFMRhtm4?=
 =?us-ascii?Q?heTTcOpGYvnkZafqNK2/tQXFh+awJbeN/ZBk6FQ2OBrYzqDr83RFEag924WZ?=
 =?us-ascii?Q?LmgIiJaw8yEFeK4v9yxKtj0Z/LAmj1NQYV92YOsHWS8BYqH+9WHeoqy47VEH?=
 =?us-ascii?Q?judSOAFtx1fQCFd7XUaLF6JY2+gNLDDyTLp83ONXfkBXIE5fTGCPWyqQeOTz?=
 =?us-ascii?Q?XyKy7r/QloYtlM+EanpMCrukS+4Gqt+omg4o9OXt8vas1hrwSTB7GJWtGIa5?=
 =?us-ascii?Q?P7BuFo3lDjsQmqilnuMh7gnHVziIm14zjBBaNpfNETfC2gtxRCjRHNL5xWUW?=
 =?us-ascii?Q?jl4YpnERnbDpRSzKqLDmPE+Z9BZ1doGvWQOQshjhgYBZnlmt7G9PwFCZqlq4?=
 =?us-ascii?Q?1lIp6dY0Bkz9x3KxuXIMOcVHb2AuQ+HmmOyrL32StLdxmohtRqaL+sVRdx79?=
 =?us-ascii?Q?u0sWhuvy0hZgNHHP5cWqWbnDhzF1r/FpIo8yS2t3VlFHZsSheV5y4OKH2Pv3?=
 =?us-ascii?Q?M5/haIhM63It10IMPxy0TaVzxzLAVMj3w//LjfelBVIXnRLDCDBIAQ3+w+qj?=
 =?us-ascii?Q?1gXVqAC7XeOGnCr9RONzBebzL0s0eCBboU0rr3OasbVRlhSKQg82QCSp3n3m?=
 =?us-ascii?Q?254fcY2hWT0oT7oHzIUCA0O6NTqMt/t9y9GwWyIlDX75fyMZd0lBm7F2dni+?=
 =?us-ascii?Q?oD0BAtHsGAi0ppM0V6EcXijxnI/c4rSN5CN8HrvubCxWRFSom984F8p5GgEF?=
 =?us-ascii?Q?Zz4Qsf4cZ9kjEFwhvqu+VlDxjMLyU93NEbvm5KmwsKni0B6wVmxahYjEgWZe?=
 =?us-ascii?Q?Xn5pOn5eTNs6Af06DsmXADHMDeEUgr3wKVHbSTH6a/kgTb3HVmbDX2hgW2dx?=
 =?us-ascii?Q?dpLB9QrpYhdVH16oSul3FIJeF9QHzCkToOMPsk+aHjqdUXRxSWc6UCNgMCg0?=
 =?us-ascii?Q?oMPPPBX199TF0qTUyMO1rCUcRIjOB7Sdm1Hhzv1w0PiEugHL?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: f47944c3-9eea-4934-c5c0-08de786b8f13
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Mar 2026 14:54:09.0234
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: u+aZtlqA6zIHLseZ3XE32FusvJ54o9rO3nODgUyuYv+yu4XAMJZaC1N5T/TTC9/P
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6815

Looks good to me

This patch is
Reviewed-By: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, February 20, 2026 7:05 AM
To: criu@lists.linux.dev
Cc: Francis, David; Tvrtko Ursulin
Subject: [RFC 19/26] plugins/amdgpu: Use save_vma_updates for all call site=
s

Consolidate KFD and DRM VMA handling path to the same (existing) helper.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 plugins/amdgpu/amdgpu_plugin.c     | 46 ++++++++++++------------------
 plugins/amdgpu/amdgpu_plugin_drm.c |  3 +-
 plugins/amdgpu/amdgpu_plugin_drm.h |  3 +-
 3 files changed, 22 insertions(+), 30 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.=
c
index dc808fe32373..5ab3420c1371 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -1669,7 +1669,8 @@ static int restore_bos(struct kfd_ioctl_criu_args *ar=
gs, CriuKfd *e)
        return 0;
 }

-int save_vma_updates(uint64_t offset, uint64_t addr, uint64_t restored_off=
set, int fd)
+int save_vma_updates(uint64_t offset, uint64_t addr, uint64_t restored_off=
set,
+                    int fd)
 {
        struct vma_metadata *vma_md;

@@ -1678,14 +1679,15 @@ int save_vma_updates(uint64_t offset, uint64_t addr=
, uint64_t restored_offset, i
                return -ENOMEM;
        }

-       memset(vma_md, 0, sizeof(*vma_md));
-
        vma_md->old_pgoff =3D offset;
        vma_md->vma_entry =3D addr;
-
        vma_md->new_pgoff =3D restored_offset;
        vma_md->fd =3D fd;

+       pr_debug("adding vma_entry:addr:%"  PRIx64 " old-off:%" PRIx64 " ne=
w_off:%" PRIx64 " fd:%d\n",
+                vma_md->vma_entry, vma_md->old_pgoff, vma_md->new_pgoff,
+                vma_md->fd);
+
        list_add_tail(&vma_md->list, &update_vma_info_list);

        return 0;
@@ -1703,37 +1705,25 @@ static int restore_bo_data(int id, struct kfd_criu_=
bo_bucket *bo_buckets, CriuKf

                if (bo_bucket->alloc_flags & (KFD_IOC_ALLOC_MEM_FLAGS_VRAM =
| KFD_IOC_ALLOC_MEM_FLAGS_GTT |
                                              KFD_IOC_ALLOC_MEM_FLAGS_MMIO_=
REMAP | KFD_IOC_ALLOC_MEM_FLAGS_DOORBELL)) {
-                       struct vma_metadata *vma_md;
                        uint32_t target_gpu_id; /* actual gpu_id where the =
BO will be restored */

-                       vma_md =3D xmalloc(sizeof(*vma_md));
-                       if (!vma_md) {
-                               ret =3D -ENOMEM;
-                               goto exit;
-                       }
-
-                       memset(vma_md, 0, sizeof(*vma_md));
-
-                       vma_md->old_pgoff =3D bo_bucket->offset;
-                       vma_md->vma_entry =3D bo_bucket->addr;
-
-                       target_gpu_id =3D maps_get_dest_gpu(&restore_maps, =
bo_bucket->gpu_id);
-
-                       tp_node =3D sys_get_node_by_gpu_id(&dest_topology, =
target_gpu_id);
+                       target_gpu_id =3D maps_get_dest_gpu(&restore_maps,
+                                                         bo_bucket->gpu_id=
);
+                       tp_node =3D sys_get_node_by_gpu_id(&dest_topology,
+                                                        target_gpu_id);
                        if (!tp_node) {
-                               pr_err("Failed to find node with gpu_id:0x%=
04x\n", target_gpu_id);
+                               pr_err("Failed to find node with gpu_id:0x%=
04x\n",
+                                      target_gpu_id);
                                ret =3D -ENODEV;
                                goto exit;
                        }

-                       vma_md->new_pgoff =3D bo_bucket->restored_offset;
-                       vma_md->fd =3D node_get_drm_render_device(tp_node);
-
-                       pr_debug("adding vma_entry:addr:0x%lx old-off:0x%lx=
 new_off:0x%lx new_minor:%d\n",
-                                vma_md->vma_entry, vma_md->old_pgoff,
-                                vma_md->new_pgoff, tp_node->drm_render_min=
or);
-
-                       list_add_tail(&vma_md->list, &update_vma_info_list)=
;
+                       ret =3D save_vma_updates(bo_bucket->offset,
+                                              bo_bucket->addr,
+                                              bo_bucket->restored_offset,
+                                              node_get_drm_render_device(t=
p_node));
+                       if (ret)
+                               goto exit;
                }
        }

diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plu=
gin_drm.c
index 070b5b19ec47..de6d6f178d51 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.c
+++ b/plugins/amdgpu/amdgpu_plugin_drm.c
@@ -557,7 +557,8 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNo=
de *rd)
                        }
                }

-               ret =3D save_vma_updates(boinfo->offset, boinfo->addr, mmap=
_args.out.addr_ptr, fd);
+               ret =3D save_vma_updates(boinfo->offset, boinfo->addr,
+                                      mmap_args.out.addr_ptr, fd);
                if (ret < 0)
                        goto exit;
        }
diff --git a/plugins/amdgpu/amdgpu_plugin_drm.h b/plugins/amdgpu/amdgpu_plu=
gin_drm.h
index c766def563f6..f76e29f7f73f 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.h
+++ b/plugins/amdgpu/amdgpu_plugin_drm.h
@@ -34,7 +34,8 @@ int store_dmabuf_fd(int handle, int fd);

 int get_gem_handle(amdgpu_device_handle h_dev, int dmabuf_fd);

-int save_vma_updates(uint64_t offset, uint64_t addr, uint64_t restored_off=
set, int gpu_id);
+int save_vma_updates(uint64_t offset, uint64_t addr, uint64_t restored_off=
set,
+                    int fd);

 #endif         /* __AMDGPU_PLUGIN_DRM_H__ */

--
2.52.0

