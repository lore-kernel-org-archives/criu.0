Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011059.outbound.protection.outlook.com [40.93.194.59])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8BD2C0F6C
	for <criu@lists.linux.dev>; Fri, 27 Feb 2026 20:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=40.93.194.59
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772224493; cv=fail; b=PQckGc/ixRn24XjdjAqJk0A5lF4bzIPpvTJSREkx4UtVX1kE0icS2Sc0ufY/wwTtaO+lxLZ6fSFqzaScMLwHqq3aG9Ij8Fc4IMfZl65gHNA/y1SENvkUlr+DthOizlVim9XgEgVbFioEUAOHGx7CfmOuRUSu2QDqxanSleePvvs=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772224493; c=relaxed/simple;
	bh=8jNZXxg4pxGgSOz/ne66E68KtHf1csg3LgTAUtbiwz0=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=lmjEV5V5x5A7dfeBMw6n1ylW+uD6C2tINDKDuEVT/R+fPGBkU7J5IiCsfRY/YHDw1pUbfdQZ9OsvwSoITtqZ4gW7SEgxR/Cc1hIA6bm2lR3tJ3YyKEivGbla2KOeL3/eQQe0ZEgjf244P5aIHTdYStW7lbEEsBpvMq+/Yb2Qx+k=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=cpI/hv7g; arc=fail smtp.client-ip=40.93.194.59
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="cpI/hv7g"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GyabHsCWgN2KNJPkVHlXHsc+SBuKCyZ5K77rjm5Fs02hollJdP5Z2gMYoPYvL5aDGaytedDCnzikemZsRt3LhzytWbEoAKhQdy1SsyvupgSomx8Nu5zCmXk+5OJWiO3vZdKcMof9azs1lOxVLj3cGVZuidmMVzHp1DUZ5f4h+4KOJKLUZbCbTOzW7/C4QPbpPPSqn6nMM028/Mhfi9rvcCuFPyh/PzUSICc1taJQFu7CRoykD+e6/tGOSRTJfhY/F5ENNkkGRXZXBvyUfN49rknxyCorORQt4knTYkgx8dM5SfMmB1QotMnaQtlfUpd/7rd2zFFDyLeMfPsxMUmRnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h1Fb2s2FpW5HGkt/D8V7PVZheo1wLFSqmrdcNf/Z9zs=;
 b=Ot4yIjQMcnDKR7fLS0j0sYHEw5wXGTdnm7fOpjs9dwshKs+sfrmz8WUzLx1teRCWld/yxF3P46+Hh9drKYeVkxtWA5xpfEllqVcSgs1Rl6QsQxq4NVOAlXYAQemo0xOE2q7Cn4YeHfYCwoP1bFWJ1QjX/vcZj7GUNJc6Xk3+CrJ/epaTQheLTcY7IlsuIexgTzzgs59mTKj6MR1TUs5VnwABsyLshQ4E/SAocFfUYUk+kT/5Nhg+bXvhDN5VR8ZaKJJ7yqWGynmM5ki24PMIB4GQ08ItYyd+dUaezFGSpgr9BxOzzjYl8G1BiV2pEiNQkHljm4YZ6WYGucn28s13Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h1Fb2s2FpW5HGkt/D8V7PVZheo1wLFSqmrdcNf/Z9zs=;
 b=cpI/hv7ggiXiVOBO68Ly/2vYPH4BUj/V4ylUdJJVXOX+qqTQRNR6eoPmxROjQxyRU2KlqWrgZIeUfOpcPfC4DVELqBsxUz2KwCQjuh9dkW1zeEuCqotGhO499PZFXeInnnng0kbs+KZu1kqW+XqYz1FsjyZaJBxffg7ZxqS4WVs=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by DM6PR12MB4484.namprd12.prod.outlook.com (2603:10b6:5:28f::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9654.14; Fri, 27 Feb
 2026 20:34:48 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%3]) with mapi id 15.20.9632.015; Fri, 27 Feb 2026
 20:34:48 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [RFC 15/26] plugins/amdgpu: Add plugin to inventory even if
 process has no vmas
Thread-Topic: [RFC 15/26] plugins/amdgpu: Add plugin to inventory even if
 process has no vmas
Thread-Index: AQHcomE+qesc170FcEeV+2duer3697WXDCYm
Date: Fri, 27 Feb 2026 20:34:47 +0000
Message-ID:
 <SA1PR12MB8144C229143C0D41F53405D1EF73A@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
 <20260220120514.4540-16-tvrtko.ursulin@igalia.com>
In-Reply-To: <20260220120514.4540-16-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Enabled=True;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SetDate=2026-02-27T20:34:47.297Z;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Name=Open
 Source;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_ContentBits=1;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Method=Privileged;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|DM6PR12MB4484:EE_
