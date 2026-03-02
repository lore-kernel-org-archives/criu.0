Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010036.outbound.protection.outlook.com [52.101.61.36])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86613FB059
	for <criu@lists.linux.dev>; Mon,  2 Mar 2026 14:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=52.101.61.36
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772461521; cv=fail; b=cPMm4T2vxhNKut2h09DfmOpgv73m8dOykgJoZQMrDPsKsVAt20YtOxDui4kkvnHGcE4LCrPUfk1E2dDNMlS3C2+xRScUcZTdVi4Ec5CQBNs480h8MpRzwjhgroizC9XjXypWv7GJfNKN48jq+82nuJp9j9upR+sLIbNaBWlvhyI=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772461521; c=relaxed/simple;
	bh=MZak9hmlCZNP33IBRReSKq4XKPsl+fzVorPxowG18r8=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=bRuXHME2uCbK7FUgNzth+9EaRXBIopATgfVkpQAy7AGQ6JefEvDkv1x2FglMmkfK3CL49n8pQ6xMqNesDc3T+9QH7+G71lNy1447du7nuDBcZ6ZZvKV+q45a/xLgdlhL9TFjwLiMx8EFjmofoL8TTOPxFZ8wnQvu16Hsed6pO6k=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=S2Iz/Wgj; arc=fail smtp.client-ip=52.101.61.36
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="S2Iz/Wgj"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yhP1cEKwRk38vlkXjXKW8cUfyxjEvOfmguTIVnyLF7fpTqvh/mUqn0OrAubnrOvG4cZBwiSLzbdC0Z0RRnzmKSham9POLGbHBMJx1S78/wxwnPXFPlunsWDV24lTzFeNe4aJHt4Y9efk5qi4RT5ROFLVHdJJtNF4k3mVSWBFBt9Xz5K+3Aouox3HcWH0nyQH767VGVtFLx1QGAiYpzjoIXLTPcZ1wbQsKpD/nsf/8BRqzju7HC94YoCprfWjlaHqZkxpCR/XDUuBmVETBWxFqAXDzxFaX43w3WQMImjga1adqfv7TomWrRQKQXTkFhSYrzwICrWzz+uUCBKvIom8ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S6lz9SIR357xPStO3j9Tk+dKNDC7979YiWoMiOYy7zo=;
 b=TK7pycMc0159Yg+Y7FEnkHVYn//G6jniRYploUx487pRQlPNfd98KYGqP2WKhTs5Ou+ujpM+c2I1vxrXfJjwGVFG3D5lB4hoNWSXMI4d6q21YcKKV5wU4wZ3dwnnCVJV6uqSSDImZA3LudqIGRaC31JDCpyJvlzYT8rDw7BFB/E6toywagHzZLMvZYydM1//JuEEPEOEKPZh1cEOReDlnU+qE7mAAU2USdDjNunNwGDis/9YRDgoD/fPMdlsawRQaSRn++6OD9zYUolCnLPGjjPB5yG/b2+kyIYvvfKM8M3K+nAgMMhtKjOAV8cmmm6Wo/xMQPx++qQdZ6OLI08DpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S6lz9SIR357xPStO3j9Tk+dKNDC7979YiWoMiOYy7zo=;
 b=S2Iz/WgjJU7JL8NWd+eA/FLZYaACm6WM4XGKNhyWWxEPFeNh9RKL6BJfBFawC9rdb3zsnd0CE4vMsozKGAV04j0Lcu531ftL84c7tBpdeMcUICWGfydcKR0alYJYQJHM2kLku08bTMFuowD0yq0agyf7SlodVbQnb8LBXpZfUks=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by DM4PR12MB6009.namprd12.prod.outlook.com (2603:10b6:8:69::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9654.21; Mon, 2 Mar
 2026 14:25:15 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%3]) with mapi id 15.20.9632.015; Mon, 2 Mar 2026
 14:25:14 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [RFC 14/26] plugins/amdgpu: Remove plugin_log_msg()
