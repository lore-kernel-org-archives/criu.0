Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011056.outbound.protection.outlook.com [40.107.208.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8221E38B143
	for <criu@lists.linux.dev>; Tue, 10 Mar 2026 13:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=40.107.208.56
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773148315; cv=fail; b=jPsBsZ17A6KSTSaG8dibO3iMuqb99jAVuFqJQj503UE0/eVjJ2/7/1rCARBOYiF70iMamS89wKVo213ricoBXEd1SFX81Q6w6D/doQkO/ihJ9rKqdGWXuC4aaX9eYx7so+ZrTnfaw8KwnL42sWyopZDbzYQ9EnExwUYbfMHgccU=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773148315; c=relaxed/simple;
	bh=6IRfKHY7i+t2Lh1bFzZ80fEYDY6I/rZYi7JZ60Scc9w=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=tTwfr2Jv0QPsaOgFJs9y79xESpEP+Ub2QClZP+PZ9gSbHtkTIHT/xzvk1KKt1Q/fgkmFw23Mx+Ns/73t0maPkFLL9EfZ1M/oqMAfnlaW4X3gpp4ZHvWRgjo4la4wFnOTsUpqaoJ5i6+yDf07yyojJZ8iwXiuLcErF8BAOy6qtnM=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=aPRKmg9y; arc=fail smtp.client-ip=40.107.208.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="aPRKmg9y"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kypFmxhDF+6tfo/p8m6J4A9TLrU/+9h2zP3lK3uYO9kRqFfFoxk8af22wyUSPh6iNbbMDH5cF3LSlty/e5reaCc2DEGgw3eGnU5M4is8roG+GXrua4GRVZeOC7O0h4V2mBa8SbPe0nTBlPZNBDVZh8z92dwUJ5B2GW7Q/0wTPgzD+aW2fwxjgFhughgnrVvv/KI5vs8ohCBqtGrkWTrXgEqlKXlzKluSFOSeHbW3tCZJLxScFpUppikDEB8AEXyeONHEPQWugL5MnUGDVM3NwIEmcXOdARaXiwcVHhkpuclT30AV7MnUMuNs1WFSb549643T8PIAbmwDW3CabVmGTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6s80qUmZEZy7JaeN+oQiZEnYNzqwSOQnJHCur+99tPA=;
 b=ngGn3stwuIx5zVjTOVqaco0piqDcSL5nOEEPRh5NBUU5N9blToDDb0db1M6Um2iXTySt7Kfa8R3tfRsGngGeHIxtp2TgtKLnLYbXbSS/qD/jKN95pm36SpDEq/qMuhHSG9WwIQTw3ec8TmRUaY+2RWilXU4LtI0EO3lS5OzOK58aI32hERZ0ZUJOIimrMkmJaFhDP92k6zynUpphcgPuTS5q+A0VoQYAaYiyR7r8QfplPsR8jHhhSNE0RUC+x3IP+4p419RWHyhfdB2qhQiVRsyHe0SkLAWoofC/hjKA9pc9tp4IVMA63/ZZBuyp+V8i1ci1QmpxxGxYF3mfIoBxkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6s80qUmZEZy7JaeN+oQiZEnYNzqwSOQnJHCur+99tPA=;
 b=aPRKmg9y2Eeqjn+bYqegXAXilnpYCVr9qMFpJG6meToMq+MI6WyYOpmdLLjK4a14bEEAgpEOgHQ9zVyFKKP6HAcjftmIOpCGsZc7U2O7HTbZRI6rRDzSZSokhc1NUyjll3JyVzXawA/fVcIzXICI9fkbee9C7BLirThvH8xLLC0=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by CH3PR12MB7572.namprd12.prod.outlook.com (2603:10b6:610:144::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9700.11; Tue, 10 Mar
 2026 13:11:47 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%3]) with mapi id 15.20.9700.010; Tue, 10 Mar 2026
 13:11:46 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [RFC 18/26] plugins/amdgpu: Convert away from libc buffered file
 IO
Thread-Topic: [RFC 18/26] plugins/amdgpu: Convert away from libc buffered file
 IO
Thread-Index: AQHcomE+ihc7e5vsoUCfBc+yrHq3FrWmbpAAgAFrafk=
Date: Tue, 10 Mar 2026 13:11:46 +0000
Message-ID:
 <SA1PR12MB81441007F8ADB0C6D6A7D692EF46A@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
 <20260220120514.4540-19-tvrtko.ursulin@igalia.com>
 <05fe0a6c-6083-428e-9ac4-4bb097935e6c@igalia.com>
In-Reply-To: <05fe0a6c-6083-428e-9ac4-4bb097935e6c@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Enabled=True;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SetDate=2026-03-10T13:11:46.260Z;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Name=Open
 Source;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_ContentBits=1;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Method=Privileged;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|CH3PR12MB7572:EE_
