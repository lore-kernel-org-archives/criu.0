Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010012.outbound.protection.outlook.com [52.101.61.12])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724A9155A5D
	for <criu@lists.linux.dev>; Fri, 27 Feb 2026 21:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=52.101.61.12
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772226052; cv=fail; b=kwUPFxcAtOqY2Vos36iKVRDKROBbnyssc+08mQBmQe4I3eAllRI4aVWqBTBuGZw6tTqiYXv2D3uLtzU2GUKwskOmDto2yFiJbTHne4Ndl76k4IanV9SjKTlvzLz0rtp02o+vRGhSrBp4D0PzlzSG3/gY03Mj8WylM2l2TZ0v5NM=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772226052; c=relaxed/simple;
	bh=BUBOmpIFKw+z8pVh1JQJNk2/1Ito46TuP8bPU46J4Xs=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=avlUUUMnzcsQEM8mml+weNdfRyk7+viwhlB+vtr0IT5s9CptY8AA+7PsROjjlDbAADTkMRLKIc7MemX+23cGhhARf3qdnl713Xf640KrTIrCDg4vp5phab3gywctRFDyzZH+bL/6y9vK4qDbf6sojuK+X5h4tQ0v3FEWE/Yooc0=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=yHoy6OCj; arc=fail smtp.client-ip=52.101.61.12
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="yHoy6OCj"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vrOnX4FWx2Tb7KuuyQAtWbci7z69xZp+9IYM9FA3Jq5mLC7D4JZiBo6L3IfvdYZmSwygt0Qg91+Yk76hz9Mbeg/ZWBsCjU3Oh6Ev2BNWC22yIpBhmjHhZI8pByZxv8ZrZjVcxL+4NYPTFZ36vbMU1ny36esqPFRS55CXMGGDgJG2pLAwuaIuVRDnVh3vCgRq7+Jtzm3q1IqI9HImtrQR0dvNqSPLQMb0/higwZoYra/ki1HrqJrmY+XN2bP7i5vDB41weEE5BgOs1FV3H5GkRwqAeqFMOh+9I+H8kPsxp7DELru6bMiOTgWW16wUVsqbHI4JtIOvXWcpg0GLYVdZlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3vWEtl9qhw+uWfTBrJMDkLl7pfAhzi94s94Ea/Q/AoM=;
 b=QviZfO0SaYyR02+P0/UbPbdUcExISrdI5pvttnujKsrRvtkszek7ncuiffP9Op2+6Z+TH3IoJQmvoX+2v8+fqcdthFvxKKFNp2uomhgaCBp46eQ5UJYJSAHxLHCy7c1sKE937eskNDE97ENQ67yCX9Trl2dySR38R8ZW1wl8oVsf0VYbJfJAaf1qIf1C7BVJXWnyb/YWnRr+cl+uLFkFixsixvw+QqHfrC7FpdqJoTone0mLJPPBJ/zJTF3Ffc+QqQHyj2QDCO+1JZdc6CiCoeEf+pS5L1Z0DyjhL4R2Hm0HU0UET1O9fCii2X35dsTTszUUUiZ+a34IAHZCGkVhEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3vWEtl9qhw+uWfTBrJMDkLl7pfAhzi94s94Ea/Q/AoM=;
 b=yHoy6OCjxpyrgKMNfJdw7X1lHWbXGclgoIcO3In0IPBp2uMMgS3BnTcUzUgCVoiXtGc5RCHq/SP0qysWoQElNl00/7Awv27hZgbE8dPMdZBeaTsrfoXe7+SaeB/GbBch+k8+Ri1cQ4FZmsArPEgC4Qlml3KKZMNyVC6IUUSXBNU=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by DM3PR12MB9392.namprd12.prod.outlook.com (2603:10b6:0:44::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.9654.16; Fri, 27 Feb 2026 21:00:45 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%3]) with mapi id 15.20.9632.015; Fri, 27 Feb 2026
 21:00:42 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [RFC 16/26] plugins/amdgpu: Move drm file dump and restore into
 helpers
Thread-Topic: [RFC 16/26] plugins/amdgpu: Move drm file dump and restore into
 helpers
Thread-Index: AQHcomE/ZOEsmvWdbkSA/Iy0a0EZ3LWXE2sg
Date: Fri, 27 Feb 2026 21:00:42 +0000
Message-ID:
 <SA1PR12MB8144A2F36E38315641527337EF73A@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
 <20260220120514.4540-17-tvrtko.ursulin@igalia.com>
