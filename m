Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011017.outbound.protection.outlook.com [52.101.62.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB2934F491
	for <criu@lists.linux.dev>; Fri, 27 Feb 2026 20:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=52.101.62.17
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772224119; cv=fail; b=ueG5JbcvFg4aUYa7Jhis0RHr/srv98GOnlE8ntbALF5JGNrgRQOn0lrJxW9CNqNCie8l9CcJSqEGyeZF9mWeZkKJ58MgImShmjT8IEq4DiQnVm51mQCDTw2zwLwT2Mck1MjgGFGcazwciWW3D4CvdCMD5mazS3b4qSKnreWv678=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772224119; c=relaxed/simple;
	bh=grK2ExpqabRDLpT9q5Tg63KRHMpEp/vJQapCAyRYkyw=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=IlhjsOg2+QcS9eF1uq2TcDYk3YLowAAcJH8tCdzZJNxwhWGZO/gHtrErlPIXdsONX4sWBvBMgph1IuqB6wP8beFWO1a2oC3yg0hCP8KLuwTqBGDdmjXk1wpKOeVxI7P84aBQwP7533e3f7dcJX2qb7ufAJ83UWzKo0mAECkOTS4=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=2TW/r0jQ; arc=fail smtp.client-ip=52.101.62.17
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="2TW/r0jQ"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cj+pkXOgPEA5KVabwx3iuH0reapHm7h0HI3BRs7yohM4xHI2sFBZhSO+wEzb5sb3BhJfqb/QTJ8B1v6DvL44HtILSbiaZagS7l5RTgsoxfPhHmHD0DwCmRkTiA3rKb8lTCyuRisaS89TbKcR6FDTx/9OIYHgBGqU68iNsuyHjcYViGY3yR0jVIHGc+IItTnf4LAcWswsbTV/3rGesgeMkTd6VTgkNP94N2mpwTgdgd8ec7b8uU2qLOGiv7Ax6d8RRaabnvXUjY16IhmKqxsR8Dt/PUtgSHTxsN+yKuH62e5TIdtNDLjPWWObfPmeqVeXrMXr/0q8FCNQPmr8eUZydg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q+G9TZbt7JRTdiwAPESVEOaloTJAtiCnE/kfO/voKok=;
 b=fHYStVQF0wwX2QT+pOxxv7076rSf6yf4nOVnWVSo+1wlHWaJeQptbKxEmg7VrIHrpODp6kDYVJBxRoHPm9SZdCOe9z0wmKud1oWfvafSvRvjDMgeqEW2F6zLUF//mUisMSOjNcWJ7nyKoWwNYOXSQOmDd8YnJ0xE8Nk+S/VLZ7WIZnNgzu7PXNruynewxoD1YofLb/CE2PgaJ5PUGBDbTdGT2pVK9ozkB8S8e4PUv0XR4e7dMVDsGzIT2OJUVESur5tGGZeyj6YNoror5FZDRA9/4HRqhwxwvsSvVR6T28RL6ABF5Jh2tXRqBTST+f4+S3dsR1QO50lMsHKwloEHlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q+G9TZbt7JRTdiwAPESVEOaloTJAtiCnE/kfO/voKok=;
 b=2TW/r0jQjttK4cr2evwIB41e1VSXv4ILMc8DhQuat2JLyJiU/jEQRw3t87PRfLePqxNnxE9DVpEHeA0dD4Q4GWRGBm3dnzjxnHMLdUtNwQM9ROEd60kcK44ZJVQqRlTUlpFebEgWOvJuNHA9DvgkaQYfQaIjkG3myuiCkxHzaxw=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by SN7PR12MB7346.namprd12.prod.outlook.com (2603:10b6:806:299::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9654.14; Fri, 27 Feb
 2026 20:28:34 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%3]) with mapi id 15.20.9632.015; Fri, 27 Feb 2026
 20:28:33 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [RFC 14/26] plugins/amdgpu: Remove plugin_log_msg()
Thread-Topic: [RFC 14/26] plugins/amdgpu: Remove plugin_log_msg()
Thread-Index: AQHcomE9dBzZWfmbj0CkMTIeA7FD+bWXCk9P
Date: Fri, 27 Feb 2026 20:28:33 +0000
Message-ID:
 <SA1PR12MB8144449953ECC35BC4BF3D92EF73A@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
 <20260220120514.4540-15-tvrtko.ursulin@igalia.com>