x-ms-office365-filtering-correlation-id: 5d038161-cdf7-4133-9a42-08de763fa665
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|1800799024|38070700021;
x-microsoft-antispam-message-info:
 VJMjaUf3lc++1NGg0LOeU8lz1BaEk01EerUYiqLc2atbTdkEqZ5tvLo8nnsFBo5XHJVK2KrgUwFGUdmVSOxO13ehlWkNyike5ZewyFFJwbVknpqM2OdnRZ70/W9CUMYq+y138atvr69yOSwcdXhR9jiuOpfhUnw7s/P6qxPepLa9YX49ae/UCNXXtVJZhU0nAU4NPJSVbgYcXOWGXtRpT+iE3fmr4U75RjPliqGpNY+r2HNQ6EOLgfPhdEp8iqSGF9Xs1fZib6R4t+BwFQ9VIZD+Z3DthsL9YwOWt04GFHCN+i/ooWeUfrjFUz/d9K3Mq/fWzZthoRE7S+uhtxl5n0J8wcomct74SDEsCV/i76V1Z26ffbGJcf278ruWPPtulTX+6z/NId3pf9INvs+39vPIMkInieWBY3tvGQa6WzBLJugM2mXE3lKuHh7M2yvK+w4Dni31Ba05LcU04b7N0vMCyMkD8h4sH7FRqUwzd+KlCnGnwKw78vVSmJnVx+8cOqobuAYTfZbLQMtvRdP353UVYvUY6Ys8kCmKajkaKO+h3RcLat2VGxlglWdtevhJWij4P/YlZbB7gcOlGM+V85+R7IFSIuvIo+2ysRNPwIuNcJ2UxKsAlUN4fI1mYF/LQy2dx7o6L0ecZ2s6kViI921u+aXFx4mOdaKS5MhIGOqvUVRxvp0cZWFD8ALW6wv+upLTlm0qRGxveIuUICHUaiEZjDixTF8Ur1iI+t+9hybw06dc3ZAIOsYWETB4YCXYJL9q87ZC/dfCcTtDdBKnpAtrfK+sz5L2X+CkQDPbzAU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?pD6Aenvpa2H1MrEneNh6wGImdOtJG6Lkt8h14uKZAt5/WKKWvsE5GkJpgX84?=
 =?us-ascii?Q?o0glWY7IbrDlEs2FZVMQNXWzB6qwfPvHRdBl4otdE/lV4/FYYXlPq7qWbCJZ?=
 =?us-ascii?Q?6DEGJtHD6d2WPq4p5HwgQHEYG0YJ4bgjLsr7O9/itIzF4BviljTsvuXF+O9r?=
 =?us-ascii?Q?E6Ib8ekeC2k0cGumWeD/gRJHpefy8gTcFNtewBGyCoSW2mu/yUnpuunm/KJw?=
 =?us-ascii?Q?WBimVhk12qQR89sVJyk8DT77Pow/hKrKDYUi7Pl6pfv9yQrVlG8J8TFFx5Dq?=
 =?us-ascii?Q?plErnPNcxDx3wRUb3+ez2K23a2WPQe8lzt1BH1C4McmMn0wtVdVcfkzR7vuM?=
 =?us-ascii?Q?x5n/MeKovf99BwZvgAa3NVUvPF/ZvBs9Yl5n9oaLfkuceLLy0Vt4J7wcnhBS?=
 =?us-ascii?Q?ByysudWEskKAkNIOOmD1w5ll2Pxan8M/X8AlX5+bY5atB0Ncw7JqDC0OBgyz?=
 =?us-ascii?Q?0e+IExTot5Mm+WUmWuQj3AkrMJe+qPWjW/3IjJj+FerXLPfYROA6fw5pDB7u?=
 =?us-ascii?Q?mSfao7eOsp/xJqqlAHukPzYJhymqfXeEDwa+2WTbDNbRagrBzLEH+iWAtj/Z?=
 =?us-ascii?Q?smvRWnGNYi3Tjj1mK/NTWALGIYAtMuf6S3hFP0cCTiyoQndJ8bIgoPqh8lN5?=
 =?us-ascii?Q?0fiRr8LNgiglrFXBSAuuZ7rGVl49sdNFxK7oL/FyAymj8UEm6BDcrJctf0Fl?=
 =?us-ascii?Q?g3i35nG6BmmbAz3TFIe/M6wRz9yQ9uZy5YD7imLerddPUJIyVTqxoCetCRhW?=
 =?us-ascii?Q?bNzxfUMAxqTpAiKFkU63jiJuUvA1UIh6u0tQI7/JZ/Elp5zvMycVcMJ0zurn?=
 =?us-ascii?Q?Um8XUd8mP8pL4bE6+By4EC4BSdeYaLV36RZFoi8TkL7gVucFw4pe6qgXo00c?=
 =?us-ascii?Q?7u23YsNKaZhNCRc+/wrloZ6vE4WdOu9l8lGtr09HHzNbWunk+QX8qucucoHW?=
 =?us-ascii?Q?OuZxwH1rakUd4HMnOA5x2e7dXDp4MWMD+jVfcUeJo/vCg9nVrfw98K+89Ie5?=
 =?us-ascii?Q?5VpPfJrYjv8qPOh+iNK30lu2jmDfK685HEZhWeSf0cSObwWGIJbvPrQs6vP2?=
 =?us-ascii?Q?dr2QlRkc78OZThm3le8/UeHSw5jBC9zA+AiBIaF9JhTI+AQj3Gh/WmhEJ+D0?=
 =?us-ascii?Q?uc6ALcUfcdZN/wUnYvrswpXpV0m8Bdhmyx7WO3QaVexnGvssJKkCW0NFXq4I?=
 =?us-ascii?Q?H80rxMgMBqAu8AAdp1Ro1oWW9FZWvppdCl8xlDaJJDOQyMZxReXO2sWFGlUl?=
 =?us-ascii?Q?/vCcUziwt+6wiuNtqio4D5T524oWv8Jx03DqVejaxRIhB3+7L+YDUwUrvXcN?=
 =?us-ascii?Q?BE6eQQVdybk3IMSLdTaEBVsfIolt4L6W8m9kzc5I4NU08ZN68YoYT/g4nYXE?=
 =?us-ascii?Q?CDylvWt8ReWDI9+itB5/umqcOrJFUYpSrL8nfWHpJZcULO6MxHOlXjwLr66t?=
 =?us-ascii?Q?iZUturSFmWwmk4TwyQjY4vlIdKEjZfmbzI+RKS01mwS+wFBWVZMFa6RZOTaZ?=
 =?us-ascii?Q?JuCX+LNyMG1u8u4KU6AiJOw1JOG0lvsmvFS8TN3XJLKehqz/EAM6Nl5WIDsM?=
 =?us-ascii?Q?YMxPu5WnR/aRJyQsHesxv249chm1kC2lp7T8KeaabpKfbtr3S+Az3Ps0XAMF?=
 =?us-ascii?Q?q4jU9O6/t4LYYrEofS9xmi1ePEds1H/vVnFy+O7mSXo+dNAhhTTnPrdd1B3Y?=
 =?us-ascii?Q?9sC6zsVH2xv3WqE8YeDeZ+WT1r2uMd0lvU5ujOcOrmh0He/h?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d038161-cdf7-4133-9a42-08de763fa665
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Feb 2026 20:34:47.9370
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: D2h9WjRttRXQpikXAp3On6G5IxhJj7tjyFQe6kh+jvBO1SdW6deqF9vlfEEmOS5u
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4484

