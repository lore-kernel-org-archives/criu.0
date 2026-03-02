Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011033.outbound.protection.outlook.com [52.101.62.33])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF16B33120A
	for <criu@lists.linux.dev>; Mon,  2 Mar 2026 14:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=52.101.62.33
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772463577; cv=fail; b=DNaL9NXqixWkcKN4oGv9QVjXXMEYHyUgdJAA3xzwhJEXPeb8t19ncKhnqujgD3AFdDxWOlcshPanpwLgnjY3hSil1rg0+h+XOL2HKzDawLxdIc1BpKWj8AAqSQfpdHNm3EbweGFSK3FA5fCDu2MiVGic/kQRTjOuQnTLaxmRSug=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772463577; c=relaxed/simple;
	bh=xSjKEDFwaHDx4vulYBTQBu//npvRemEB+jxPioBIPUE=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=ma9wKqHy/WAjP6q3V+VkqAttcyt+ztDBDkjkDDBePmg6l/9hboJqYDO/JcJV78PsaaZtULbSliCzsGLDxMuRJpDRQe7skmvN3a6ZpAvCXMIdxthwpFF5IAP9sYD6hQYWt8Hv8LHhIvZmzHN7Ta8XFKTR87cW7RFVfvE+ais3TkE=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=ld+LuGvv; arc=fail smtp.client-ip=52.101.62.33
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="ld+LuGvv"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=adG8GwTxi882ef9eKWcQsU+ZtcBFJlji31QiqE1UR//WIPNib0KFJaTmVAm7nBpLwE7qY4RpQ/Gz7d3rbwpovKK8abdYiq0Kl89KfCPqWQVeWGfST5zdnMuTwIQmqrff8RAu40qYy1H0mxth9i78S7HAkC+40iYzTVFuq+JXMrnwoELzPac8I/zD4HGe3oD5kJuky2gu7Y5GRWHwxQbzEBPgk8nOmmCumoq1H6KKAPxsDaLkvkT4phSeYtut6MjJxV30EjLeKo/tELgA1chKlWzQCvcIGtM9f/b0W9qEqxz+Ura+p7bF9Bpctb19SaLYrzPDKrmcb4KERExBbHDeqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L0LSm7zGWWT3dwO+8uuj7pw1IAMcDIHKh0v8oAwxAto=;
 b=SVvSxQ1coEtBEx529juGlk/PpOUQAXmwqHnsUHdm9IeRRTX4U3DdYGGFR8O746FSitj8IQO52hA4BeHjrvOdfRmHPZ+DQT3pTNhmPNH80x/mrxnLPiLmpNiazswnqe4aUskVDcNAu9xCS8OAgiKZqcJJnZJu+FFuRT109QryAhfhqHTJfKVVh75u0WNQTZsEze7N5kFtdXYvpLTIoRZvqPBIt+k2TwsnoXpIAc08pj/5Q2Xpvd8dHYkdfHrC5GHe5Q18PvdHRMfaT6RmbH2CMpls8W62DlXJqn0pHSKHSUy/XyI2525X8aMwgwLmVlXxaHDjyjQF0sYuiHo7CUt38A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L0LSm7zGWWT3dwO+8uuj7pw1IAMcDIHKh0v8oAwxAto=;
 b=ld+LuGvvJilcgr5LHk1epC7Oj5+GDFqE3/qTKMop0DhFYdTiHq/HbcwTFpjTTvZ5U3jBEjwMxwT6SuaSqB8cFtmuOI+pf/2CXrYCQ1oxQQ0PJSgtppgtfAtbJCMeJ8rY94HRiUzjaMTb3I0hb85FjIeT4XOshlNQHKDRwaBoRO8=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by BN5PR12MB9463.namprd12.prod.outlook.com (2603:10b6:408:2a9::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9654.15; Mon, 2 Mar
 2026 14:59:28 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%3]) with mapi id 15.20.9632.015; Mon, 2 Mar 2026
 14:59:28 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [RFC 20/26] plugins/amdgpu: amdgpu_plugin_drm_restore_file() does
 not need to use libdrm
Thread-Topic: [RFC 20/26] plugins/amdgpu: amdgpu_plugin_drm_restore_file()
 does not need to use libdrm
Thread-Index: AQHcomFBGebxXgulWESthb1qqj+Z7bWbZW/Q
Date: Mon, 2 Mar 2026 14:59:28 +0000
Message-ID:
 <SA1PR12MB8144F3B341AD399F7640FF8FEF7EA@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
 <20260220120514.4540-21-tvrtko.ursulin@igalia.com>
In-Reply-To: <20260220120514.4540-21-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Enabled=True;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SetDate=2026-03-02T14:59:28.117Z;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Name=Open
 Source;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_ContentBits=1;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Method=Privileged;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|BN5PR12MB9463:EE_