In-Reply-To: <20260220120514.4540-15-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Enabled=True;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SetDate=2026-02-27T20:28:32.969Z;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Name=Open
 Source;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_ContentBits=1;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Method=Privileged;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|SN7PR12MB7346:EE_
x-ms-office365-filtering-correlation-id: ee1e552f-92f2-4728-1251-08de763ec75e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|38070700021;
x-microsoft-antispam-message-info:
 QYq8/7rFI5Kaoc4tJLCjErfSEPjiFhqNDlIxZJXAW49NQnkhWeMvl/SHjZy4OrGHoP8hxQB6+84kO+9wq05Q7oBQuPzIMuf05lybLBoj3iwCAeINzEO5vQAOm5aKcM1LPhae3hYRNLXuHlQS/bN6yhWQmxwy2ghRGFpaP/LLmE5eBlTO7oTt3jj/qwHPHqdS8hnkhTtbRlM20PVgcKrtQV4smXwX5QSIXiAiSOuAgoDIlFpJn0n8wdY7EN1znBmzZBo9PXL4TOHq83SALNk+5IN9lfBq9l2raeL9MhNAxB7BcwQZl3VMkuNsaJdr3yh3RbeIQpBHWSuPzoiAYxETKX2RQ46fZkk1WUmpFqvFJAzZkOUN/bvlFroSvTRAP6tiJla7qs1v5zlfThYQhG28JTWvs251KaY9fndMfQ3wT637IblZDdIfIGP0Ynh2qEyaVRFQEOix4BXx9jYnKxma1faxn/3yaGRXWSzxHWucS2fvZl75v08ByiMRy6nqdI1FN7CydLj3V8kP0ZFlbhT3F0+tWf5m1r1ghSpMp52itnVPvmIvc8QUxS9cuRJ3nRbEMCnCbRS4lxZ3fz8pPNKKdRO2vvOq/NKzekvxV5I77CDQ6jECt2qbMzUyuWnqlDgPdMvucn6/NLM2rry74d4feVGqnpl5VSQ/ztpD57iIjutUm5XPzw0alE2BWcqVaNUxcEchFQt2gqIYFQX0k6CKd8kEH3S9PyvBxd1XB7ChEi9AT3SljaNvQ8Eeb43dhkHPyFC53ir8lnYo2ikZbo8AuD5zRMoJTdodaFQ/qGPcJwc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?k8zt+sFsiaTew7DbRo1Tw3TLfTxPeXvgT2tkIJB+bRdyUBmy+iT5BOKIoZF8?=
 =?us-ascii?Q?n+8WLJbuIpOM3uj398VV47dxUbRJq5gZwC7JEDxslzWKfhpxPsPw19WQijUA?=
 =?us-ascii?Q?FZw1xVmgVwjBGO9ElPhXdReEXL2uCMJ4x8BdFykO2zM7V1wInbn3Dzyvpe3C?=
 =?us-ascii?Q?oTValBAn36gI+JEYykyhHEwWvanC8dv1sBMnphJhTkDX1DlTvODEdOYx4VZZ?=
 =?us-ascii?Q?GCrzQE0u66lleGFxOdpDaE1JEVeUp2hA6FoxecPxlxn+M4WbMV2w5Hl0+6KQ?=
 =?us-ascii?Q?kf/+q5s8PNopiPqNSfgAmyPCYACwIoxDKJQgTbYocp6LynbpYZGhiQheuOPn?=
 =?us-ascii?Q?M1UmmdrQ+jMRmg7bWb8ifkCvjv4HlciYNT98XtBc+IPb56jOFeOtIeZtqnYd?=
 =?us-ascii?Q?TuSs0Xzadysh0MBQ+81QVavoQIDOhWflwh109Kw74dsVgDnWNjyxANBjapRG?=
 =?us-ascii?Q?RTOEVwwxLewFQWEmXL/cdxvH3nHIWqD8eVmcppH9PM8ko8KaZu7GvFJoKHHR?=
 =?us-ascii?Q?gMxv8wActFBBTSkXVut6grJy3rswi22cWvCbV9ZlvmggZSffHLdTjuMFkQnE?=
 =?us-ascii?Q?m3rw/fj7pS7x3riTwYfxVGx+CYDo3D6Boj7S3YZRCzDfa1q57IlDqB5OE8fM?=
 =?us-ascii?Q?5jlwO39KLzoLjMlsCEfUM2NcAGJ9ckUNIy6qJ7/+/z8dwIbj6AqQ9t0yOzk+?=
 =?us-ascii?Q?mTPJVsatQbZTx6ebMx//7NEWfZwy5/qvgcYUv+Op0MAjq37UtdV5Fx2FXHTy?=
 =?us-ascii?Q?bLWhWUQ5xrZ3b+tAShPY0S/gmyij7SFjUbrsHb3khBL+whh+mCNX6adHRRki?=
 =?us-ascii?Q?Uchb3pQZMNkuObhOs/cd5dG7mWmn+u5nEzylGV5xeexHA6T7mC70PztBc2oa?=
 =?us-ascii?Q?gFMz5QbyWVKuWmrwz/m1l8U7FYIpVrq8Imgous+HPi5Q1iP/UkGYu8Y1LXkE?=
 =?us-ascii?Q?zvY4pB7CNOEbQ1ncPrjrVYTZ89NK1jIPHKrsw6FO15Weq8hODJxLrd2fhrfd?=
 =?us-ascii?Q?NbtgHEwWA+hqHuYMDB/GTUeVyLQI+eLUbyt/rFlpjPGyCslYGKdxo0PArEza?=
 =?us-ascii?Q?h2OAWTdPGVZyt18j/wzuLAymesS6OUZPJcytAKRCW61x1JaDvOFlEI9hmxPN?=
 =?us-ascii?Q?qEqgqhEBOxcHUitI37bofd10MmFolTCf/98lt/FDNPnvwMUr/UYkt2Oh4M+i?=
 =?us-ascii?Q?2NdYvETpRR2271cpFK3QlmTvKSNy+0j3i44lzQXho2wKoXnjEyxbNX+MwJZK?=
 =?us-ascii?Q?9zsUjfPxIpBCHsCee2aKDQxBtSIVfqnms9P7TRPF4Da1YNcAIJvZAtCGH66W?=
 =?us-ascii?Q?IRNgbA+ao/rACDA3it+RcZLJh9Hj/8CVuDuYwa5JJgkPJ+qDKAhFesmLFmyg?=
 =?us-ascii?Q?C86AzCwUi/2egJUcQYfoPIuhJGNZI18+u77Iw1oAfSnHqlVjneTwZxTvUPCU?=
 =?us-ascii?Q?CpYJkc+251CVRioN2IEonsJjtH7B8D8gBooMHQe2jy/GlWLcX8GGUlaGQRyQ?=
 =?us-ascii?Q?cEp3McXotiBgM3gafh7IW+Iv1Hb3Kair7r15buw1+GkjSfC43QcJS9zP6xeK?=
 =?us-ascii?Q?ISsyBtuPwDhwff8UKUykA+8UCreC08wHKqkQsQ+LYGHz6UKfPeOZZhCDGie9?=
 =?us-ascii?Q?jo8ILGPwL3usX9rbtp7uwAC/640IDsq8opzFxKN1ILHhhqO5H85zpxhJv6Gp?=
 =?us-ascii?Q?97gQuYVEeASq0+0gpsDv0lNUWrBwwOgbA/GdxKqhRuyrnwpT?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: ee1e552f-92f2-4728-1251-08de763ec75e
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Feb 2026 20:28:33.7282
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PfyiOXwOdc6r0ez4cNA1uwg2DjdVceAsuCiVMhkhUSCKZ/QoYP6DSmsJcQIuZnuT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7346