Thread-Topic: [RFC 14/26] plugins/amdgpu: Remove plugin_log_msg()
Thread-Index: AQHcomE9dBzZWfmbj0CkMTIeA7FD+bWXCk9PgAP5gQCAAFfn1A==
Date: Mon, 2 Mar 2026 14:25:14 +0000
Message-ID:
 <SA1PR12MB81448A382D608996571F0683EF7EA@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
 <20260220120514.4540-15-tvrtko.ursulin@igalia.com>
 <SA1PR12MB8144449953ECC35BC4BF3D92EF73A@SA1PR12MB8144.namprd12.prod.outlook.com>
 <fb3c1028-a93e-4ade-a456-00fe9d2173a1@igalia.com>
In-Reply-To: <fb3c1028-a93e-4ade-a456-00fe9d2173a1@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Enabled=True;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SetDate=2026-03-02T14:25:14.034Z;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Name=Open
 Source;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_ContentBits=1;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Method=Privileged;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|DM4PR12MB6009:EE_
x-ms-office365-filtering-correlation-id: 0569958c-f088-4162-1202-08de78678557
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|38070700021;
x-microsoft-antispam-message-info:
 GqpTw7qMjILuHvI2TlaQcKM6gscTtSz8UQv1T8ZhF8MBH/vpPbN3hPrpbhNyUstYwlvVTHupzFSw+jqocN3v/rjjSZcMnOGqGkcUWiJoTvpuh2o24MA1K5GOg1SagkSCP8ZfCbx7A7rl92mqWXeo/XvtvT5b8aPgPSiZIqGb+vGzO80IEg2BfbBCoQlLvf3tuiyA8SRrvaFIWiBKzQuaR4xJAcpr5qeSJqsHapOl9cz8ngzfGEethM4Fh0nqFba9I0l/wFWxJ5hVOtEdA9UK/4auLMaHLlInFoJLypxaiL+9Pzk3OjFrPpGFNVWFAD5wmLkdvW7Ak/YrwZd/47Fmh6R4u5ehaNcP3oqD08pcme3bZNwGoOm+j9q4daWk63DpeuZzWW0tsu+r4R+Qo1Mcv6tznfzAj+RtxjKB9wZR5xb4EVUG9iz1jhTQlFt1BA773Z51/f7UjzK9hdAZIDWbdN3XJSDU8vyeO+xBvpqW25jLjVrkkd2f/v6MGwyonaQAxPmAfUxTNgX/W7o1mq9vix0pe1cJYQjetAcPiXoP3iGllWRuwpiThhnKNJQLV1AkUycuiAjW3LUL+9VDDNiiKubjCidRmTKeir4BmQ3iAmk65uR+tbp8fYXL/e63uurjaCey5LsxxC+opdisGTd/J9uHodOlv9f+23I9miy3QmUeu7STfhm70F/E4sHDHGiX7rliuZlTDnXeT6ODNQuXZClxCQs621jwP+vDhdXnjz5OnxaJ5xKqUhBDk+4+QsBwXqsMgYsWuR3ApV6XlzL8R/dyq+C2Iq3ewex7To8b1vU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?s+ImdZE1jKsszrPFiGDlbIy264AVkIiAHoRsf2KL+17JfZDfTm5ye4UtB6Me?=
 =?us-ascii?Q?rSlBLdK2n/wYkGtikGlP10FnbitUYgdP2di+zkentd0dMDpwsDgUFKgSPb1e?=
 =?us-ascii?Q?TxOLMmnzDCh44hIVcw3V4DbmpIPEFoCzLFf/PA50VopSXgbOtG03UMkZB9jx?=
 =?us-ascii?Q?KCXRcgx6Xb1XUGYeQkcx8hItFrST+O+URSjYJIp4k/JqUPlqsZcN0mLk6Ltn?=
 =?us-ascii?Q?5qn/yLX6vjTiOFYhZ8VyrbzHrmTILD9E1Mf4qaBioMe2kKn+uaNvWtFQXI2x?=
 =?us-ascii?Q?NyihOxmsVt/8XBdeD3YGXDcfAMv6V8Z2WZ0ZKqIKKFPPnIYIl+jGOtDUNYrA?=
 =?us-ascii?Q?5mYbGRiPqEnKeWkfjjXlmmwbKmXAcxAJ109JcaOPPOl0qTtkwvXXgggjoL6J?=
 =?us-ascii?Q?a4d33GRBEOzxU+ysC0wfERKmvpFfTh1WfNAFArjiDhzeSin5D5wjMtQjj8ih?=
 =?us-ascii?Q?pYQl5bCQVHJZKPWLpBt0j6e2eGSm/UYV4LUfNVOW3Xy86WAy/pK4tiixEwpf?=
 =?us-ascii?Q?sL4G9HKlsg/oPs9PVYUiJxn7ljXvUCpQmJDBYSIIP01DqUojF9d3czzyhuYC?=
 =?us-ascii?Q?wVfCGbErZxnQBZ1i4lBk1XDpawhebqJ/bqw1Z9psHH+UB9O3/XBpss+vw37s?=
 =?us-ascii?Q?GNa13Hq2MdDOITVQUm0/ZN9hBjtNf2qCKAv4itBFY8iGQlAC5oPMlc+v29sK?=
 =?us-ascii?Q?0z3gQiev33cLN8qVu4mHzD8hVkWkExotKN5t7ugLSLe2kXto94IDcMmIEn3e?=
 =?us-ascii?Q?Cry9OnDus2nEjrSJXuikUU5IaU2TOMNDqgSE/cm7L/v3ozrqPTeDLsZHB0TT?=
 =?us-ascii?Q?LfUzbFU6iGQVQwOc2EFumquOXa7DHTk6en/Uso1YJF4BZIf77cTTJQMqAQ/q?=
 =?us-ascii?Q?iSw/SunN2bUHdset3cwKck4Y7+mLaezvAh8EwKTTC2JShh5z3Olx6VDT9VNP?=
 =?us-ascii?Q?Wl5gBrCJM0Klf4feTIYJ46cAWZZTg1f3CxaNMbO6W/hzwCwSQwq/2FAM8ivc?=
 =?us-ascii?Q?ekjPCQd7qDZXurDzvmk46pVdHeHdPlaMIhAWbutdkTT8tnQV4nAIw3dkVKkp?=
 =?us-ascii?Q?7TvpZeRUrJRNPngDFIBrwQjEBvcq45ajunLZUT+T1CO1owWo3+XygCl6xWOn?=
 =?us-ascii?Q?bR4pUHbG0WfzCphJDGcsdVrDyX2MAMadOc6B/SWOT1pMM/gJ9FCkxSPtrWsD?=
 =?us-ascii?Q?z65tuWRadgVxA5jbp+tKoXF16Bt159ZzDob4Wqq3v/pq5J4FcDs1OKkLTmku?=
 =?us-ascii?Q?rj+8t9h5ajrHXJCJDazeiN5N0QqncXe7+6bDJvlDGH6Rta7b5HmxITvHCLMS?=
 =?us-ascii?Q?6FlMTX7fpr6RERVUQITu8CxcRr/2SawZkyFl8Qr4OKyyP9V1q5Yc6y10Ul8p?=
 =?us-ascii?Q?jV/E1ca44xpRWOdJIJllB88PEVrQ8PKh4KNUWe5FsT6elggvy3Dk9XyOzKqE?=
 =?us-ascii?Q?RuuhSPfisUoSpTT8rVlvlmdhpxX7yRzmXh3juylqq5q9hN7XfxByBHR30Bh1?=
 =?us-ascii?Q?GsSZoSf9mFpcZiaLmqeTLCrhWuvi5h/tX+rqBvnEr9ZHeTzsDW9FbG4E4IPo?=
 =?us-ascii?Q?5yyvZtYfonv4EpkglwL/iBxe7PpVRzVu2yGVgmR7fOAFpJMXGQ1eMN+tPAVw?=
 =?us-ascii?Q?1TIEL6Bsb+k/L2j/Snsd5A5M/r+AVnShOIoB/t82jc6MQSgZ5eG5jCXFgY+y?=
 =?us-ascii?Q?FoRGn4UAZin/5F7QzprBaMLCaN/LgxHCOy6qnW6neL3sd4+5?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 0569958c-f088-4162-1202-08de78678557
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Mar 2026 14:25:14.6637
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: outjMUxDCfrc8GYmX488T53tWxr5lubMTJT7b+cwUBpCajGIps1r2Z3dgbLFw/8k
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6009