x-ms-office365-filtering-correlation-id: bde836da-33f9-4529-824f-08de786c4d90
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|366016|38070700021;
x-microsoft-antispam-message-info:
 uezuBEYjtneOe3mrpwpSe4KGVpAGJoBYuVACjY3MFMOsK66Fwb2GJ/qIEuSHqB0Ok+qWXuJwwXwIet+e2UGXkIJhgO199rpbZgNDftyeVvaHIYZO6jE0A6gS6Vlg7UIih//Zjd5aUhorevDE+PVwqt5pTPnmoC66MMe4hph+fBsXeUmJz/iJoRFu4ZWlU8KxK3WahJ26sA7zLfdpHmlNCIZZM4f+JuO8r5I4c/KdYsofYVWIWy5ezSiwN5uJPGY9BHsCbeQpJHdsP9CywAgFFjO9lPQA08bBzkR42h9eLnaAZ0g0qnaJD3mW6rP41HMB0vS1m1Ffazsm0bGV9PcWPmZe7MRdQ8Z8Pw6femcwb5jhFAj21HRva/IbPmJHkzEhKzjbAmlc5ldkDwU+F0sAv2NDw/E8FFquO+iBFRvyfHF0UyxQhNcruHfDu3BJKheE6vtsXLNZuh8EyZeYBTOfhOTFhzQ40HvI6fG9h3IIc4Dh/VzC6ZPycGE+8+w5iWJAj7H5z52AbiSCProwkfwSISClduJYFTg/QTl+8Oxgrrmi4HLM2ua65o1khBmcc99zLWYNEViH/YRUAlYWTGPPsT+FT/nNPUJbOKiPDNsjZO+gMYXj77gJTclFbZThickbF19u+AQBcabwzncvhKfHz24vuta063v9kB76RV1t94aiMIaJYGGk/04dqhOzL7qW6foOm9HO1eWSVEUIQmg2AxWid+cP1VnUv7rXMvTxC6DUdkif8YK89q1ySL/m62rTlYYWinX3O/1FCdX7307oX72E3m26WYboPmuHtTnd+Sk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?QdHfakOpOUquUD7skDMzgVVIUnouQPKtMHIXukbsW1G4bBq9jhhNcmw6D607?=
 =?us-ascii?Q?0QSUz0WXkBXIWN5xbx3eN5MCS0Dj1/WMGbLZbdxSYmIDWOsRey/y1WPaCtAz?=
 =?us-ascii?Q?JGEVJNCbilN3GDgydiJO+X9fqNWFYx3kITJL+MgOwPHkF5mj/urgF26Prk9B?=
 =?us-ascii?Q?TuhrAhdE0ZbsideCtHZKMTza8KGr8X/aZOpai60653y2rn0wXjAvSsaMiwWh?=
 =?us-ascii?Q?WM+1RMGFRmsko3dfabJ0C34yqi3lW/OODyMV6ztnY5koTzHTJvZfHAmoY6bj?=
 =?us-ascii?Q?rRijFq+INys9uQSiUmZ7sXNOfMfylj+mtVN5OndtEynMDQqZAC9eQeitnVJP?=
 =?us-ascii?Q?oMSslBT9raSC7GuJ5o6G+chwVmXjPbECErxwl1iNkZTwXfCqOIceZpQq2Fya?=
 =?us-ascii?Q?T3K2jSSNyd/J+I6WHleEzXHnLyccbHLJajDPI02u/GOqhfHsC7FhZBgQ0CGS?=
 =?us-ascii?Q?SEvfyDmwOfnxkvIXhDo8m3S08KNXe8oQCmZVgE3Ik7q4jXErhEOfp83Vw85p?=
 =?us-ascii?Q?U/VGYjHiXC8XvTbCg2QAqqj5tghULpF1CHhuq/VpdHYE9ilSWudha72SNIzb?=
 =?us-ascii?Q?VThaIE1ieVxwB44t8ruQUNTWDhSJz9Bqm6HnGGVLKz7GKrnG8H0ADl1c2rMM?=
 =?us-ascii?Q?JuwtOWVrM2G/aaVcFj8nLhG3uIMW4O2TcfxFYpasRmJvgEFtG1EhIW7fxmsg?=
 =?us-ascii?Q?4PpSKmoz/XGs6D+EUkNAdRwM8DZILlN4d0TaNOFP2/zANrhtn/1yDrWCqlS7?=
 =?us-ascii?Q?6eJ8d6PDQOtO+7suUvvi5+raIjOERXRK5TSdsMrsoxX7Dk3276fhn40EpB5E?=
 =?us-ascii?Q?o6yQ14Sm60MdjOWIe7dlSGzOURmp+sOVADL1x8jJJnRT8AVeJWW7b0wUbRSR?=
 =?us-ascii?Q?i76HyhWKs9tc1KnnbmAToZ6vvCJ4cPZ4XqJSaprL7Ei6664YWRjEnOsOZoZx?=
 =?us-ascii?Q?yTPb9gWIb2uKtnhZMY/ohMfKoCA2NmLr9pexrONdd3knfMktXl0Tx1oz/v5d?=
 =?us-ascii?Q?NlPOqupJvPTwhUdmP3zaGmtx2T3YyQcLbgnnJFQOq+yaUasnu5gt3IPIn+wq?=
 =?us-ascii?Q?vBYJ4bnS8nyDyA7nfc1Cb6FfQDxVUdY5GyKbhqM6JTWebw5WyRa5rKMrctQP?=
 =?us-ascii?Q?36ur9482Yxxcsy4BVefDngLOpdDANipc3lcoWoD5trWxnePA9R4MujcwY+0M?=
 =?us-ascii?Q?MTjOVTfxf3ZQ71iu+iSXWxw4cj9VrAPLmW9LkOeO+kG28esZg+Zja2u/K/Jc?=
 =?us-ascii?Q?mrvme77TVMpkvtgPIm/n0pz4Jcb8ScPhIKC1jlZHAl9rBfCrzceRHJ78bmHh?=
 =?us-ascii?Q?Gs9pEIb8scJDZdivcnf5fnANqjA9O575xi3n+LHgBzW5jHY08XLvgMSQSvRJ?=
 =?us-ascii?Q?apULS4FPSs663TPd7ke//JtzJZLEvJfNecCW3Mp74/2ZzUV6ujok00yVdNqA?=
 =?us-ascii?Q?EgkgNjo04cP0ytCqKE6bIlBR8sY/U/U/4+ZU3c4q4L4zH+f6akbtQWf4LF/y?=
 =?us-ascii?Q?8s6y6j++fyHL4bTiDqOtx2n52SRK4EGJ4qi7XIBikUkrI7cdoNpUfptg4SOR?=
 =?us-ascii?Q?FXHzpV97N6bg4+ixvvpMKM/wBDTzvhP6CXfcD5qbaYbijxU0LhHgvGLfmK6G?=
 =?us-ascii?Q?XLA8mIxfk7mYBtcuLQDUqEa6yPeU0PFYsxi9+wLgz2kp5kyJo5ltHHiWrizO?=
 =?us-ascii?Q?aTeBdUCpMFWf7gN9OIIZ6gUv9y/XB4dAM01H3FbgEKzfR/ko?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: bde836da-33f9-4529-824f-08de786c4d90
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Mar 2026 14:59:28.5782
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qhPBMln+k7MJfMJIdMl2Q94cr72Gy8o1FNSXd+pwluXSnuXSJcrxNDLXgzYQtwm4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN5PR12MB9463