I suspect the sdma_copy_bo ones will end up being spammy but they can live =
for now.

This patch is
Reviewed-By: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, February 20, 2026 7:05 AM
To: criu@lists.linux.dev
Cc: Francis, David; Tvrtko Ursulin
Subject: [RFC 14/26] plugins/amdgpu: Remove plugin_log_msg()

The extra debug build log helper does not seem very useful and some of
them do not even compile. Lets just remove it and replace with the
standard pr_debug. In case of too much noise, we can later re-evaluate
to remove some of the not very useful log messages.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 plugins/amdgpu/amdgpu_plugin.c      | 42 ++++++++++++++++-------------
 plugins/amdgpu/amdgpu_plugin_drm.c  |  5 ++--
 plugins/amdgpu/amdgpu_plugin_util.h |  9 -------
 3 files changed, 27 insertions(+), 29 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.=
c
index 06df63de2434..b3cc3a12ce2e 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -570,7 +570,7 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *st=
orage_fp,
        src_bo_size =3D (type =3D=3D SDMA_OP_VRAM_WRITE) ? buffer_bo_size :=
 size;
        dst_bo_size =3D (type =3D=3D SDMA_OP_VRAM_READ) ? buffer_bo_size : =
size;

-       plugin_log_msg("Enter %s\n", __func__);
+       pr_debug("Enter %s\n", __func__);

        /* prepare src buffer */
        switch (type) {
@@ -605,7 +605,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *st=
orage_fp,
                pr_perror("failed to GPU map the src BO");
                goto err_src_bo_map;
        }
