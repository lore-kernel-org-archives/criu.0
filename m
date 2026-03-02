Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012013.outbound.protection.outlook.com [40.107.200.13])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CE84014A2
	for <criu@lists.linux.dev>; Mon,  2 Mar 2026 14:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=40.107.200.13
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772463135; cv=fail; b=g5GqPum8tPK1rtHAGP1kneRRlOSYOLbfyO4sGOMlRHiwUwHWd7dsnWI/DXjozEsHe3nIVFo78VSZIZCDHRhwUPZ/Plj58dPd8W87APSj0Be1Cffkrw5QKNiJlYn/uHjNf9u2w3TumKYcIH+nmYPNlvpKWsaAzN6Wouq5ivc5Cxk=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772463135; c=relaxed/simple;
	bh=LK23IcMk2JZNCMc6oFeA6l+HUtacc2Z2C50hDjHM7i0=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=ZVU+s/iIe/Bhf/vetVJ0tJf6SVv1MgXW+ZdykgbHlJiqwONKo+xA0DgrNgpaLlojNtGXmuDDbubHM1M+ltUXu73KKo/cfwBKEJj62x4kn094TzQY6pBAyW0jFcq0f3jiu9W/5b+RlZ7WaQWYOW/Q0kzQS1m5fNBcxgcd1gwCo80=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=EiIh/T/E; arc=fail smtp.client-ip=40.107.200.13
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="EiIh/T/E"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vumgFIbWn4hQMirQ0WjbMay9KUnR1JAdCECgVBePkaolGdJkMgysC2mijlG5E2/tQUcKSFoKN8u1v8SZKAGswNoqRffAFq0Jpb5pELLprC7rM7pI+npuXgW0vtycgGY46riuj01Z6/oiO1H7wUtIYLijbFCa8LsYNUSMGNerhXa/Hmwy07P6iTvJ37dr/qH8YENI9ZD4jYfO+RdPY9qjYXrSM1DhEkH+iQkChE4oxIQy6dvwPDThMosH47vQgkGyJCLGbHoVNrMuYmsk70OSvaSIvjbagdVixf5rLyqe4+f78jmMO0+fvp6esUdARLng/98kbQBAlZjIIoQTfd3png==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sMyECgeFXESkCPKQF5S+9e7XsanLQ4Ji6Ed5r8oqhVs=;
 b=UvpD4UQrVHm9rbz0OF3hMMgWfcCULZAVcMT3wdSh6E0HXkhg+MPsPvtjFMxXSmiVcVGOqTn0FWQgB+42vGaqPyIP7ZnWTmhPksMXIO/AZl6HJv7ozpRAzyCtkG9dozny+gfanC81yfvxf4aLnX0spdO+WskuDCIyfg7oBgwKZPVeRMpUq1T/lZ6bRZ8/J0cw6GayCwuSPYL64K6S/XKCJoxIRnFi4myYZA11PldIr6Vgn7z7+KW3ClC4TXFqTKGViS/fNPtBFAo+jAlGBojTyhF4LonNOa1WT3Eajzh3cr0ZIX/g0Sq4MP7hBAQ5JdZ3OjgPaas09wx9W+Lz+17mRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sMyECgeFXESkCPKQF5S+9e7XsanLQ4Ji6Ed5r8oqhVs=;
 b=EiIh/T/ELEZGkZSeb6WhwV12TPs4ADuMTaTWknFZogblbub+EzvQ2zj1iW9uc2bkxJ6TDQtRUqPh1wB1EBHmYNa4tS5xQSsXthmi6lLruLMeUYPOyCov5uExxg6zRjARjIXbJLy3arY41MzhHh/vASkljFEfR/foxpig0L4lrow=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by SN7PR12MB6815.namprd12.prod.outlook.com (2603:10b6:806:265::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9654.15; Mon, 2 Mar
 2026 14:52:05 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%3]) with mapi id 15.20.9632.015; Mon, 2 Mar 2026
 14:52:05 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [RFC 17/26] plugins/amdgpu: Use the load_img helper in drm file
 restore
Thread-Topic: [RFC 17/26] plugins/amdgpu: Use the load_img helper in drm file
 restore
Thread-Index: AQHcomE+aO9TMaOuMkO1MzHJ/9ayHLWbYzk1
Date: Mon, 2 Mar 2026 14:52:05 +0000
Message-ID:
 <SA1PR12MB81446040B0A02EB01D807927EF7EA@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
 <20260220120514.4540-18-tvrtko.ursulin@igalia.com>
In-Reply-To: <20260220120514.4540-18-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Enabled=True;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_SetDate=2026-03-02T14:52:04.758Z;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Name=Open
 Source;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_ContentBits=1;MSIP_Label_f265efc6-e181-49d6-80f4-fae95cf838a0_Method=Privileged;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|SN7PR12MB6815:EE_
