Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010035.outbound.protection.outlook.com [52.101.201.35])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3E53859C8
	for <criu@lists.linux.dev>; Mon,  2 Mar 2026 19:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=52.101.201.35
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772481516; cv=fail; b=K8bYTquBYWcS+1hYBBjacaJwCJE78XIPWcTWvWVJ7bCOX3HiJefZ/fJTkYdoZqdI35K2fHQ4ggUMx+E7xxMAdhjPlG4fvjbiO/V+0cVWnIDmfQzV/WqjMnAbeELsEOIm9ageMV7ygknrYe1BzpxP713iOYDm9sxMhacd+y/MTYg=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772481516; c=relaxed/simple;
	bh=hGwEClCnn12t/9x6RYA0P7dFpu4aanGciz/bQ5LzIFQ=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=iE+KDF6YRvsIsas/+jSL+9MdqKEnM4EFR7qn7p2xjTmh0QU8E3+Qq8nDAJBw1wfaQrNHZBgBT4bhcx0daFy/bgqsuP6UzQljdqO0zpu5+I2dHj9r6FkAhgTX8FGECJVQZVwZhO3rBvccOiaipj3KAeLJNiXVmbtj9hkYRk3p3Ak=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=wD37Ajs5; arc=fail smtp.client-ip=52.101.201.35
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="wD37Ajs5"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lEDFxtQNzo4cJKLZf1HZNe/WXsYyE+V9rO6/anT/CGO9ySj5yIBd43mvl4JwNsjWufuO/oLJiN/rF34ydrMgjbmHiz6FspriEodWwxV+lvaPx4lzVIWoVEsJiVUe900u7h7kPsEsSSGf1CdJ2A7tOhX9ANDlirTuk9T7HFQoI/jYUpA0vobGx0o1QXV9ywO7FcuHVOaOJAnLFC64d7ski8TorNHkzbLDAEREjSUzOzNVLwRSlbunbc3EJgEzcw36qenhq6Fzynr+GDsprIsXZzlEZ5PI+yKyzuY+wFE0tzifp/MwPpVpTYjm5UGKoalRxNNnT683kD5aDLc1boHFzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UxClhmlCEQyMlzqM6FjsfqvAU/q2BMvr6t7mJRocUVQ=;
 b=dS4TqHKdUsGq9eXbB5m5bh5XwMowcGKiPadHTMXG+Dmh1TKUQRozKU4c1bZddSnTPDgaZIkZcpu70pHOanvJpeR6XzQZI0wAI2GUVb4cEJ5p8q77tdiam9IEcBgptHJlZRrae5AUOS4T7/7+/fzBBpgyVo/lH2RiE4RMWGO45Ip8afFB3XkTqPWUw7VIV5EdDVSCSai2bV+nM4AJp/ZB8m7qSpsRh5mmfq9ZBoAQqlAjop2fXQJ+BrRZ2YLB0EAYTShykFr4bIU0+vqq+yTzMD0tdMCctmFpmPJEPBRihCx6DXI2PIa/j+xg1spH5pJoxIrmJA+4rMGTGl/qR6uhpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UxClhmlCEQyMlzqM6FjsfqvAU/q2BMvr6t7mJRocUVQ=;
 b=wD37Ajs5/wTxJTfnjUI5+gFGAcDkOpoceLyCFYCM+J9MA0h0Ppx5VubBs09sELpyY1C8nKRhh7GxTQga2/Kbjo0C8mTTX9NO44EWevtDE6JI/1AG3qW+KwPG2Mm3xAGFD0KGi73JRM4jlPhMrkmOwTaOjtFjtbNSHZ6YjayWEDU=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by CH3PR12MB9026.namprd12.prod.outlook.com (2603:10b6:610:125::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9654.21; Mon, 2 Mar
 2026 19:58:26 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%3]) with mapi id 15.20.9632.015; Mon, 2 Mar 2026
 19:58:25 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [RFC 26/26] plugins/amdgpu: Hack to work around GPU virtual
 address conflicts