-       plugin_log_msg("Source BO: GPU VA: %lx, size: %lx\n", gpu_addr_src,=
 src_bo_size);
+       pr_debug("Source BO: GPU VA: %lx, size: %lx\n",
+                gpu_addr_src, src_bo_size);

        /* prepare dest buffer */
        switch (type) {
@@ -640,7 +641,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *st=
orage_fp,
                pr_perror("failed to GPU map the dest BO");
                goto err_dst_bo_map;
        }
-       plugin_log_msg("Dest BO: GPU VA: %lx, size: %lx\n", gpu_addr_dst, d=
st_bo_size);
+       pr_debug("Dest BO: GPU VA: %lx, size: %lx\n",
+                gpu_addr_dst, dst_bo_size);

        /* prepare ring buffer/indirect buffer for command submission
         * each copy packet is 7 dwords so we need to alloc 28x size for ib
@@ -651,7 +653,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *st=
orage_fp,
                pr_perror("failed to allocate and map ib/rb");
                goto err_ib_gpu_alloc;
        }
-       plugin_log_msg("Indirect BO: GPU VA: %lx, size: %lx\n", gpu_addr_ib=
, packets_per_buffer * 28);
+       pr_debug("Indirect BO: GPU VA: %" PRIx64 ", size: %d\n",
+                gpu_addr_ib, packets_per_buffer * 28);

        resources[0] =3D h_bo_src;
        resources[1] =3D h_bo_dst;
@@ -792,7 +795,7 @@ err_src_va:
        err2 =3D amdgpu_bo_free(h_bo_src);
        if (err2)
                pr_perror("src bo free failed");
-       plugin_log_msg("Leaving sdma_copy_bo, err =3D %d\n", err);
+       pr_debug("Leaving sdma_copy_bo, err =3D %d\n", err);
        return err;
 }

@@ -818,7 +821,7 @@ void *dump_bo_contents(void *_thread_data)
                pr_perror("failed to initialize device");
                goto exit;
        }
-       plugin_log_msg("libdrm initialized successfully\n");
+       pr_debug("libdrm initialized successfully\n");

        ret =3D amdgpu_query_gpu_info(h_dev, &gpu_info);
        if (ret) {
@@ -910,7 +913,7 @@ void *restore_bo_contents(void *_thread_data)
                pr_perror("failed to initialize device");
                goto exit;
        }
-       plugin_log_msg("libdrm initialized successfully\n");
+       pr_debug("libdrm initialized successfully\n");

        ret =3D amdgpu_query_gpu_info(h_dev, &gpu_info);
        if (ret) {
@@ -970,7 +973,8 @@ void *restore_bo_contents(void *_thread_data)
                        pr_err("Failed to fill the BO using sDMA: bo_bucket=
s[%d]\n", i);
                        break;
                }
-               plugin_log_msg("** Successfully filled the BO using sDMA: b=
o_buckets[%d] **\n", i);
+               pr_debug("** Successfully filled the BO using sDMA: bo_buck=
ets[%d] **\n",
+                        i);
        }

 exit:
@@ -1004,7 +1008,7 @@ int check_hsakmt_shared_mem(uint64_t *shared_mem_size=
, uint32_t *shared_mem_magi
        if (ret)
                pr_perror("Failed to read shared mem magic");
        else
-               plugin_log_msg("Shared mem magic:0x%x\n", *shared_mem_magic=
);
+               pr_debug("Shared mem magic:0x%x\n", *shared_mem_magic);

        return 0;
 }
@@ -1644,8 +1648,9 @@ static int restore_bos(struct kfd_ioctl_criu_args *ar=
gs, CriuKfd *e)
                bo_bucket->offset =3D bo_entry->offset;
                bo_bucket->alloc_flags =3D bo_entry->alloc_flags;

-               plugin_log_msg("BO [%d] gpu_id:%x addr:%llx size:%llx offse=
t:%llx\n", i, bo_bucket->gpu_id,
-                              bo_bucket->addr, bo_bucket->size, bo_bucket-=
>offset);
+               pr_debug("BO [%d] gpu_id:%x addr:%" PRIx64 " size:%" PRIx64=
 " offset:%" PRIx64 "\n",
+                        i, bo_bucket->gpu_id, bo_bucket->addr, bo_bucket->=
size,
+                        bo_bucket->offset);
        }

        pr_info("Restore BOs Ok\n");
@@ -1713,9 +1718,9 @@ static int restore_bo_data(int id, struct kfd_criu_bo=
_bucket *bo_buckets, CriuKf
                        vma_md->new_pgoff =3D bo_bucket->restored_offset;
                        vma_md->fd =3D node_get_drm_render_device(tp_node);

-                       plugin_log_msg("adding vma_entry:addr:0x%lx old-off=
:0x%lx "
-                                      "new_off:0x%lx new_minor:%d\n",
-                                      vma_md->vma_entry, vma_md->old_pgoff=
, vma_md->new_pgoff, tp_node->drm_render_minor);
+                       pr_debug("adding vma_entry:addr:0x%lx old-off:0x%lx=
 new_off:0x%lx new_minor:%d\n",
+                                vma_md->vma_entry, vma_md->old_pgoff,
+                                vma_md->new_pgoff, tp_node->drm_render_min=
or);

                        list_add_tail(&vma_md->list, &update_vma_info_list)=
;
                }
@@ -1987,7 +1992,7 @@ int amdgpu_plugin_restore_file(int id, bool *retry_ne=
eded)
                return -1;
        }

-       plugin_log_msg("read image file data\n");
+       pr_debug("read image file data\n");

        /*
         * Initialize fd_next to be 1 greater than the biggest file descrip=
tor in use by the target restore process.
@@ -2094,7 +2099,7 @@ int amdgpu_plugin_update_vmamap(const char *in_path, =
const uint64_t addr, const
        if (plugin_disabled)
                return -ENOTSUP;

-       plugin_log_msg("Enter %s\n", __func__);
+       pr_debug("Enter %s\n", __func__);

        strncpy(path, in_path, sizeof(path));

@@ -2137,8 +2142,9 @@ int amdgpu_plugin_update_vmamap(const char *in_path, =
const uint64_t addr, const
                                *updated_fd =3D fd;
                        }

-                       plugin_log_msg("old_pgoff=3D0x%lx new_pgoff=3D0x%lx=
 fd=3D%d\n", vma_md->old_pgoff, vma_md->new_pgoff,
-                                      *updated_fd);
+                       pr_debug("old_pgoff=3D0x%lx new_pgoff=3D0x%lx fd=3D=
%d\n",
+                                vma_md->old_pgoff, vma_md->new_pgoff,
+                                *updated_fd);

                        return 1;
                }
diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plu=
gin_drm.c
index baa560537813..d0f84b46997c 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.c
+++ b/plugins/amdgpu/amdgpu_plugin_drm.c
@@ -173,7 +173,7 @@ static int restore_bo_contents_drm(int drm_render_minor=
, CriuRenderNode *rd, int
                pr_perror("failed to initialize device");
                goto exit;
        }
-       plugin_log_msg("libdrm initialized successfully\n");
+       pr_debug("libdrm initialized successfully\n");

        ret =3D amdgpu_query_gpu_info(h_dev, &gpu_info);
        if (ret) {
@@ -222,7 +222,8 @@ static int restore_bo_contents_drm(int drm_render_minor=
, CriuRenderNode *rd, int
                        pr_err("Failed to fill the BO using sDMA: bo_bucket=
s[%d]\n", i);
                        break;
                }
-               plugin_log_msg("** Successfully filled the BO using sDMA: b=
o_buckets[%d] **\n", i);
+               pr_debug("** Successfully filled the BO using sDMA: bo_buck=
ets[%d] **\n",
+                        i);

                if (bo_contents_fp)
                        fclose(bo_contents_fp);
diff --git a/plugins/amdgpu/amdgpu_plugin_util.h b/plugins/amdgpu/amdgpu_pl=
ugin_util.h
index f5f752d0b0a6..014abf35ccb6 100644
--- a/plugins/amdgpu/amdgpu_plugin_util.h
+++ b/plugins/amdgpu/amdgpu_plugin_util.h
@@ -25,15 +25,6 @@
 #endif
 #define LOG_PREFIX "amdgpu_plugin: "

-#ifdef DEBUG
-#define plugin_log_msg(fmt, ...) pr_debug(fmt, ##__VA_ARGS__)
-#else
-#define plugin_log_msg(fmt, ...) \
-       {                        \
-       }
-#endif
-
-
 /* Path where KFD device is surfaced */
 #define AMDGPU_KFD_DEVICE              "/dev/kfd"

--
2.52.0