x-ms-office365-filtering-correlation-id: c39a9b60-0cc8-44eb-31ee-08de786b4577
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|38070700021;
x-microsoft-antispam-message-info:
 CmNm7eNfybzA9cX/mVcJ0llxZyKjYUd8oneyvcN0UDUi/953FtQDkMy7TlI8odMJ4zK2VAGC2WD+GuHZyPgvxs38GIdAfU0emRI7Wg+L+zNV3T4uFuXj+yw/+vl8jvwXwOKkxMyuxjgL+yzjALN4eLPH/LtXM4zdfCCbykypLB3h4x079lv7yzKlps08HKR6UkKtpdUc1GXHRUB522cr16qCeKvOtruotW3Up1sOgslUwEo27QpGIZCCa/xbdmrGC7Kf8UCZa8dHlnz/CsQ+MUv5LMa0p1oBZ7KWC+A9ZK2Optiq/geKJ41kjDznIRm1Fiep2F58durKI54pfK125vTDxejcgMuW7UMevkUn8h0ndf2J1sLkk3+fzM7jA4zdaE7QAuzRIqWQSfYCcf24w2hQL6ozfhAjDCjPX2AQh3fFJysZNp6OVYe68fD2KaI86GHjG9+DYBeOzrAPwmTrw4a470q4XsICHQ4WXN/M3Enhf6dOjhjuTp34c9N+GziubXeRRuUjcp9Nx0fDMxTwwc/iBdeuL8Ls5rzftkxhfUz8F5FS4Tw3E7eIR2spzgoZiModN/Mm3ihMy9WBAdQYCqwunzRcato3nVWX5rh5nVqwWvyuaDD7CgCc9uMKevboEwB0PSeWQbIvUkYYXIpOdX5PR0MnGxmI8HCmg/tZXrjfI9OvMnwX/kwQi+eDaEAtpmy0SCBVvg4MUAf8xBkPyNjAWvqI1pAkajMktb0f4sixGtn1TGGVTUi1XuVzxAdXsjUZelFerGpFp1lLPSKu1gOyigsUuK21a5ygsuI1B+M=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?aCSnKYQSdWQ/1GoQ3MSlyvLayJGRW4DuJi4V5bS+3Okq7heF9IP99LY5FQmC?=
 =?us-ascii?Q?rPolFbNkFEt8sChY/O/sDEARUSGjoOK3eSbAFhx95sgzttjL8PXoB5sF46Da?=
 =?us-ascii?Q?VK1ZR3CRkx7UoXxRqwJsyJG1x+Ql+pGRdACI0tyXn9SEZou3tehhTrmHRZri?=
 =?us-ascii?Q?Ygso6GOS287r0OGo+6jrtj7kCkzkNV4l3tIwbP1zSKXZsG+v85PYBegmv8bW?=
 =?us-ascii?Q?aiwTyA4gc5vU8/KaWug/ZeEa0dxlae+CfzlDX5lTc3DsQcW3Qxe0vvDNlvD1?=
 =?us-ascii?Q?RAW0D+45sgceq6LWl3Cp7rcCwhlAUjVIwUIyRoXXt7V3wFSJZEVD/mFVBbsW?=
 =?us-ascii?Q?0Y7Y2NX73L1J8ZB81KnwtI3tcNqmeW7q9sEpMDgO+ndn/Bfm86FR6lRlm6Mx?=
 =?us-ascii?Q?sTXIbFotBaOqBjO0T9x7drzkiU0Q6r5QDxjuBOqmgoEPx9YNbEdr4H9pg3GR?=
 =?us-ascii?Q?VkK/ubpy2B5U+fLHu1yoJYmPwu/y+pi9cCV4jvpWSYI3UvQhiMhF6Azs1K9J?=
 =?us-ascii?Q?ERAYS1+ny7+F9S5jYWMaCkxq7EPQk7QSOFXmuRMsi3z3PQJ7okrfhho+m2Vs?=
 =?us-ascii?Q?4Vwo5wkuJ3c97r//Sp17P0drNPRv3GRZJ6qqwsHFAAI00lMPjuHIgjv71rWJ?=
 =?us-ascii?Q?dygpYRbMyYEDU9Qvi1hKjYddRLNaFoArOOxXP45pvhyDH4lee3sX9sTpMfr4?=
 =?us-ascii?Q?OsYMH/QKJovES7sSEVDqi7SMIdnOzVBXQdgUqPn9B1JtR5TreDq1oibyFko3?=
 =?us-ascii?Q?CQMX/gGS0fxrQzlYLkD+ePGbNOjNc+Gy4445s6RTuKzjUyI2kNlJvmnhHS3A?=
 =?us-ascii?Q?CaifvhwamiyKpUIc9ijwA0ZwE+DjmdJ5vznZ25D/RVZnEbzE6+eCsUFVhlsV?=
 =?us-ascii?Q?cxJmSSWCeusV4LkN6JbRsFRLGg8CPNIGjXzD45o882p0uM+5+rCQ5XXPU5+Q?=
 =?us-ascii?Q?llrbtgOxY+/Il1CEBXe06MHSuZ/+eKJifSPtfkOJXsgbcjIgnEOUtpG9YiI+?=
 =?us-ascii?Q?x2Eld2eNr9D3hXDseSPs+Sak2lZXhAMxcxNIil8idgwc2Ta4rQgTtZ2NZNZ1?=
 =?us-ascii?Q?RIzO+g3ILPo8fnRQetglaaD4fQkvHJfah6kvEOn8DdQPdCfPZFT8tK+jASha?=
 =?us-ascii?Q?9+jdd6PxR2jmkG2TNDyow9w6npgglhbtTzTfatPtdEy+SbFzrLWdTkh3wq/I?=
 =?us-ascii?Q?K6noJWWlTAIJrCXctVK40iiVes2uzsg10SeQPkQnrtMSRYAvBrPCqfNVXR/u?=
 =?us-ascii?Q?x+oGXdrdpyeJR8L9PcUSXhsqNmW6S04Dp5B4413vOjEmvZF6pzqRcqHrGf+P?=
 =?us-ascii?Q?NIO9Yp0B1HRPfbAuA5g6Zdz3Uc+kKeyvRvavMoyV5I0JhslpXW+4/CAFh7fH?=
 =?us-ascii?Q?cHNkr1Vs7j0mXFBRO6sW6HjwtTrYQ++dI9NpNHQOz2O1qCzCOgQ+v5qm6wY3?=
 =?us-ascii?Q?69O+ZW6rMl0725xLpu0K1uuNkM5PUyF/x/sGWJY3kXdfA1FkTeChvfoUXmpQ?=
 =?us-ascii?Q?ey1l0uxwYwM1UfBW/YLMXoLekahjkDLqNc3ePELyEYIc9vXm589ee4oM1m+6?=
 =?us-ascii?Q?PnIBD4BJchfIO71ONxaW2GWqJlhH+/5cZK4EQwaU+PSThBUyAS44rkxBSRpZ?=
 =?us-ascii?Q?1Yjm255hGOoymRwVNgdNWtZj/d8Cj+ESK9k483QoJaiDOBV/O5i12EKv/bQY?=
 =?us-ascii?Q?XTVRamYWNSCKNvqPdsS2itirr8ysxDRPgvGP8BO96ilwACQn?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c39a9b60-0cc8-44eb-31ee-08de786b4577
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Mar 2026 14:52:05.3223
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FRA7WqMEmvACxGhgZZSohKOzVoDnk1WaTN1RBWcIsADOCOBX/LyiraFQxeWqOHAp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6815