This should also help in the case where kfd is open but no mapping exists

This patch is
Reviewed-By: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, February 20, 2026 7:05 AM
To: criu@lists.linux.dev
Cc: Francis, David; Tvrtko Ursulin
Subject: [RFC 15/26] plugins/amdgpu: Add plugin to inventory even if proces=
s has no vmas

Currently the plugin is added to the inventory only if there were amdgpu
mapped vmas in the target process. This makes restoring a simple process
with only an open DRM fd and some buffer objects not work.

Fix it by adding the plugin to the inventory when there were open DRM
files as well.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 plugins/amdgpu/amdgpu_plugin.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.=
c
index b3cc3a12ce2e..c9c1c8278d74 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -448,6 +448,22 @@ struct thread_data {
        int id; /* File ID used by CRIU to identify KFD image for this proc=
ess */
 };

+static int amdgpu_add_to_inventory(void)
+{
+       int ret;
+
+       if (plugin_added_to_inventory)
+               return 0;
+
+       ret =3D add_inventory_plugin(CR_PLUGIN_DESC.name);
+       if (ret)
+               pr_err("Failed to add AMDGPU plugin to inventory image\n");
+       else
+               plugin_added_to_inventory =3D true;
+
+       return 0;
+}
+
 int amdgpu_plugin_handle_device_vma(int fd, const struct stat *st_buf)
 {
        struct stat st_kfd;
@@ -471,13 +487,8 @@ int amdgpu_plugin_handle_device_vma(int fd, const stru=
ct stat *st_buf)
        if (ret)
                pr_perror("%s(), Can't handle VMAs of input device", __func=
__);

-       if (!ret && !plugin_added_to_inventory) {
-               ret =3D add_inventory_plugin(CR_PLUGIN_DESC.name);
-               if (ret)
-                       pr_err("Failed to add AMDGPU plugin to inventory im=
age\n");
-               else
-                       plugin_added_to_inventory =3D true;
-       }
+       if (!ret)
+               ret =3D amdgpu_add_to_inventory();

        return ret;
 }
@@ -1458,8 +1469,12 @@ int amdgpu_plugin_dump_file(int fd, int id)
                if (ret)
                        return ret;

-               /* Need to return success here so that criu can call plugin=
s for renderD nodes */
-               return try_dump_dmabuf_list();
+               ret =3D try_dump_dmabuf_list();
+
+               if (!ret)
+                       ret =3D amdgpu_add_to_inventory();
+
+               return ret;
        }

        pr_info("%s() called for fd =3D %d\n", __func__, major(st.st_rdev))=
;
--
2.52.0