In-Reply-To: <20260220120514.4540-17-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Enabled=True;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SetDate=2026-02-27T21:00:41.416Z;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Name=Open
 Source;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_ContentBits=1;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Method=Privileged;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|DM3PR12MB9392:EE_
x-ms-office365-filtering-correlation-id: 7b1e19ef-edd7-4201-65d2-08de764344c2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|366016|38070700021;
x-microsoft-antispam-message-info:
 D4p010riBZzUFu5PqYZI9eMSe9f6WrNuThlmlFKmg5dANG4feXbWz5w8wY6tvsRsWZ1+wj3NRU+rXdS6/Vt1I2C9q8FC3kgnFEGzRvtZjPp5qfyExZvDQaNuRiLY8yI004Mr2/0z2EKwaOxOAEOS+kc2fI6LUxcgavhlBQdU7X/5peMWmkRzypgpQOmQvLepqnzSs7azEzyuGWKh7n1/9WTzYYUYmJgbctk53UUAzUYRAkW5kObCmzZ1QqlPq4rFDmk6AecgOkyG0gJSzaW+pjkns7Kzu6hx7gmPJMnByJscS5hpolI4jxEmqfMaLO+dphkFAm3Oj4qvhTsnlMsvJU893wDyHQ+t9QhDKUGzRqiWe9yt5CPQGKvjMjzDt/dgJ4aKiCyYnyFoTeHNFbGvZ6h0uXbIabhf5Mr52/rQciriEaXmFVeXOxsSpw4T3nQzi+HfjQp5tQ9t2LtcJkshWNnfPqRcCOF5gK9QJjcLJlTkAbYW/9zhJgX4sgVR6y+RwBBRpnDUg4WZjXRKp0LiXbB9+wEEb7er5vL4l57jvIZd7J4eyaxz1ta1af2/eek6Ipp+PL0ZJS2cy9IQsh+gsJ5cALZZVBtGFv03CGHLd12BGq4y5/5LOl9Yb1V6jwN41+nZodzVpBJOhgrJA4kOJ9Drum/ma2Xd1MNhlkv6jPrRQXFXuV5TeYYSk9Wt53Mx7iDb9tH2mujhUYIHR8KWRXScQWRcrIt8XZQ/cKdgYAhJ/WW+zaMNKJ6N7/iZmcbam/KCHPbaObOVXcEnhYxFHY6voXlnsLPU+EzWMAG7+Fk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?8ES3sWos6ITXSyNRo+ocFkxV6SsZ3Aou9L7JKYs4elws+zKt0JPOuWuMw28J?=
 =?us-ascii?Q?jA7qZPEEFIH8tBvEfMMKQzLsftzRuUgHJlK3j7Eebi/ui0UG7/41D61Bnuh1?=
 =?us-ascii?Q?Kpp+MfPykpHwxWQp6ciELe6k21GPDzxQh72uNu5gIdpMl32PP8mR3EKv5wnm?=
 =?us-ascii?Q?pP7XV3RHxuHq32WzOnvHbohpmKdeJcT+1IR4msWjQ2Ss9+q5vuHiXtqFmECK?=
 =?us-ascii?Q?wChPGjDrb+MOJ0vqVNWq+SF+tdzRqnITTrYt8v5hgPnRYhyZaN4YTxPTwNXr?=
 =?us-ascii?Q?d72JAOKhLSnYG9SdU2NH/2y1nLcS8CImrRjsEorboP6WGee+bwwn/+6iMDVM?=
 =?us-ascii?Q?vKKXY0ukSSsEsgX2V1cnTKnbrHqu9tpcsuTDkBE3hO9l/bRRHmR0vfTC7PJQ?=
 =?us-ascii?Q?2yWTv7cKz6iNQUJZqgGRpYceJNcpxyDO2QQpAqL6FaoiilTMz/GuaBjhhpmO?=
 =?us-ascii?Q?3QwvpLkv/zCy09yPfakQBzks+raRhSf3qiYyNNV0Pz5xVxLFu1FqwajRfo2A?=
 =?us-ascii?Q?UY0y7QKcN/xWtm6Dnk0Lx4Z1DVuYtLdBp/OQ0xoSDo+dUZBg5M4RKt6hcORn?=
 =?us-ascii?Q?zPXt1m53RsN70DAI+jt4OVOc8jubWI3HDbhmeobe3gFfvJc1ZZPDAc2BegRT?=
 =?us-ascii?Q?zvsa+oCjAxiiTjOxdshla1DSMdcoYV3VztqnvESeC4au1i2kGDu6xTzOVJDI?=
 =?us-ascii?Q?Jp54nrOyvKGfqe+FFKoje3705vFdsPuuVjSjGjT/0JRoUvY5YMeoaBRH9zC8?=
 =?us-ascii?Q?+/GgYaV53pVlY4mLkVVch4ehxPO66PCQcNvyYUA6DxIyBDo7blOn+QgadsB3?=
 =?us-ascii?Q?78FJH8DkfSSt9ovIh3fi7d53twICNH8DLhTTj+0ADybSpN+SrECcxzkmIM48?=
 =?us-ascii?Q?R/NyynR+XiuPL30v6Lbsc8vzU+BpAoCrT/KdSEpn8MsdlfbNmXx978DhBcX+?=
 =?us-ascii?Q?HCPOIrl6Rzp6wIiSde5XvdfxqfQOLb1lufAS3ebx04mWBAH71alAnzCev8ZK?=
 =?us-ascii?Q?j2rb8ttHgYfd6bt0dDFP0HpQeU0RYYBGHEAmMN7cuCYBc4n+UYQLqr7KofjX?=
 =?us-ascii?Q?2F6RUyCw+IXuVLXe8GnCdnXdCwJgjnv3Bvt89gllljen9A5VymWE+krB3sH1?=
 =?us-ascii?Q?4mpdkkmoWKQQ/BpvvLt9rAJ9waHdSG6HeNCHxaqOG51uyd2s+8sgrSq5VwNQ?=
 =?us-ascii?Q?JrwZFl2OVTONYoft50de50xqNSoK+R+XD2zm41UXp9z1OQBTtPVLpylAP6WK?=
 =?us-ascii?Q?zagji8z5Aw/p441AlvMTjTjH7EgriMILiVm01BLndYH0mqTJ0MUKIWsNu/GH?=
 =?us-ascii?Q?IAbIELWj6ablcYLOcupW44tOquNtBh1mz2ulg97eamxaRggUcOyHKdryEAaB?=
 =?us-ascii?Q?mEDOATV+kzDzhXwhYcLhr7+HuvWHfjHjlpR/FjgepTiaIe4vsOQ6pwcjK8gR?=
 =?us-ascii?Q?kcNbcvgp1Bcd/AOqVeb160dSr+8PGbwELp82Uj73bsw9w8SqIhw9argiIO12?=
 =?us-ascii?Q?BkIWRZBaV+x19SNPKu76lvaGYtMwn27uj3GxAgkFFDzQBAeqQZGSHCYvZyXn?=
 =?us-ascii?Q?amcQnV1TWrwGo+UdgLJ/SJSnC876MahzrY/oEwb7ZJpqN/1OWWjia34YoSNv?=
 =?us-ascii?Q?sR6QA/Eb6lo4/e8FBISAhNFEkWlUGyARUOvx+Pwh9XrXxmm/W5eGEzMvMZsk?=
 =?us-ascii?Q?NAxRjlD6CGzre+v+GCMLAylab/NWnq9Dzaf0Qu1kT87iTZDL?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b1e19ef-edd7-4201-65d2-08de764344c2
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Feb 2026 21:00:42.1598
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +18n46BJadPZhjjrw5v7ELcAVk79dT6urqod9uoweT90aYhzteUNVnpLHQfLGPSd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9392