x-ms-office365-filtering-correlation-id: 956435f7-073f-4733-cca5-08de7ea69562
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|22082099002|38070700021|17002099006;
x-microsoft-antispam-message-info:
 V7cOaZkJy7yxgK2M5LNAjxhzisf9a0QxtXc8YvpDdAJLcY5Vmt0AwG3XexPNbw3wT5k60JptAdGpVzelskvuV/Fj9/PZ96zefR8ldBuIFB1ZNbzFRFYRm1AGvvh/r203f/N+RYn9wsdHx8/P8z/Ywke5QGQTCoaDSk6i8U3mRLbsJGtBWCerrBwQdXQFh7uDh2koxWSzkURDBM0Iiaj3Wlg2um7anj6sYgxHeLID/373IlRYkzryTq0VS6eGWN6t5PjeQOn02UQHIb5NfpWExqvR79IUTzgGN53m7oTjuJotMFWj2e+ZMQqnh0wszVexEMP27N8usqQFnDK+8+2epjJEAoIPWWyhcSAiZgmCYWsH/ORZsjyI0EJ1Bw2jGxli7Gyn7lrdVzOqwGoEmnRfE79733RnVCAE8YteKp5zy74XLMvKpUvX2A5hyvv9i/06KjgpEoPIY2zY6GpHzLYUA7yyVIjfwQ/9Q6zmWE9I8RN6rcI3BvtyqyHUJDA8/sTxqukkNulyLawIxo1pDlR0eXIlimkGYa186fux3yYBuQp0HtgFoTKjy2J4O/RES3B12Cj+N/7N34RJOMPM5vnr+HrRwl8SAlKLI5VQY6bxTotPaZJiMGcr4cEONkN8USB9l9KyjNTiVT35QBJkehzX4i/KMU6aQZIDZRTToy3Pna6UmFGtE7WG0L+I2ABziImecaEh/Q2uukPn0K1JAlIjTrMbjjsmX6FaQu2EkBMreTZpMG/51BpVDSW5PcmEHYIgV43RXU2htZDmRpizKOmiCGRMnPinOCAXMRN/vcFPrh0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(22082099002)(38070700021)(17002099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?oHqJTMs1sHkQCSoYn7u6eX3X2erVHTvFY7SKWs6diRSXetpiy9+qkxDWBlaB?=
 =?us-ascii?Q?viScFlxtnVY//4LhFB1VKKjyIkrHAhmFzrHVzflBhDs9InYymvLHCRQ2c6cm?=
 =?us-ascii?Q?hcEmI2QflqPO+MzCQWzeJqQR0nFL0qiH0BSTFP/Mguq2S8lPBwLedehd3Xo0?=
 =?us-ascii?Q?IHvmwyvuE0kXJAn87hdhQOQ2zYD/cj/CzuRZ0ArgzATB+Z1XgKAXzaH+uCmf?=
 =?us-ascii?Q?QURoVTqB6wo4V6OiF7266+zmCMdbBXl6nl/sN1Lt7KFVy9OYkegDPnYToCYy?=
 =?us-ascii?Q?UZoCoD93IjXNTcCwXVGptGoCPUeX9LvHxVXp2tKOezKXddrGbiPZxhgFwwio?=
 =?us-ascii?Q?9+RlEXBo5MqrIqXH1a15Qjg9Zm2nVjh3UAaoYaBQ5qwf6tNfSfpPid/fkWnn?=
 =?us-ascii?Q?GZL1Vuv0MOkydFCdvS8PT5OolfBY0qmM9rQP3Aib0eSkOo9IAXCIbGkavXmk?=
 =?us-ascii?Q?Dm0k0PaoZkdW6dlmpZWyrrDXTtRxtkIZa4eNOG8pMZIVxze4HZ8rX0nc+hCt?=
 =?us-ascii?Q?CIzyO1BhhB/zfAeQ3fnOXa0Edcea+9vghD0vrcWnANHbo3Ol4stKfUrqj5Kr?=
 =?us-ascii?Q?hDNFCjgJRJ6RglRnQ28nvqeo4HNCouOiPermRa9JhyF4xixkHpLoZ1ZDE/oV?=
 =?us-ascii?Q?/HH3ZXEK4V/cjD84LcQQ8O1cbmvAmq9HaCkqVmTJGThaNUD9G2ho1xAh9RHJ?=
 =?us-ascii?Q?eiZMx4AR4BEKXul5zap6R5JD9srSnH0TV/XOQrfrt9DFYneK8hJ3kvoaTipc?=
 =?us-ascii?Q?wZA4ZHINoH3OqVVVUbwa5L2Hrvg+Oyt6ZpeNlJLYX4PTc/fvoKy2CiGJT78n?=
 =?us-ascii?Q?cXyK31UR94eA+c+6WAIFnwN8pS34H2/U+YKMp/kEYmaTm3XNh8qobKFD+Qlx?=
 =?us-ascii?Q?ZqYDeo/1FOPVYNraK2IB3j1NpAZ3cPxmdYee99JjMBeYi+QYutyZvs6/kUMu?=
 =?us-ascii?Q?lq0TDRdXkiLKpy+TIfq2ZhLwew4tC3x1IQyIQa8XxRk+FZKKlbWQn6d0HOd/?=
 =?us-ascii?Q?hFkUd7tvvj0ssqIkwOh+uUu9neLF3Hwbafy19hymIcQVZ+moMQjI1XtinR/J?=
 =?us-ascii?Q?gB/9c5Z27i9fUTcG6Y7HjxlGbtcgHHfPKcmHqkk5JF+oZ+wx4sqE53WKamx0?=
 =?us-ascii?Q?p9u8LZUG8EaKve5u8TkkxTMYjtioWXRZAQLO4khRC5ikLSndWHTORPqelWZe?=
 =?us-ascii?Q?OxxvnB91boVdj9YzDly49tR6QzFnyvMJH/lS9OwbNpQfZ87eB5t9VOirGfDS?=
 =?us-ascii?Q?r7KCRyiXTzRqgSpcwVp0w4zDt1aivl9buZ3HXJ507wta28mYoay+KceFV9ac?=
 =?us-ascii?Q?rKFDMQwO6iiV5eaRGXf45EEfkhJE7pFMlE+Eiy0Mcn0c7VYYcM+6RYjktoHG?=
 =?us-ascii?Q?VZOQx+csVQZXwlJhxk7o1pfIMuFLCm6Bca53jB1Sh2aw679vasGbOHYPplhz?=
 =?us-ascii?Q?XBDme0/3b1WIzEnPp+hBKbErpgDHc1zO460Px4HrZrxuB/ZCEHRzBg+b8tbX?=
 =?us-ascii?Q?TkuAXdlOuhDSX9XYJPS8SaaNELeBhEj/zriZxuAljiKPMb5+I1HkkWSV5pg8?=
 =?us-ascii?Q?OcF+9pQAWqaeQ/+6zvUEZtDpkcpQuJWgQ1or6uTJa4OZeE8RTuRkxUM4MqSV?=
 =?us-ascii?Q?A4nZfdmKiaMUYNm8JEwNj3mYeaLXMnuWLp+FJNBgUFFcCE1yCp7I2kI7r25S?=
 =?us-ascii?Q?B0kEpWip4B+gdazUgxs1yE1gSeIpqv8vYvsbcx/wuHWKpi1n?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 956435f7-073f-4733-cca5-08de7ea69562
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Mar 2026 13:11:46.8908
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: st8Yh23MjvFZFAf8XMulAW/LnQkVNasc8Sax6xhgcZZGxDn4UX1h7crnZ61ZczsO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7572

Right, forgot to reply after clarification

This patch and patch 17 are
Reviewed-By: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Monday, March 9, 2026 11:30 AM
To: criu@lists.linux.dev
Cc: Francis, David
Subject: Re: [RFC 18/26] plugins/amdgpu: Convert away from libc buffered fi=
le IO


Gentle ping on this one, and patch 17 as well. If those two are reviewed
I can implement the small tweaks as agreed and re-spin the series up to
patch 20. That would be purely cleanup and then I keep churning at the
real stuff.

Tvrtko

On 20/02/2026 12:05, Tvrtko Ursulin wrote:
> Currently the code contains multiple places where callers expect the errn=
o
> to be valid (implied by calling pr_perror to log file IO errors) after
> calling open_img_file(), read_fp() and write_fp() helpers. Problem there
> is that those helpers can destroy the errno courtesy of themselves
> emitting log messages via fprintf.
>
> Furthermore, the callers then sometimes invent the errors to return back
> to the caller, or even outside of the plugin.
>
> On top of that there is no benefit to buffered file IO given the plugin
> reads and writes in buffer object size chunks, so it it preferrable to
> just go direct and avoid any possibility of extra copying to and from lib=
c
> temporary buffers.
>
> So lets just convert it all in one swoop to POSIX IO and make sure correc=
t
> errnos are always propagated to the caller (including to CRIU core).
>
> Hopefully this removes all instances of incorrect pr_perror log messages.
>
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> ---
>   plugins/amdgpu/amdgpu_plugin.c        | 126 ++++++++++++--------------
>   plugins/amdgpu/amdgpu_plugin_dmabuf.c |  14 ++-
>   plugins/amdgpu/amdgpu_plugin_drm.c    |  32 +++----
>   plugins/amdgpu/amdgpu_plugin_util.c   | 106 ++++++++++++----------
>   plugins/amdgpu/amdgpu_plugin_util.h   |   8 +-
>   5 files changed, 140 insertions(+), 146 deletions(-)
>
> diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugi=
n.c
> index a653ba1aa2d9..dc808fe32373 100644
> --- a/plugins/amdgpu/amdgpu_plugin.c
> +++ b/plugins/amdgpu/amdgpu_plugin.c
> @@ -557,7 +557,7 @@ void free_and_unmap(uint64_t size, amdgpu_bo_handle h=
_bo, amdgpu_va_handle h_va,
>       amdgpu_bo_free(h_bo);
>   }
>
> -int sdma_copy_bo(int shared_fd, uint64_t size, FILE *storage_fp,
> +int sdma_copy_bo(int shared_fd, uint64_t size, int storage_fd,
>                void *buffer, size_t buffer_size, amdgpu_device_handle h_d=
ev,
>                uint64_t max_copy_size, enum sdma_op_type type, bool do_no=
t_free)
>   {
> @@ -689,7 +689,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *=
storage_fp,
>               memset(ib, 0, packets_per_buffer * 28);
>
>               if (type =3D=3D SDMA_OP_VRAM_WRITE) {
> -                     err =3D read_fp(storage_fp, buffer, min(bytes_remai=
n, buffer_bo_size));
> +                     err =3D img_read(storage_fd, buffer,
> +                                    min(bytes_remain, buffer_bo_size));
>                       if (err) {
>                               pr_perror("failed to read from storage");
>                               goto err_bo_list;
> @@ -764,7 +765,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *=
storage_fp,
>               }
>
>               if (type =3D=3D SDMA_OP_VRAM_READ) {
> -                     err =3D write_fp(storage_fp, buffer, buffer_bo_size=
 - buffer_space_remain);
> +                     err =3D img_write(storage_fd, buffer,
> +                                     buffer_bo_size - buffer_space_remai=
n);
>                       if (err) {
>                               pr_perror("failed to write out to storage")=
;
>                               goto err_cs_submit_ib;
> @@ -817,11 +819,11 @@ void *dump_bo_contents(void *_thread_data)
>       struct amdgpu_gpu_info gpu_info =3D { 0 };
>       amdgpu_device_handle h_dev;
>       size_t max_bo_size =3D 0, image_size =3D 0, buffer_size;
> +     int bo_contents_fd =3D -1;
>       uint64_t max_copy_size;
>       uint32_t major, minor;
>       int num_bos =3D 0;
>       int i, ret =3D 0;
> -     FILE *bo_contents_fp =3D NULL;
>       void *buffer =3D NULL;
>       char img_path[40];
>
> @@ -862,10 +864,9 @@ void *dump_bo_contents(void *_thread_data)
>       }
>
>       snprintf(img_path, sizeof(img_path), IMG_KFD_PAGES_FILE, thread_dat=
a->id, thread_data->gpu_id);
> -     bo_contents_fp =3D open_img_file(img_path, true, &image_size);
> -     if (!bo_contents_fp) {
> -             pr_perror("Cannot fopen %s", img_path);
> -             ret =3D -EIO;
> +     bo_contents_fd =3D open_img_file(img_path, true, &image_size);
> +     if (bo_contents_fd < 0) {
> +             ret =3D bo_contents_fd;
>               goto exit;
>       }
>
> @@ -879,8 +880,9 @@ void *dump_bo_contents(void *_thread_data)
>               num_bos++;
>
>               /* perform sDMA based vram copy */
> -             ret =3D sdma_copy_bo(bo_buckets[i].dmabuf_fd, bo_buckets[i]=
.size, bo_contents_fp, buffer, buffer_size, h_dev, max_copy_size,
> -                                SDMA_OP_VRAM_READ, false);
> +             ret =3D sdma_copy_bo(bo_buckets[i].dmabuf_fd, bo_buckets[i]=
.size,
> +                                bo_contents_fd, buffer, buffer_size, h_d=
ev,
> +                                max_copy_size, SDMA_OP_VRAM_READ, false)=
;
>
>               if (ret) {
>                       pr_err("Failed to drain the BO using sDMA: bo_bucke=
ts[%d]\n", i);
> @@ -891,8 +893,8 @@ void *dump_bo_contents(void *_thread_data)
>   exit:
>       pr_info("Thread[0x%x] done num_bos:%d ret:%d\n", thread_data->gpu_i=
d, num_bos, ret);
>
> -     if (bo_contents_fp)
> -             fclose(bo_contents_fp);
> +     if (bo_contents_fd >=3D 0)
> +             close(bo_contents_fd);
>
>       xfree(buffer);
>
> @@ -909,9 +911,9 @@ void *restore_bo_contents(void *_thread_data)
>       size_t image_size =3D 0, total_bo_size =3D 0, max_bo_size =3D 0, bu=
ffer_size;
>       struct amdgpu_gpu_info gpu_info =3D { 0 };
>       amdgpu_device_handle h_dev;
> +     int bo_contents_fd =3D -1;
>       uint64_t max_copy_size;
>       uint32_t major, minor;
> -     FILE *bo_contents_fp =3D NULL;
>       void *buffer =3D NULL;
>       char img_path[40];
>       int num_bos =3D 0;
> @@ -936,10 +938,9 @@ void *restore_bo_contents(void *_thread_data)
>                                                                  SDMA_LIN=
EAR_COPY_MAX_SIZE - 1;
>
>       snprintf(img_path, sizeof(img_path), IMG_KFD_PAGES_FILE, thread_dat=
a->id, thread_data->gpu_id);
> -     bo_contents_fp =3D open_img_file(img_path, false, &image_size);
> -     if (!bo_contents_fp) {
> -             pr_perror("Cannot fopen %s", img_path);
> -             ret =3D -errno;
> +     bo_contents_fd =3D open_img_file(img_path, false, &image_size);
> +     if (bo_contents_fd < 0) {
> +             ret =3D bo_contents_fd;
>               goto exit;
>       }
>
> @@ -978,8 +979,9 @@ void *restore_bo_contents(void *_thread_data)
>
>               num_bos++;
>
> -             ret =3D sdma_copy_bo(bo_buckets[i].dmabuf_fd, bo_buckets[i]=
.size, bo_contents_fp, buffer, buffer_size, h_dev, max_copy_size,
> -                                SDMA_OP_VRAM_WRITE, false);
> +             ret =3D sdma_copy_bo(bo_buckets[i].dmabuf_fd, bo_buckets[i]=
.size,
> +                                bo_contents_fd, buffer, buffer_size, h_d=
ev,
> +                                max_copy_size, SDMA_OP_VRAM_WRITE, false=
);
>               if (ret) {
>                       pr_err("Failed to fill the BO using sDMA: bo_bucket=
s[%d]\n", i);
>                       break;
> @@ -991,8 +993,8 @@ void *restore_bo_contents(void *_thread_data)
>   exit:
>       pr_info("Thread[0x%x] done num_bos:%d ret:%d\n", thread_data->gpu_i=
d, num_bos, ret);
>
> -     if (bo_contents_fp)
> -             fclose(bo_contents_fp);
> +     if (bo_contents_fd >=3D 0)
> +             close(bo_contents_fd);
>
>       xfree(buffer);
>
> @@ -1016,9 +1018,7 @@ int check_hsakmt_shared_mem(uint64_t *shared_mem_si=
ze, uint32_t *shared_mem_magi
>
>       /* First 4 bytes of shared file is the magic */
>       ret =3D read_file(HSAKMT_SHM_PATH, shared_mem_magic, sizeof(*shared=
_mem_magic));
> -     if (ret)
> -             pr_perror("Failed to read shared mem magic");
> -     else
> +     if (!ret)
>               pr_debug("Shared mem magic:0x%x\n", *shared_mem_magic);
>
>       return 0;
> @@ -1137,15 +1137,12 @@ int amdgpu_id_for_handle(int handle)
>   static int load_img(char *filename, unsigned char **out_buf, size_t *ou=
t_len)
>   {
>       unsigned char *buf;
> -     FILE *img_fp;
> +     int fd, ret;
>       size_t len;
> -     int ret;
>
> -     img_fp =3D open_img_file(filename, false, &len);
> -     if (!img_fp) {
> -             ret =3D -ENOENT;
> -             goto out;
> -     }
> +     fd =3D open_img_file(filename, false, &len);
> +     if (fd < 0)
> +             return fd;
>
>       buf =3D xmalloc(len);
>       if (!buf) {
> @@ -1153,7 +1150,7 @@ static int load_img(char *filename, unsigned char *=
*out_buf, size_t *out_len)
>               goto out_close;
>       }
>
> -     ret =3D read_fp(img_fp, buf, len);
> +     ret =3D img_read(fd, buf, len);
>       if (ret) {
>               xfree(buf);
>       } else {
> @@ -1162,11 +1159,7 @@ static int load_img(char *filename, unsigned char =
**out_buf, size_t *out_len)
>       }
>
>   out_close:
> -     fclose(img_fp);
> -out:
> -     if (ret < 0)
> -             pr_err("Unable to read from %s", filename);
> -
> +     close(fd);
>       return ret;
>   }
>
> @@ -1956,7 +1949,7 @@ int amdgpu_plugin_restore_file(int id, bool *retry_=
needed)
>       CriuKfd *e =3D NULL;
>       struct kfd_ioctl_criu_args args =3D { 0 };
>       size_t img_size;
> -     FILE *img_fp =3D NULL;
> +     int img_fd;
>
>       *retry_needed =3D false;
>
> @@ -1967,8 +1960,8 @@ int amdgpu_plugin_restore_file(int id, bool *retry_=
needed)
>
>       snprintf(img_path, sizeof(img_path), IMG_KFD_FILE, id);
>
> -     img_fp =3D open_img_file(img_path, false, &img_size);
> -     if (!img_fp)
> +     img_fd =3D open_img_file(img_path, false, &img_size);
> +     if (img_fd < 0)
>               return amdgpu_plugin_restore_drm_file(id, retry_needed);
>
>       fd =3D open(AMDGPU_KFD_DEVICE, O_RDWR | O_CLOEXEC);
> @@ -1985,19 +1978,18 @@ int amdgpu_plugin_restore_file(int id, bool *retr=
y_needed)
>       pr_info("KFD Image file size:%ld\n", img_size);
>       buf =3D xmalloc(img_size);
>       if (!buf) {
> -             fclose(img_fp);
> +             close(img_fd);
>               return -ENOMEM;
>       }
>
> -     ret =3D read_fp(img_fp, buf, img_size);
> +     ret =3D img_read(img_fd, buf, img_size);
> +     close(img_fd);
>       if (ret) {
>               pr_perror("Unable to read from %s", img_path);
> -             fclose(img_fp);
>               xfree(buf);
>               return ret;
>       }
>
> -     fclose(img_fp);
>       e =3D criu_kfd__unpack(NULL, img_size, buf);
>       if (e =3D=3D NULL) {
>               pr_err("Unable to parse the KFD message %#x\n", id);
> @@ -2254,25 +2246,23 @@ err:
>       return ret;
>   }
>
> -FILE *get_bo_contents_fp(int id, int gpu_id, size_t tot_size)
> +static int get_bo_contents_fd(int id, int gpu_id, size_t tot_size)
>   {
>       char img_path[PATH_MAX];
>       size_t image_size =3D 0;
> -     FILE *bo_contents_fp =3D NULL;
> +     int fd;
>
>       snprintf(img_path, sizeof(img_path), IMG_KFD_PAGES_FILE, id, gpu_id=
);
> -     bo_contents_fp =3D open_img_file(img_path, false, &image_size);
> -     if (!bo_contents_fp) {
> -             pr_perror("Cannot fopen %s", img_path);
> -             return NULL;
> -     }
> +     fd =3D open_img_file(img_path, false, &image_size);
> +     if (fd < 0)
> +             return fd;
>
>       if (tot_size !=3D image_size) {
>               pr_err("%s size mismatch (current:%ld:expected:%ld)\n", img=
_path, image_size, tot_size);
> -             fclose(bo_contents_fp);
> -             return NULL;
> +             close(fd);
> +             return -EINVAL;
>       }
> -     return bo_contents_fp;
> +     return fd;
>   }
>
>   struct parallel_thread_data {
> @@ -2289,7 +2279,7 @@ void *parallel_restore_bo_contents(void *_thread_da=
ta)
>       amdgpu_device_handle h_dev;
>       uint64_t max_copy_size;
>       size_t total_bo_size =3D 0, max_bo_size =3D 0, buffer_size =3D 0;
> -     FILE *bo_contents_fp =3D NULL;
> +     int bo_contents_fd =3D -1;
>       parallel_restore_entry *entry;
>       parallel_restore_cmd *restore_cmd =3D thread_data->restore_cmd;
>       int ret =3D 0;
> @@ -2310,12 +2300,12 @@ void *parallel_restore_bo_contents(void *_thread_=
data)
>
>       buffer_size =3D kfd_max_buffer_size > 0 ? min(kfd_max_buffer_size, =
max_bo_size) : max_bo_size;
>
> -     bo_contents_fp =3D get_bo_contents_fp(restore_cmd->cmd_head.id, thr=
ead_data->gpu_id, total_bo_size);
> -     if (bo_contents_fp =3D=3D NULL) {
> -             ret =3D -1;
> +     bo_contents_fd =3D get_bo_contents_fd(restore_cmd->cmd_head.id, thr=
ead_data->gpu_id, total_bo_size);
> +     if (bo_contents_fd < 0) {
> +             ret =3D bo_contents_fd;
>               goto err_sdma;
>       }
> -     offset =3D ftell(bo_contents_fp);
> +     offset =3D lseek(bo_contents_fd, 0, SEEK_CUR);
>       if (offset < 0) {
>               ret =3D -errno;
>               pr_perror("Failed to alloc aligned memory. Consider setting=
 KFD_MAX_BUFFER_SIZE.");
> @@ -2334,17 +2324,17 @@ void *parallel_restore_bo_contents(void *_thread_=
data)
>                       continue;
>
>               entry =3D &restore_cmd->entries[i];
> -             ret =3D fseeko(bo_contents_fp, entry->read_offset + offset,
> -                          SEEK_SET);
> -             if (ret < 0) {
> +             ret =3D lseek(bo_contents_fd, entry->read_offset + offset,
> +                         SEEK_SET);
> +             if (ret) {
>                       ret =3D -errno;
>                       pr_err("Failed to seek for BO using sDMA: bo_bucket=
s[%d]\n", i);
>                       goto err_sdma;
>               }
> -             ret =3D sdma_copy_bo(restore_cmd->fds_write[entry->write_id=
], entry->size, bo_contents_fp,
> -                                buffer, buffer_size, h_dev,
> -                                max_copy_size, SDMA_OP_VRAM_WRITE, false=
);
> -
> +             ret =3D sdma_copy_bo(restore_cmd->fds_write[entry->write_id=
],
> +                                entry->size, bo_contents_fd, buffer,
> +                                buffer_size, h_dev, max_copy_size,
> +                                SDMA_OP_VRAM_WRITE, false);
>               if (ret) {
>                       pr_err("Failed to fill the BO using sDMA: bo_bucket=
s[%d]\n", i);
>                       goto err_sdma;
> @@ -2352,8 +2342,8 @@ void *parallel_restore_bo_contents(void *_thread_da=
ta)
>       }
>
>   err_sdma:
> -     if (bo_contents_fp)
> -             fclose(bo_contents_fp);
> +     if (bo_contents_fd >=3D 0)
> +             close(bo_contents_fd);
>       if (buffer)
>               xfree(buffer);
>       amdgpu_device_deinitialize(h_dev);
> diff --git a/plugins/amdgpu/amdgpu_plugin_dmabuf.c b/plugins/amdgpu/amdgp=
u_plugin_dmabuf.c
> index 859ff42bb76a..fb894de16d75 100644
> --- a/plugins/amdgpu/amdgpu_plugin_dmabuf.c
> +++ b/plugins/amdgpu/amdgpu_plugin_dmabuf.c
> @@ -96,20 +96,19 @@ int __amdgpu_plugin_dmabuf_dump(int dmabuf_fd, int id=
)
>   int amdgpu_plugin_dmabuf_restore(int id)
>   {
>       char path[PATH_MAX];
> +     int fd_id, img_fd;
>       size_t img_size;
> -     FILE *img_fp =3D NULL;
>       int ret =3D 0;
>       CriuDmabufNode *rd =3D NULL;
>       unsigned char *buf =3D NULL;
> -     int fd_id;
>
>       snprintf(path, sizeof(path), IMG_DMABUF_FILE, id);
>
>       /* Read serialized metadata */
> -     img_fp =3D open_img_file(path, false, &img_size);
> -     if (!img_fp) {
> +     img_fd =3D open_img_file(path, false, &img_size);
> +     if (img_fd < 0) {
>               pr_err("Failed to open dmabuf metadata file: %s\n", path);
> -             return -EINVAL;
> +             return img_fd;
>       }
>
>       pr_debug("dmabuf Image file size:%ld\n", img_size);
> @@ -119,10 +118,9 @@ int amdgpu_plugin_dmabuf_restore(int id)
>               return -ENOMEM;
>       }
>
> -     ret =3D read_fp(img_fp, buf, img_size);
> -     fclose(img_fp);
> +     ret =3D img_read(img_fd, buf, img_size);
> +     close(img_fd);
>       if (ret) {
> -             pr_perror("Unable to read from %s", path);
>               xfree(buf);
>               return ret;
>       }
> diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_p=
lugin_drm.c
> index d0f84b46997c..070b5b19ec47 100644
> --- a/plugins/amdgpu/amdgpu_plugin_drm.c
> +++ b/plugins/amdgpu/amdgpu_plugin_drm.c
> @@ -163,8 +163,8 @@ static int restore_bo_contents_drm(int drm_render_min=
or, CriuRenderNode *rd, int
>       amdgpu_device_handle h_dev;
>       uint64_t max_copy_size;
>       uint32_t major, minor;
> -     FILE *bo_contents_fp =3D NULL;
>       void *buffer =3D NULL;
> +     int bo_contents_fd;
>       char img_path[40];
>       int i, ret =3D 0;
>
> @@ -209,24 +209,23 @@ static int restore_bo_contents_drm(int drm_render_m=
inor, CriuRenderNode *rd, int
>
>               snprintf(img_path, sizeof(img_path), IMG_DRM_PAGES_FILE, rd=
->id, drm_render_minor, i);
>
> -             bo_contents_fp =3D open_img_file(img_path, false, &image_si=
ze);
> -             if (!bo_contents_fp) {
> -                     ret =3D -EIO;
> +             bo_contents_fd =3D open_img_file(img_path, false, &image_si=
ze);
> +             if (bo_contents_fd < 0) {
> +                     ret =3D bo_contents_fd;
>                       pr_err("Failed to open BO image file %s\n", img_pat=
h);
>                       break;
>               }
>
> -             ret =3D sdma_copy_bo(dmabufs[i], rd->bo_entries[i]->size, b=
o_contents_fp, buffer, buffer_size, h_dev, max_copy_size,
> -                                SDMA_OP_VRAM_WRITE, true);
> +             ret =3D sdma_copy_bo(dmabufs[i], rd->bo_entries[i]->size,
> +                                bo_contents_fd, buffer, buffer_size, h_d=
ev,
> +                                max_copy_size, SDMA_OP_VRAM_WRITE, true)=
;
> +             close(bo_contents_fd);
>               if (ret) {
>                       pr_err("Failed to fill the BO using sDMA: bo_bucket=
s[%d]\n", i);
>                       break;
>               }
>               pr_debug("** Successfully filled the BO using sDMA: bo_buck=
ets[%d] **\n",
>                        i);
> -
> -             if (bo_contents_fp)
> -                     fclose(bo_contents_fp);
>       }
>
>   exit:
> @@ -307,12 +306,12 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, str=
uct stat *drm)
>               DrmBoEntry *boinfo =3D rd->bo_entries[i];
>               struct drm_amdgpu_gem_list_handles_entry handle_entry =3D l=
ist_handles_entries[i];
>               union drm_amdgpu_gem_mmap mmap_args =3D { 0 };
> +             int bo_contents_fd;
>               int dmabuf_fd;
>               uint32_t major, minor;
>               amdgpu_device_handle h_dev;
>               void *buffer =3D NULL;
>               char img_path[40];
> -             FILE *bo_contents_fp =3D NULL;
>               int device_fd;
>
>               boinfo->size =3D handle_entry.size;
> @@ -388,25 +387,24 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, str=
uct stat *drm)
>
>               snprintf(img_path, sizeof(img_path), IMG_DRM_PAGES_FILE, rd=
->id, rd->drm_render_minor, i);
>               image_size =3D handle_entry.size;
> -             bo_contents_fp =3D open_img_file(img_path, true, &image_siz=
e);
> -             if (!bo_contents_fp) {
> -                     ret =3D -EIO;
> +             bo_contents_fd =3D open_img_file(img_path, true, &image_siz=
e);
> +             if (bo_contents_fd < 0) {
> +                     ret =3D bo_contents_fd;
>                       goto exit;
>               }
>
>               posix_memalign(&buffer, sysconf(_SC_PAGE_SIZE), handle_entr=
y.size);
>
> -             ret =3D sdma_copy_bo(dmabuf_fd, handle_entry.size, bo_conte=
nts_fp, buffer, handle_entry.size, h_dev, 0x1000,
> +             ret =3D sdma_copy_bo(dmabuf_fd, handle_entry.size, bo_conte=
nts_fd,
> +                                buffer, handle_entry.size, h_dev, 0x1000=
,
>                                  SDMA_OP_VRAM_READ, false);
> +             close(bo_contents_fd);
>               if (ret)
>                       goto exit;
>
>               if (dmabuf_fd !=3D KFD_INVALID_FD)
>                       close(dmabuf_fd);
>
> -             if (bo_contents_fp)
> -                     fclose(bo_contents_fp);
> -
>               ret =3D amdgpu_device_deinitialize(h_dev);
>               if (ret)
>                       goto exit;
> diff --git a/plugins/amdgpu/amdgpu_plugin_util.c b/plugins/amdgpu/amdgpu_=
plugin_util.c
> index 5925624740e7..411348b2ce0e 100644
> --- a/plugins/amdgpu/amdgpu_plugin_util.c
> +++ b/plugins/amdgpu/amdgpu_plugin_util.c
> @@ -192,26 +192,38 @@ void clear_dumped_fds()
>       }
>   }
>
> -int read_fp(FILE *fp, void *buf, const size_t buf_len)
> +int img_read(int fd, void *buf, const size_t buf_len)
>   {
> -     size_t len_read;
> +     ssize_t len;
>
> -     len_read =3D fread(buf, 1, buf_len, fp);
> -     if (len_read !=3D buf_len) {
> -             pr_err("Unable to read file (read:%ld buf_len:%ld)\n", len_=
read, buf_len);
> -             return -EIO;
> +     len =3D read(fd, buf, buf_len);
> +     if (len < 0 || len !=3D buf_len) {
> +             int ret;
> +
> +             if (len >=3D 0)
> +                     errno =3D EIO;
> +             ret =3D -errno;
> +             pr_perror("Unable to read file (read:%ld buf_len:%ld)\n",
> +                       len, buf_len);
> +             return ret;
>       }
>       return 0;
>   }
>
> -int write_fp(FILE *fp, const void *buf, const size_t buf_len)
> +int img_write(int fd, const void *buf, const size_t buf_len)
>   {
> -     size_t len_write;
> +     ssize_t len;
>
> -     len_write =3D fwrite(buf, 1, buf_len, fp);
> -     if (len_write !=3D buf_len) {
> -             pr_err("Unable to write file (wrote:%ld buf_len:%ld)\n", le=
n_write, buf_len);
> -             return -EIO;
> +     len =3D write(fd, buf, buf_len);
> +     if (len < 0 || len !=3D buf_len) {
> +             int ret;
> +
> +             if (len >=3D 0)
> +                     errno =3D EIO;
> +             ret =3D -errno;
> +             pr_perror("Unable to write file (wrote:%ld buf_len:%ld)\n",
> +                       len, buf_len);
> +             return ret;
>       }
>       return 0;
>   }
> @@ -222,63 +234,60 @@ int write_fp(FILE *fp, const void *buf, const size_=
t buf_len)
>    * We store the size of the actual contents in the first 8-bytes of
>    * the file. This allows us to determine the file size when using
>    * criu_image_streamer when fseek and fstat are not available. The
> - * FILE * returned is already at the location of the first actual
> + * file descriptor returned is already at the location of the first actu=
al
>    * contents.
>    *
>    * @param path The file path
>    * @param write False for read, true for write
>    * @param size Size of actual contents
> - * @return FILE *if successful, NULL if failed
> + * @return file descriptor if successful, negative integer if failed
>    */
> -FILE *open_img_file(char *path, bool write, size_t *size)
> +int open_img_file(char *path, bool write, size_t *size)
>   {
> -     FILE *fp =3D NULL;
>       int fd, ret;
>
> -     if (opts.stream)
> +     if (opts.stream) {
>               fd =3D img_streamer_open(path, write ? O_DUMP : O_RSTR);
> -     else
> -             fd =3D openat(criu_get_image_dir(), path, write ? (O_WRONLY=
 | O_CREAT) : O_RDONLY, 0600);
> -
> -     if (fd < 0) {
> -             pr_err("%s: Failed to open for %s\n", path, write ? "write"=
 : "read");
> -             return NULL;
> +             if (fd < 0)
> +                     errno =3D -fd;
> +     } else {
> +             fd =3D openat(criu_get_image_dir(), path,
> +                         write ? (O_WRONLY | O_CREAT) : O_RDONLY, 0600);
>       }
>
> -     fp =3D fdopen(fd, write ? "w" : "r");
> -     if (!fp) {
> -             pr_err("%s: Failed get pointer for %s\n", path, write ? "wr=
ite" : "read");
> -             return NULL;
> +     if (fd < 0) {
> +             pr_perror("%s: Failed to open for %s\n",
> +                       path, write ? "write" : "read");
> +             return fd;
>       }
>
>       if (write)
> -             ret =3D write_fp(fp, size, sizeof(*size));
> +             ret =3D img_write(fd, size, sizeof(*size));
>       else
> -             ret =3D read_fp(fp, size, sizeof(*size));
> -
> +             ret =3D img_read(fd, size, sizeof(*size));
>       if (ret) {
> -             pr_err("%s:Failed to access file size\n", path);
> -             fclose(fp);
> -             return NULL;
> +             close(fd);
> +             return ret;
>       }
>
>       pr_debug("%s:Opened file for %s with size:%ld\n", path, write ? "wr=
ite" : "read", *size);
> -     return fp;
> +     return fd;
>   }
>
>   int read_file(const char *file_path, void *buf, const size_t buf_len)
>   {
> -     int ret;
> -     FILE *fp;
> +     int ret, fd;
>
> -     fp =3D fopen(file_path, "r");
> -     if (!fp) {
> -             pr_err("Cannot fopen %s\n", file_path);
> -             return -errno;
> +     fd =3D open(file_path, O_RDONLY);
> +     if (fd < 0) {
> +             int ret =3D errno;
> +
> +             pr_perror("Cannot open %s\n", file_path);
> +             return -ret;
>       }
>
> -     ret =3D read_fp(fp, buf, buf_len);
> -     fclose(fp); /* this will also close fd */
> +     ret =3D img_read(fd, buf, buf_len);
> +     close(fd);
>       return ret;
>   }
>
> @@ -296,16 +305,15 @@ int read_file(const char *file_path, void *buf, con=
st size_t buf_len)
>    */
>   int write_img_file(char *path, const void *buf, const size_t buf_len)
>   {
> -     int ret;
> -     FILE *fp;
> +     int ret, fd;
>       size_t len =3D buf_len;
>
> -     fp =3D open_img_file(path, true, &len);
> -     if (!fp)
> -             return -errno;
> +     fd =3D open_img_file(path, true, &len);
> +     if (fd < 0)
> +             return fd;
>
> -     ret =3D write_fp(fp, buf, buf_len);
> -     fclose(fp); /* this will also close fd */
> +     ret =3D img_write(fd, buf, buf_len);
> +     close(fd);
>       return ret;
>   }
>
> diff --git a/plugins/amdgpu/amdgpu_plugin_util.h b/plugins/amdgpu/amdgpu_=
plugin_util.h
> index 014abf35ccb6..eb0c28674d18 100644
> --- a/plugins/amdgpu/amdgpu_plugin_util.h
> +++ b/plugins/amdgpu/amdgpu_plugin_util.h
> @@ -106,11 +106,11 @@ extern bool kfd_vram_size_check;
>   extern bool kfd_numa_check;
>   extern bool kfd_capability_check;
>
> -int read_fp(FILE *fp, void *buf, const size_t buf_len);
> -int write_fp(FILE *fp, const void *buf, const size_t buf_len);
> +int img_read(int fd, void *buf, const size_t buf_len);
> +int img_write(int fd, const void *buf, const size_t buf_len);
>   int read_file(const char *file_path, void *buf, const size_t buf_len);
>   int write_img_file(char *path, const void *buf, const size_t buf_len);
> -FILE *open_img_file(char *path, bool write, size_t *size);
> +int open_img_file(char *path, bool write, size_t *size);
>
>   int record_dumped_fd(int fd, bool is_drm);
>   struct list_head *get_dumped_fds();
> @@ -127,7 +127,7 @@ void clear_restore_state();
>
>   void print_kfd_bo_stat(int bo_cnt, struct kfd_criu_bo_bucket *bo_list);
>
> -int sdma_copy_bo(int shared_fd, uint64_t size, FILE *storage_fp,
> +int sdma_copy_bo(int shared_fd, uint64_t size, int storage_fd,
>                void *buffer, size_t buffer_size, amdgpu_device_handle h_d=
ev,
>                uint64_t max_copy_size, enum sdma_op_type type, bool do_no=
t_free);
>