> Use the recently added image load helper in one more function which
> contains the exactly same flow of open-alloc-read.

Code looks cleaner for sure. How recently was this recently added image
load helper added, and to what? Does this change CRIU's dependencies?

David

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, February 20, 2026 7:05 AM
To: criu@lists.linux.dev
Cc: Francis, David; Tvrtko Ursulin
Subject: [RFC 17/26] plugins/amdgpu: Use the load_img helper in drm file re=
store

Use the recently added image load helper in one more function which
contains the exactly same flow of open-alloc-read.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 plugins/amdgpu/amdgpu_plugin.c | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.=
c
index 9ba12bd3a466..a653ba1aa2d9 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -1859,7 +1859,6 @@ static int amdgpu_plugin_restore_drm_file(int id, boo=
l *retry_needed)
        CriuRenderNode *rd;
        unsigned char *buf;
        size_t img_size;
-       FILE *img_fp;
        int fd, ret;

        /* This is restorer plugin for renderD nodes. Criu doesn't guarante=
e that they will
@@ -1868,9 +1867,8 @@ static int amdgpu_plugin_restore_drm_file(int id, boo=
l *retry_needed)
         * first as we assume restore_maps is already filled. Need to fix t=
his later.
         */
        snprintf(img_path, sizeof(img_path), IMG_DRM_FILE, id);
-
-       img_fp =3D open_img_file(img_path, false, &img_size);
-       if (!img_fp) {
+       ret =3D load_img(img_path, &buf, &img_size);
+       if (ret < 0) {
                ret =3D amdgpu_plugin_dmabuf_restore(id);
                if (ret =3D=3D 1) {
                        /* This is a dmabuf fd, but the corresponding buffe=
r object that was
@@ -1882,29 +1880,16 @@ static int amdgpu_plugin_restore_drm_file(int id, b=
ool *retry_needed)
                }
                return ret;
        }
-       pr_info("Restoring RenderD %s\n", img_path);
-       pr_debug("RenderD Image file size:%ld\n", img_size);
-       buf =3D xmalloc(img_size);
-       if (!buf) {
-               pr_perror("Failed to allocate memory");
-               return -ENOMEM;
-       }

-       ret =3D read_fp(img_fp, buf, img_size);
-       if (ret) {
-               pr_perror("Unable to read from %s", img_path);
-               xfree(buf);
-               return -1;
-       }
+       pr_info("Restoring RenderD %s image of %lu bytes\n",
+               img_path, img_size);

        rd =3D criu_render_node__unpack(NULL, img_size, buf);
        if (rd =3D=3D NULL) {
-               pr_perror("Unable to parse the RenderD message %d", id);
+               pr_perror("Unable to parse the RenderD image %d", id);
                xfree(buf);
-               fclose(img_fp);
                return -1;
        }
-       fclose(img_fp);

        pr_info("render node gpu_id =3D 0x%04x\n", rd->gpu_id);

--
2.52.0