Thread-Topic: [RFC 26/26] plugins/amdgpu: Hack to work around GPU virtual
 address conflicts
Thread-Index: AQHcomFB/DXGihpyvkqSjMR0WCyU2bWbuGtR
Date: Mon, 2 Mar 2026 19:58:25 +0000
Message-ID:
 <SA1PR12MB814439C199122A178086D940EF7EA@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
 <20260220120514.4540-27-tvrtko.ursulin@igalia.com>
In-Reply-To: <20260220120514.4540-27-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Enabled=True;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SetDate=2026-03-02T19:58:25.298Z;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Name=Open
 Source;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_ContentBits=1;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Method=Privileged;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|CH3PR12MB9026:EE_
x-ms-office365-filtering-correlation-id: 7705ff65-a5a4-4b40-9215-08de78961105
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|38070700021;
x-microsoft-antispam-message-info:
 ndwUTqQ/e+/55TmhRpZtcsNfpFOmV3tAHVQ1uAkMpfGlytGv+YFvJFCzomk+MBhPYhvISvbpRF8FPqQK7B8VXDbNBnrJEDQDIS4Ngkl4WMS7fA89ov8SpCEU7F9M3nuItgBoEzfIbo1zKAPnL1gmupqAePBP3c8OwBJ3+WChEIkqCMp/TvVyjr/Zc7CYV/hek66k+oRLJt09rjnTXEDgD+62zvl1O0i9wxl0qlotuwxntzJuBUdUfoABHj7v/SIVwtk9CFWZCkdpi9+K78lJhxxyz7Y/UlJgTeDTNfgv1X4chhAydMa6BN99HfbuAAtS0CJUmuxfPrBsSOKKHPuwBeZmfpoephAP7ZOV/s1r6UCHfGQXLfgc981e80thEdUABVOF1WLulk6cW9V+P1x6TQl5EpKweoeuhuZgh3EGp6wyhCnG/R3/vgiTzZ0KiP/pXqRfmRdfxbO6bGqeWAmPYc6G2DWElHbllvxoSySclJVRqrQawKsB792IIZUkuce4Ollbp54oYwtazDAlFsVJV/ITclXGVfNmMQ0USXwxwmsonqkyoCOfFcHv1OT9pGCxBlsgF28BJqiuNysbAZszXTbhyrMPcZpwusfO1J7UFlpHWmbf/JLWHrG36K0qx442EhmkqIUEILwdvbaOchdQjx7jt0guytUk10X+aRr4d/lMkDQd//gEKcKq0jtIXsIkplVr6IPS5EcYd7747OImyfbxOzdvyzJOIfhnp3EQD9D7qXCPzb5+9NI7hWdHvmcwwfTGU2Zat0qg9uECB7SRoDH99OGioKEiARaaCtdEj/o=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Yq5Y1vs/md5oB6yRrHuY8ymMv4iMFsWZCpnVKu4VGyAXh3Rwunk5oSvmiQ7E?=
 =?us-ascii?Q?JpbtCvyjRud1bA3SiwgTNRyPRkykPJsM/xEvwSZqDExxMqdIMukkjubgyokq?=
 =?us-ascii?Q?0CUKza7eavuxpcFRp/RskIWR1EFG6+ZLYCo1vdnsP2q7T13nCYKAiCaEk1gu?=
 =?us-ascii?Q?N7vVLQcghKvSmEIjDhNYz6ZiG2kZqa+5sVjtpkVKQrRApf9CjGy3Oikz9pMD?=
 =?us-ascii?Q?XVI5oEMDqOqIaN6XVcwjVt0u7h5fGVcD0gCFV2Ll0KkaE51cYMJu/q5jX+XQ?=
 =?us-ascii?Q?TfJ/CywmOImhMBX1aX4l6jkP0Y5+1mbOwFUl3+M/ihqVm6jaqHXKqNGVtzCW?=
 =?us-ascii?Q?KRTH2C3kwQxKJ4yfCkloa9ETSbBUrX2s4n6XtJs/YPj1RUllsTPtMSpChZEx?=
 =?us-ascii?Q?eF1uk3Et4vrignkzc0Ja+IW5YaojuABw1CnHvhmO9HiTvmrzuFSsBQqzvCZP?=
 =?us-ascii?Q?ydgtE2bOtXd1gijhWbSoCIWtk9hUw2ndCHsIrE0vZ/LUXJOZTy9Z9nUMNE3A?=
 =?us-ascii?Q?b3xhl93SpR3FtnC/XTFdn6VbjcE97fDdp/r4ZFKe3P43ZrWB6wbvgNG87gzh?=
 =?us-ascii?Q?QLsht9MF82paVwWUa1jvZ6QxU17TRDPMaqS9wba2KtL+69X5N5IYTYpuU7ZK?=
 =?us-ascii?Q?ZxTJ8im2tRB5X4Ug//rKclK7p6VzYb3L3ChhCbhs9Ax5ebGNl8L0/ruf/vkR?=
 =?us-ascii?Q?hODM+P9raaTf0b9DIj9SuFq0eQ5jbiI8fpV6PfT+2/bAiAhc/fag05k+iIjG?=
 =?us-ascii?Q?8qesvMSqHIHwAhKOlGULNb9nrNo8kMotHS9kzAsEX6VjQ0Kfzsr+fA1MZrfk?=
 =?us-ascii?Q?ag9v3W5o3H+M0KvFDFhaCsxm7XkVlj2rPfh95KdbOy6n/PowYqi9RF3WNqHQ?=
 =?us-ascii?Q?Ck0y6N+5EcAXmaDzi1WWGizce2QWiV5YZ+1TE2TkHjCn5JF0IXj5hKpxXzOx?=
 =?us-ascii?Q?XIEBYSPtYIW/wuYZbyk0eTpbH+2dy6x62gO+lzX9twn1UfdDeQb9w2gFV5lG?=
 =?us-ascii?Q?rJiBSXBkV9sy6nvVuAumZyC1GnfcZO6HWsg5a8zxZYm+tRgUxA9Q3Gtk/Obr?=
 =?us-ascii?Q?FUkeBXYgwBXC7YtbPK9TSOuzb5P2vKm3Tb+NqrIU4iTRKhrkZnsBsfDksTgG?=
 =?us-ascii?Q?4JJr1gF1QECCqd9DGRv5HyDohhPDj7qdQT0hD5+4lVKhH/X7IUFa848Xtml6?=
 =?us-ascii?Q?27v9bNIJ4x+TkU//tCuMjmp3hfi2We15+PHJffI7GuOiyqNdbUsNrT8E6AGX?=
 =?us-ascii?Q?0E0OOTzC/bFmTGsbRJw2IZ9djS5Aa5QSvimusTtxHJlcPCma2bewhH5HX5mC?=
 =?us-ascii?Q?sX43md2ddR/6fvg6cazzPcoDC08pGIX5W6mNLaLLHjgLmq4asFcnmZpYLLpU?=
 =?us-ascii?Q?MXocRlBKV2ZV2ySX4zpLPLo73PXoK42TpuyBMBwj/YSKrikNk3Yt/+s9Du4R?=
 =?us-ascii?Q?wQJCNEN3yrS2SHWF8Da52FDIMecL8hrAmQDizyeCPcU5QSDlQBpCdWK/fK6m?=
 =?us-ascii?Q?E+QW8Gkk7oKC6FOo7v29PSIdrjv7cyA8VmvbUBqy2x8mVHcc0x9/QnjlVaK2?=
 =?us-ascii?Q?kMX45lKU9f7azbZFf/43b1zOKdORWlyBdjTKws3WBeEMX+5h1ocXjFrnvPi1?=
 =?us-ascii?Q?VZmgm1baDr/22eBBrLm6ya9PBaQWiSjaEO63VvHvz3e84NQgP+RCE7PBBohZ?=
 =?us-ascii?Q?28TZUOdSNqwqzWX+pVx8+l6A5KnGbYEe40+701DMlpM7Mv31?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7705ff65-a5a4-4b40-9215-08de78961105
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Mar 2026 19:58:25.8793
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4B1K5sIoOHR6S5IguBcUgbNPq8vEIoFRvy3+YrtSpyMo5odLYkWvnyVP0roZT6QM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9026