I think we used those major, minor values somewhere once
but now that we don't, this looks sensible

This patch is
Reviewed-By: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, February 20, 2026 7:05 AM
To: criu@lists.linux.dev
Cc: Francis, David; Tvrtko Ursulin
Subject: [RFC 20/26] plugins/amdgpu: amdgpu_plugin_drm_restore_file() does =
not need to use libdrm

There is no need to initialize and de-initialize libdrm only to use the
duplicated fd for calls to drmPrimeFDToHandle(). From the kernel's
perspective it is exactly the same file so operation is identical to just
using the passed in file descriptor.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 plugins/amdgpu/amdgpu_plugin_drm.c | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plu=
gin_drm.c
index de6d6f178d51..99a6804f51eb 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.c
+++ b/plugins/amdgpu/amdgpu_plugin_drm.c
@@ -454,9 +454,7 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNo=
de *rd)
 {
        int ret =3D 0;
        bool retry_needed =3D false;
-       uint32_t major, minor;
-       amdgpu_device_handle h_dev;
-       int device_fd, *dmabufs;
+       int *dmabufs;

        dmabufs =3D xzalloc(sizeof(int) * rd->num_of_bos);
        if (!dmabufs) {
@@ -464,14 +462,6 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderN=
ode *rd)
                return -ENOMEM;
        }

-       ret =3D amdgpu_device_initialize(fd, &major, &minor, &h_dev);
-       if (ret) {
-               pr_info("Error in init amdgpu device\n");
-               goto exit;
-       }
-
-       device_fd =3D amdgpu_device_get_fd(h_dev);
-
        for (int i =3D 0; i < rd->num_of_bos; i++) {
                DrmBoEntry *boinfo =3D rd->bo_entries[i];
                int dmabuf_fd =3D -1;
@@ -495,7 +485,7 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNo=
de *rd)
                }

                if (boinfo->is_import) {
-                       drmPrimeFDToHandle(device_fd, dmabuf_fd, &handle);
+                       drmPrimeFDToHandle(fd, dmabuf_fd, &handle);
                } else {
                        union drm_amdgpu_gem_create create_args =3D { 0 };

@@ -511,7 +501,7 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNo=
de *rd)
                        }
                        handle =3D create_args.out.handle;

-                       drmPrimeHandleToFD(device_fd, handle, 0, &dmabuf_fd=
);
+                       drmPrimeHandleToFD(fd, handle, 0, &dmabuf_fd);
                }

                change_args.handle =3D handle;
@@ -572,8 +562,6 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNo=
de *rd)
        if (ret)
                goto exit;

-       ret =3D amdgpu_device_deinitialize(h_dev);
-
        if (rd->num_of_bos > 0) {
                ret =3D restore_bo_contents_drm(rd->drm_render_minor, rd, f=
d, dmabufs);
                if (ret)
--
2.52.0