>> I suspect the sdma_copy_bo ones will end up being spammy but they can li=
ve for now.

> Perhaps it would be enough to move those pr_debugs under the relevant
> failure paths? That is, only for the error logs which can fail due VA
> conflicts. For the success case I don't think it is too useful to have
> them. And the "entering and leaving" function remove altogether?

Sounds good to me. As far as I know, these debug prints never get enabled,
so no one will raise a fuss at their removal.

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Monday, March 2, 2026 4:09 AM
To: Francis, David; criu@lists.linux.dev
Subject: Re: [RFC 14/26] plugins/amdgpu: Remove plugin_log_msg()


On 27/02/2026 20:28, Francis, David wrote:
> I suspect the sdma_copy_bo ones will end up being spammy but they can liv=
e for now.

Perhaps it would be enough to move those pr_debugs under the relevant
failure paths? That is, only for the error logs which can fail due VA
conflicts. For the success case I don't think it is too useful to have
them. And the "entering and leaving" function remove altogether?

Regards,

Tvrtko

> This patch is
> Reviewed-By: David Francis <David.Francis@amd.com>
>
> ________________________________________
> From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Sent: Friday, February 20, 2026 7:05 AM
> To: criu@lists.linux.dev
> Cc: Francis, David; Tvrtko Ursulin
> Subject: [RFC 14/26] plugins/amdgpu: Remove plugin_log_msg()
>
> The extra debug build log helper does not seem very useful and some of
> them do not even compile. Lets just remove it and replace with the
> standard pr_debug. In case of too much noise, we can later re-evaluate
> to remove some of the not very useful log messages.
>
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> ---
>   plugins/amdgpu/amdgpu_plugin.c      | 42 ++++++++++++++++-------------
>   plugins/amdgpu/amdgpu_plugin_drm.c  |  5 ++--
>   plugins/amdgpu/amdgpu_plugin_util.h |  9 -------
>   3 files changed, 27 insertions(+), 29 deletions(-)
>
> diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugi=
n.c
> index 06df63de2434..b3cc3a12ce2e 100644
> --- a/plugins/amdgpu/amdgpu_plugin.c
> +++ b/plugins/amdgpu/amdgpu_plugin.c
> @@ -570,7 +570,7 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *=
storage_fp,
>          src_bo_size =3D (type =3D=3D SDMA_OP_VRAM_WRITE) ? buffer_bo_siz=
e : size;
>          dst_bo_size =3D (type =3D=3D SDMA_OP_VRAM_READ) ? buffer_bo_size=
 : size;