Patches 22, 23, and 24 are
This patch is
Reviewed-By: David Francis <David.Francis@amd.com>

Patches 21, 25, and 26 somewhat depend on what the future plan is for this =
feature.
Full support of no-kfd amdgpu with CRIU is going to involve changes to the =
kernel
interfaces that will replace the code added in these patches. If these are =
allowing real
workloads to complete that would otherwise fail, go ahead. But if they are =
meant to
be first drafts, I might want to wait until the work can be done properly.

David

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, February 20, 2026 7:05 AM
To: criu@lists.linux.dev
Cc: Francis, David; Tvrtko Ursulin
Subject: [RFC 26/26] plugins/amdgpu: Hack to work around GPU virtual addres=
s conflicts

During the restore process buffer objects are created and mapped into the
GPU virtual address space to their final addresses, and then their content
is attempted to be restored.

This step is done by instantiating a libdrm instance and the associated
userspace virtual address range manager. This manager is unaware of the
previous address range allocations on the same file, which in practice
means restore will simply fail.

To work around it we add some retries to try different addresses a few
times, but for a proper solution we will need to either add a mechanism
for reserving ranges in libdrm va manager, or rework the order of the
restore operations so that the buffer objects are only mapped into their
final locations once their content has been restored.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 plugins/amdgpu/amdgpu_plugin.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.=
c
index 239eeebc5111..b2f192a80f65 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -573,6 +573,7 @@ int sdma_copy_bo(int shared_fd, uint64_t size, int stor=
age_fd,
        amdgpu_context_handle h_ctx;
        uint32_t *ib =3D NULL;
        int j, err, err2, packets_per_buffer;
+       unsigned int retries =3D 0;

        buffer_bo_size =3D min(size, buffer_size);
        packets_per_buffer =3D ((buffer_bo_size - 1) / max_copy_size) + 1;
@@ -603,6 +604,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, int stor=
age_fd,
                return -EINVAL;
        }