Refactor makes sense

This patch is
Reviewed-By: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, February 20, 2026 7:05 AM
To: criu@lists.linux.dev
Cc: Francis, David; Tvrtko Ursulin
Subject: [RFC 16/26] plugins/amdgpu: Move drm file dump and restore into he=
lpers

Given that dump and restore of KFD vs DRM forks into completely parallel
flows inside the respective plugin callbacks, lets split it out by
extracting into helpers. This de-clutters the code flow and makes it
obvious which part is done where.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 plugins/amdgpu/amdgpu_plugin.c        | 273 ++++++++++++++------------
 plugins/amdgpu/amdgpu_plugin_dmabuf.c |   2 +
 2 files changed, 145 insertions(+), 130 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.=
c
index c9c1c8278d74..9ba12bd3a466 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -1412,6 +1412,30 @@ exit:
        return ret;
 }

+static int amdgpu_plugin_dump_drm_file(int fd, int id, struct stat *st)
+{
+       int ret;
+
+       /* This is RenderD dumper plugin, for now just save renderD
+        * minor number to be used during restore. In later phases this
+        * needs to save more data for video decode etc.
+        */
+       ret =3D amdgpu_plugin_drm_dump_file(fd, id, st);
+       if (ret)
+               return ret;
+
+       ret =3D record_dumped_fd(fd, true);
+       if (ret)
+               return ret;
+
+       ret =3D try_dump_dmabuf_list();
+
+       if (!ret)
+               ret =3D amdgpu_add_to_inventory();
+
+       return ret;
+}
+
 int amdgpu_plugin_dump_file(int fd, int id)
 {
        struct kfd_ioctl_criu_args args =3D { 0 };
@@ -1450,35 +1474,14 @@ int amdgpu_plugin_dump_file(int fd, int id)
                pr_perror("Failed to get dmabuf info");
                return -1;
        }