>
> -       plugin_log_msg("Enter %s\n", __func__);
> +       pr_debug("Enter %s\n", __func__);
>
>          /* prepare src buffer */
>          switch (type) {
> @@ -605,7 +605,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *=
storage_fp,
>                  pr_perror("failed to GPU map the src BO");
>                  goto err_src_bo_map;
>          }
> -       plugin_log_msg("Source BO: GPU VA: %lx, size: %lx\n", gpu_addr_sr=
c, src_bo_size);
> +       pr_debug("Source BO: GPU VA: %lx, size: %lx\n",
> +                gpu_addr_src, src_bo_size);
>
>          /* prepare dest buffer */
>          switch (type) {
> @@ -640,7 +641,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *=
storage_fp,
>                  pr_perror("failed to GPU map the dest BO");
>                  goto err_dst_bo_map;
>          }
> -       plugin_log_msg("Dest BO: GPU VA: %lx, size: %lx\n", gpu_addr_dst,=
 dst_bo_size);
> +       pr_debug("Dest BO: GPU VA: %lx, size: %lx\n",
> +                gpu_addr_dst, dst_bo_size);
>
>          /* prepare ring buffer/indirect buffer for command submission
>           * each copy packet is 7 dwords so we need to alloc 28x size for=
 ib
> @@ -651,7 +653,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *=
storage_fp,
>                  pr_perror("failed to allocate and map ib/rb");
>                  goto err_ib_gpu_alloc;
>          }
> -       plugin_log_msg("Indirect BO: GPU VA: %lx, size: %lx\n", gpu_addr_=
ib, packets_per_buffer * 28);
> +       pr_debug("Indirect BO: GPU VA: %" PRIx64 ", size: %d\n",
> +                gpu_addr_ib, packets_per_buffer * 28);
>
>          resources[0] =3D h_bo_src;
>          resources[1] =3D h_bo_dst;
> @@ -792,7 +795,7 @@ err_src_va:
>          err2 =3D amdgpu_bo_free(h_bo_src);
>          if (err2)
>                  pr_perror("src bo free failed");
> -       plugin_log_msg("Leaving sdma_copy_bo, err =3D %d\n", err);
> +       pr_debug("Leaving sdma_copy_bo, err =3D %d\n", err);
>          return err;
>   }
>
> @@ -818,7 +821,7 @@ void *dump_bo_contents(void *_thread_data)
>                  pr_perror("failed to initialize device");
>                  goto exit;
>          }
> -       plugin_log_msg("libdrm initialized successfully\n");
> +       pr_debug("libdrm initialized successfully\n");
>
>          ret =3D amdgpu_query_gpu_info(h_dev, &gpu_info);
>          if (ret) {
> @@ -910,7 +913,7 @@ void *restore_bo_contents(void *_thread_data)
>                  pr_perror("failed to initialize device");
>                  goto exit;
>          }
> -       plugin_log_msg("libdrm initialized successfully\n");
> +       pr_debug("libdrm initialized successfully\n");
>
>          ret =3D amdgpu_query_gpu_info(h_dev, &gpu_info);
>          if (ret) {
> @@ -970,7 +973,8 @@ void *restore_bo_contents(void *_thread_data)
>                          pr_err("Failed to fill the BO using sDMA: bo_buc=
kets[%d]\n", i);
>                          break;
>                  }
> -               plugin_log_msg("** Successfully filled the BO using sDMA:=
 bo_buckets[%d] **\n", i);
> +               pr_debug("** Successfully filled the BO using sDMA: bo_bu=
ckets[%d] **\n",
> +                        i);
>          }
>
>   exit:
> @@ -1004,7 +1008,7 @@ int check_hsakmt_shared_mem(uint64_t *shared_mem_si=
ze, uint32_t *shared_mem_magi
>          if (ret)
>                  pr_perror("Failed to read shared mem magic");
>          else
> -               plugin_log_msg("Shared mem magic:0x%x\n", *shared_mem_mag=
ic);
> +               pr_debug("Shared mem magic:0x%x\n", *shared_mem_magic);
>
>          return 0;
>   }
> @@ -1644,8 +1648,9 @@ static int restore_bos(struct kfd_ioctl_criu_args *=
args, CriuKfd *e)
>                  bo_bucket->offset =3D bo_entry->offset;
>                  bo_bucket->alloc_flags =3D bo_entry->alloc_flags;
>
> -               plugin_log_msg("BO [%d] gpu_id:%x addr:%llx size:%llx off=
set:%llx\n", i, bo_bucket->gpu_id,
> -                              bo_bucket->addr, bo_bucket->size, bo_bucke=
t->offset);
> +               pr_debug("BO [%d] gpu_id:%x addr:%" PRIx64 " size:%" PRIx=
64 " offset:%" PRIx64 "\n",
> +                        i, bo_bucket->gpu_id, bo_bucket->addr, bo_bucket=
->size,
> +                        bo_bucket->offset);
>          }
>
>          pr_info("Restore BOs Ok\n");
> @@ -1713,9 +1718,9 @@ static int restore_bo_data(int id, struct kfd_criu_=
bo_bucket *bo_buckets, CriuKf
>                          vma_md->new_pgoff =3D bo_bucket->restored_offset=
;
>                          vma_md->fd =3D node_get_drm_render_device(tp_nod=
e);
>
> -                       plugin_log_msg("adding vma_entry:addr:0x%lx old-o=
ff:0x%lx "
> -                                      "new_off:0x%lx new_minor:%d\n",
> -                                      vma_md->vma_entry, vma_md->old_pgo=
ff, vma_md->new_pgoff, tp_node->drm_render_minor);
> +                       pr_debug("adding vma_entry:addr:0x%lx old-off:0x%=
lx new_off:0x%lx new_minor:%d\n",
> +                                vma_md->vma_entry, vma_md->old_pgoff,
> +                                vma_md->new_pgoff, tp_node->drm_render_m=
inor);
>
>                          list_add_tail(&vma_md->list, &update_vma_info_li=
st);
>                  }
> @@ -1987,7 +1992,7 @@ int amdgpu_plugin_restore_file(int id, bool *retry_=
needed)
>                  return -1;
>          }
>
> -       plugin_log_msg("read image file data\n");
> +       pr_debug("read image file data\n");
>
>          /*
>           * Initialize fd_next to be 1 greater than the biggest file desc=
riptor in use by the target restore process.
> @@ -2094,7 +2099,7 @@ int amdgpu_plugin_update_vmamap(const char *in_path=
, const uint64_t addr, const
>          if (plugin_disabled)
>                  return -ENOTSUP;
>
> -       plugin_log_msg("Enter %s\n", __func__);
> +       pr_debug("Enter %s\n", __func__);
>
>          strncpy(path, in_path, sizeof(path));
>
> @@ -2137,8 +2142,9 @@ int amdgpu_plugin_update_vmamap(const char *in_path=
, const uint64_t addr, const
>                                  *updated_fd =3D fd;
>                          }
>
> -                       plugin_log_msg("old_pgoff=3D0x%lx new_pgoff=3D0x%=
lx fd=3D%d\n", vma_md->old_pgoff, vma_md->new_pgoff,
> -                                      *updated_fd);
> +                       pr_debug("old_pgoff=3D0x%lx new_pgoff=3D0x%lx fd=
=3D%d\n",
> +                                vma_md->old_pgoff, vma_md->new_pgoff,
> +                                *updated_fd);
>
>                          return 1;
>                  }
> diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_p=
lugin_drm.c
> index baa560537813..d0f84b46997c 100644
> --- a/plugins/amdgpu/amdgpu_plugin_drm.c
> +++ b/plugins/amdgpu/amdgpu_plugin_drm.c
> @@ -173,7 +173,7 @@ static int restore_bo_contents_drm(int drm_render_min=
or, CriuRenderNode *rd, int
>                  pr_perror("failed to initialize device");
>                  goto exit;
>          }
> -       plugin_log_msg("libdrm initialized successfully\n");
> +       pr_debug("libdrm initialized successfully\n");
>
>          ret =3D amdgpu_query_gpu_info(h_dev, &gpu_info);
>          if (ret) {
> @@ -222,7 +222,8 @@ static int restore_bo_contents_drm(int drm_render_min=
or, CriuRenderNode *rd, int
>                          pr_err("Failed to fill the BO using sDMA: bo_buc=
kets[%d]\n", i);
>                          break;
>                  }
> -               plugin_log_msg("** Successfully filled the BO using sDMA:=
 bo_buckets[%d] **\n", i);
> +               pr_debug("** Successfully filled the BO using sDMA: bo_bu=
ckets[%d] **\n",
> +                        i);
>
>                  if (bo_contents_fp)
>                          fclose(bo_contents_fp);
> diff --git a/plugins/amdgpu/amdgpu_plugin_util.h b/plugins/amdgpu/amdgpu_=
plugin_util.h
> index f5f752d0b0a6..014abf35ccb6 100644
> --- a/plugins/amdgpu/amdgpu_plugin_util.h
> +++ b/plugins/amdgpu/amdgpu_plugin_util.h
> @@ -25,15 +25,6 @@
>   #endif
>   #define LOG_PREFIX "amdgpu_plugin: "
>
> -#ifdef DEBUG
> -#define plugin_log_msg(fmt, ...) pr_debug(fmt, ##__VA_ARGS__)
> -#else
> -#define plugin_log_msg(fmt, ...) \
> -       {                        \
> -       }
> -#endif
> -
> -
>   /* Path where KFD device is surfaced */
>   #define AMDGPU_KFD_DEVICE              "/dev/kfd"
>
> --
> 2.52.0
>