+retry_src_va:
+       retries++;
        err =3D amdgpu_va_range_alloc(h_dev, amdgpu_gpu_va_range_general, s=
rc_bo_size, 0x1000, 0, &gpu_addr_src,
                                    &h_va_src, 0);
        if (err) {
@@ -611,6 +614,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, int stor=
age_fd,
        }
        err =3D amdgpu_bo_va_op(h_bo_src, 0, src_bo_size, gpu_addr_src, 0, =
AMDGPU_VA_OP_MAP);
        if (err) {
+               if (retries < 1000)
+                       goto retry_src_va;
                pr_perror("failed to GPU map the src BO");
                goto err_src_bo_map;
        }
@@ -639,6 +644,9 @@ int sdma_copy_bo(int shared_fd, uint64_t size, int stor=
age_fd,
                goto err_dst_bo_prep;
        }

+       retries =3D 0;
+retry_dst_va:
+       retries++;
        err =3D amdgpu_va_range_alloc(h_dev, amdgpu_gpu_va_range_general, d=
st_bo_size, 0x1000, 0, &gpu_addr_dst,
                                    &h_va_dst, 0);
        if (err) {
@@ -647,6 +655,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, int stor=
age_fd,
        }
        err =3D amdgpu_bo_va_op(h_bo_dst, 0, dst_bo_size, gpu_addr_dst, 0, =
AMDGPU_VA_OP_MAP);
        if (err) {
+               if (retries < 1000)
+                       goto retry_dst_va;
                pr_perror("failed to GPU map the dest BO");
                goto err_dst_bo_map;
        }
--
2.52.0