-       if (ret =3D=3D 0) {
-               pr_info("Dumping dmabuf fd =3D %d\n", fd);
-               return amdgpu_plugin_dmabuf_dump(fd, id);
-       }
-
-       if (major(st.st_rdev) !=3D major(st_kfd.st_rdev) || minor(st.st_rde=
v) !=3D 0) {
-
-               /* This is RenderD dumper plugin, for now just save renderD
-                * minor number to be used during restore. In later phases =
this
-                * needs to save more data for video decode etc.
-                */
-               ret =3D amdgpu_plugin_drm_dump_file(fd, id, &st);
-               if (ret)
-                       return ret;
-
-               ret =3D record_dumped_fd(fd, true);
-               if (ret)
-                       return ret;
-
-               ret =3D try_dump_dmabuf_list();
-
-               if (!ret)
-                       ret =3D amdgpu_add_to_inventory();
-
-               return ret;
-       }

        pr_info("%s() called for fd =3D %d\n", __func__, major(st.st_rdev))=
;

+       if (ret =3D=3D 0)
+               return amdgpu_plugin_dmabuf_dump(fd, id);
+       else if (major(st.st_rdev) !=3D major(st_kfd.st_rdev) || minor(st.s=
t_rdev) !=3D 0)
+               return amdgpu_plugin_dump_drm_file(fd, id, &st);
+
        /* KFD only allows ioctl calls from the same process that opened th=
e KFD file descriptor.
         * The existing /dev/kfd file descriptor that is passed in is only =
allowed to do IOCTL calls with
         * CAP_CHECKPOINT_RESTORE/CAP_SYS_ADMIN. So kernel_supports_criu() =
needs to open its own file descriptor to
@@ -1848,12 +1851,123 @@ exit:
        return ret;
 }

+static int amdgpu_plugin_restore_drm_file(int id, bool *retry_needed)
+{
+       char img_path[PATH_MAX];
+       struct tp_node *tp_node;
+       uint32_t target_gpu_id;
+       CriuRenderNode *rd;
+       unsigned char *buf;
+       size_t img_size;
+       FILE *img_fp;
+       int fd, ret;
+
+       /* This is restorer plugin for renderD nodes. Criu doesn't guarante=
e that they will
+        * be called before the plugin is called for kfd file descriptor.
+        * TODO: Currently, this code will only work if this function is ca=
lled for /dev/kfd
+        * first as we assume restore_maps is already filled. Need to fix t=
his later.
+        */
+       snprintf(img_path, sizeof(img_path), IMG_DRM_FILE, id);
+
+       img_fp =3D open_img_file(img_path, false, &img_size);
+       if (!img_fp) {
+               ret =3D amdgpu_plugin_dmabuf_restore(id);
+               if (ret =3D=3D 1) {
+                       /* This is a dmabuf fd, but the corresponding buffe=
r object that was
+                        * exported to make it has not yet been restored. N=
eed to try again
+                        * later when the buffer object exists, so it can b=
e re-exported.
+                        */
+                       *retry_needed =3D true;
+                       return 0;
+               }
+               return ret;
+       }
+       pr_info("Restoring RenderD %s\n", img_path);
+       pr_debug("RenderD Image file size:%ld\n", img_size);
+       buf =3D xmalloc(img_size);
+       if (!buf) {
+               pr_perror("Failed to allocate memory");
+               return -ENOMEM;
+       }
+
+       ret =3D read_fp(img_fp, buf, img_size);
+       if (ret) {
+               pr_perror("Unable to read from %s", img_path);
+               xfree(buf);
+               return -1;
+       }
+
+       rd =3D criu_render_node__unpack(NULL, img_size, buf);
+       if (rd =3D=3D NULL) {
+               pr_perror("Unable to parse the RenderD message %d", id);
+               xfree(buf);
+               fclose(img_fp);
+               return -1;
+       }
+       fclose(img_fp);
+
+       pr_info("render node gpu_id =3D 0x%04x\n", rd->gpu_id);
+
+       target_gpu_id =3D maps_get_dest_gpu(&restore_maps, rd->gpu_id);
+       if (!target_gpu_id) {
+               fd =3D -ENODEV;
+               goto fail;
+       }
+
+       tp_node =3D sys_get_node_by_gpu_id(&dest_topology, target_gpu_id);
+       if (!tp_node) {
+               fd =3D -ENODEV;
+               goto fail;
+       }
+
+       pr_info("render node destination gpu_id =3D 0x%04x\n", tp_node->gpu=
_id);
+
+       fd =3D node_get_drm_render_device(tp_node);
+       if (fd < 0) {
+               pr_err("Failed to open render device (minor:%d)\n", tp_node=
->drm_render_minor);
+               return -1;
+       }
+
+       ret =3D amdgpu_plugin_drm_restore_file(fd, rd);
+       if (ret =3D=3D 1)
+               *retry_needed =3D true;
+       if (ret < 0) {
+               fd =3D ret;
+               goto fail;
+       }
+fail:
+       criu_render_node__free_unpacked(rd, NULL);
+       xfree(buf);
+       /*
+        * We need to use the file descriptor used to create the BOs for mm=
ap later, otherwise the kernel DRM
+        * drivers will not allow the mmap. Therefore, we keep a copy of th=
e file descriptor (stored in tp_node)
+        * so that we can return it in amdgpu_plugin_update_vmamap later. A=
lso, CRIU core will dup and close the
+        * returned fd after this function returns, and this will make our =
fd invalid. So we return a dup'ed
+        * copy of the fd. CRIU core owns the duplicated returned fd, and a=
mdgpu_plugin owns the fd stored in
+        * tp_node.
+        */
+
+       if (fd < 0)
+               return fd;
+
+       if (!(*retry_needed)) {
+               fd =3D dup(fd);
+               if (fd =3D=3D -1) {
+                       pr_perror("unable to duplicate the render fd");
+                       return -1;
+               }
+               return fd;
+       }
+
+       return 0;
+
+}
+
 int amdgpu_plugin_restore_file(int id, bool *retry_needed)
 {
        int ret =3D 0, fd;
        char img_path[PATH_MAX];
        unsigned char *buf;
-       CriuRenderNode *rd;
        CriuKfd *e =3D NULL;
        struct kfd_ioctl_criu_args args =3D { 0 };
        size_t img_size;
@@ -1869,109 +1983,8 @@ int amdgpu_plugin_restore_file(int id, bool *retry_=
needed)
        snprintf(img_path, sizeof(img_path), IMG_KFD_FILE, id);

        img_fp =3D open_img_file(img_path, false, &img_size);
-       if (!img_fp) {
-               struct tp_node *tp_node;
-               uint32_t target_gpu_id;
-
-               /* This is restorer plugin for renderD nodes. Criu doesn't =
guarantee that they will
-                * be called before the plugin is called for kfd file descr=
iptor.
-                * TODO: Currently, this code will only work if this functi=
on is called for /dev/kfd
-                * first as we assume restore_maps is already filled. Need =
to fix this later.
-                */
-               snprintf(img_path, sizeof(img_path), IMG_DRM_FILE, id);
-
-               img_fp =3D open_img_file(img_path, false, &img_size);
-               if (!img_fp) {
-                       ret =3D amdgpu_plugin_dmabuf_restore(id);
-                       if (ret =3D=3D 1) {
-                               /* This is a dmabuf fd, but the correspondi=
ng buffer object that was
-                                * exported to make it has not yet been res=
tored. Need to try again
-                                * later when the buffer object exists, so =
it can be re-exported.
-                                */
-                               *retry_needed =3D true;
-                               return 0;
-                       }
-                       return ret;
-               }
-               pr_info("Restoring RenderD %s\n", img_path);
-               pr_debug("RenderD Image file size:%ld\n", img_size);
-               buf =3D xmalloc(img_size);
-               if (!buf) {
-                       pr_perror("Failed to allocate memory");
-                       return -ENOMEM;
-               }
-
-               ret =3D read_fp(img_fp, buf, img_size);
-               if (ret) {
-                       pr_perror("Unable to read from %s", img_path);
-                       xfree(buf);
-                       return -1;
-               }
-
-               rd =3D criu_render_node__unpack(NULL, img_size, buf);
-               if (rd =3D=3D NULL) {
-                       pr_perror("Unable to parse the RenderD message %d",=
 id);
-                       xfree(buf);
-                       fclose(img_fp);
-                       return -1;
-               }
-               fclose(img_fp);
-
-               pr_info("render node gpu_id =3D 0x%04x\n", rd->gpu_id);
-
-               target_gpu_id =3D maps_get_dest_gpu(&restore_maps, rd->gpu_=
id);
-               if (!target_gpu_id) {
-                       fd =3D -ENODEV;
-                       goto fail;
-               }
-
-               tp_node =3D sys_get_node_by_gpu_id(&dest_topology, target_g=
pu_id);
-               if (!tp_node) {
-                       fd =3D -ENODEV;
-                       goto fail;
-               }
-
-               pr_info("render node destination gpu_id =3D 0x%04x\n", tp_n=
ode->gpu_id);
-
-               fd =3D node_get_drm_render_device(tp_node);
-               if (fd < 0) {
-                       pr_err("Failed to open render device (minor:%d)\n",=
 tp_node->drm_render_minor);
-                       return -1;
-               }
-
-               ret =3D amdgpu_plugin_drm_restore_file(fd, rd);
-               if (ret =3D=3D 1)
-                       *retry_needed =3D true;
-               if (ret < 0) {
-                       fd =3D ret;
-                       goto fail;
-               }
-       fail:
-               criu_render_node__free_unpacked(rd, NULL);
-               xfree(buf);
-               /*
-                * We need to use the file descriptor used to create the BO=
s for mmap later, otherwise the kernel DRM
-                * drivers will not allow the mmap. Therefore, we keep a co=
py of the file descriptor (stored in tp_node)
-                * so that we can return it in amdgpu_plugin_update_vmamap =
later. Also, CRIU core will dup and close the
-                * returned fd after this function returns, and this will m=
ake our fd invalid. So we return a dup'ed
-                * copy of the fd. CRIU core owns the duplicated returned f=
d, and amdgpu_plugin owns the fd stored in
-                * tp_node.
-                */
-
-               if (fd < 0)
-                       return fd;
-
-               if (!(*retry_needed)) {
-                       fd =3D dup(fd);
-                       if (fd =3D=3D -1) {
-                               pr_perror("unable to duplicate the render f=
d");
-                               return -1;
-                       }
-                       return fd;
-               }
-
-               return 0;
-       }
+       if (!img_fp)
+               return amdgpu_plugin_restore_drm_file(id, retry_needed);

        fd =3D open(AMDGPU_KFD_DEVICE, O_RDWR | O_CLOEXEC);
        if (fd < 0) {
diff --git a/plugins/amdgpu/amdgpu_plugin_dmabuf.c b/plugins/amdgpu/amdgpu_=
plugin_dmabuf.c
index 93a975e16e83..859ff42bb76a 100644
--- a/plugins/amdgpu/amdgpu_plugin_dmabuf.c
+++ b/plugins/amdgpu/amdgpu_plugin_dmabuf.c
@@ -160,6 +160,8 @@ int amdgpu_plugin_dmabuf_dump(int dmabuf_fd, int id)
 {
        int ret;

+       pr_info("Dumping dmabuf fd %d\n", dmabuf_fd);
+
        ret =3D __amdgpu_plugin_dmabuf_dump(dmabuf_fd, id);
        if (ret =3D=3D -EAGAIN) {
                struct dmabuf *b =3D xmalloc(sizeof(*b));
--
2.52.0

