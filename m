Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010015.outbound.protection.outlook.com [52.101.85.15])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FD84A3E
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 15:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=52.101.85.15
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775835973; cv=fail; b=YAt8WKuMvxdgrDGCLsVpvseCAQah8jvHSslcf/7Iqc5D1z3zECSP7TmujFSN4HCdNRUU2uNeuRi+5AM0HKOaOFusY/CwGsPgfK72AWhw5hLiFh6KaHGZnTgPNBs66XIdRLruzk+FL0hrs9mgP7FltN/3EUwRHrP/PIWQoluWJOw=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775835973; c=relaxed/simple;
	bh=+AC3g8P8ZtoYGpx2riNuc5httTv4Bl8ehZ5guBE0lgk=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=eG9Fx9FSfK9oYvwOGRHcUA8n6uWggh+2jN7kCzJ95C/66no+vr4LKeQP2CTyjiVL++b+BbGbEqG5gjbVvA5jCjcD9HQUiPeTqLx8KlJP+O3uAJfLCMAaFtlVbVh2N70V9lzS1NcvBB3Cgw0sj5mMNOIlZ7/n4j/fnuEblT5NxwI=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=BAT2N7qD; arc=fail smtp.client-ip=52.101.85.15
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="BAT2N7qD"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=naFVygza41tIGmr97ImawxKy6p1h32aKz67M678mlfG0CucjPrbYJPbFhR3h85oauwtkUN1ehDguG5Ho3WUqv5SsXkwJL5SMC4BGKEJ9lJG9iOw5J0RpnPGZONCtFR/JqjDiHzjcwoOZak0W+S0P9ENFbJi3CVvYO0NR/qupAlmjS1BtoxaMw8M1bLxmf90hhuLClsQLgBYFNCm9ACxViivreA2JKVkCjGU0YbqiUC4GXKJe4JhuKq745D/vwk2bi6j3feooVGmky4tbbF203kVS32ppJRqPWhV/7Un8Yj37DbNkWsM8yRv6bric1Iw68pIbmL4I1S52c6MAQGAyzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BJk5uUEowpmED2uam4a+3ULpTybvOGoDKuLpdophibU=;
 b=XdwcECgXVHG0vpWx7O3xHkSufUocnaXwdv/BJna+OhcW47jySSdntm/mXbL8+ECnsUACbcqVCvfRtnAs8Vv4IjD/QAqr90DiYbUvTaYfh2beFG/YHPZ5KZg6lSlLHJ3+LL7PiumnvxJCq1jRnbuAeCIjFKjuj63EhXUluyqQgbHKM28nXssFcywhWEB8W/jgAH2hJdetbJBvJIRmt289UXIkjTa+j2YIFvGZ5vM2YO1MksVTcxNzLHau9EEU1e0ka7lqPVcoqHJ7rgEkqcY3+uZaMVuDutuLPSpcMSvWMntlnO+s0ADlUHETdzOVVgINY7s3wDS+S94oJLJsUPQnng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BJk5uUEowpmED2uam4a+3ULpTybvOGoDKuLpdophibU=;
 b=BAT2N7qDHm66zonYRA7OiHizt+hVtMKzWAy8GT0IJcu9dBJLIxfGTbBXCz5IujyMvBq6YgqbZlCZp2NxaEdBNJzXpSHST41hqWd2lTOJf3RPEvple5x/bxbRyCosvqZv4ZDJfN3MStSDstH96vBEPZZuK00mK5psuBSliye9cL4=
Received: from SA1PR12MB8144.namprd12.prod.outlook.com (2603:10b6:806:337::15)
 by MW3PR12MB4346.namprd12.prod.outlook.com (2603:10b6:303:58::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9791.32; Fri, 10 Apr
 2026 15:46:09 +0000
Received: from SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec]) by SA1PR12MB8144.namprd12.prod.outlook.com
 ([fe80::56ac:f44f:8336:d7ec%7]) with mapi id 15.20.9769.041; Fri, 10 Apr 2026
 15:46:09 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, "criu@lists.linux.dev"
	<criu@lists.linux.dev>
Subject: Re: [PATCH 0/3] Patches to allow amdgpu restore without kfd file.
Thread-Topic: [PATCH 0/3] Patches to allow amdgpu restore without kfd file.
Thread-Index: AQHcyPisPmLLX/mV4kaaU3k8nHsXrrXYb2WAgAAAsrc=
Date: Fri, 10 Apr 2026 15:46:09 +0000
Message-ID:
 <SA1PR12MB8144C2D74F85BD4C825B8F0AEF592@SA1PR12MB8144.namprd12.prod.outlook.com>
References: <20260410144509.738903-1-David.Francis@amd.com>
 <6774cb52-1090-40a8-b860-feb19d8dc1bf@igalia.com>
In-Reply-To: <6774cb52-1090-40a8-b860-feb19d8dc1bf@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Enabled=True;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_SetDate=2026-04-10T15:46:08.914Z;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Name=AMD
 Internal Distribution
 Only;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_ContentBits=1;MSIP_Label_dce362fe-1558-4fb5-9f64-8a6240d76441_Method=Standard;
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB8144:EE_|MW3PR12MB4346:EE_
x-ms-office365-filtering-correlation-id: 00855fb2-7834-4dd2-0380-08de97184917
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|18002099003|22082099003|56012099003|38070700021;
x-microsoft-antispam-message-info:
 4unBttjml06YdAotZZwoJnDUIetWFtvVMFNKU1Iwiiechg5xDldEnKOKF2aALtdw5jjajk0QXRlKlzyxXApDCrvxr8OBBbY288eF+gbNC0h9xt2umwD6Fpr/RFFRqlaYmOHhoGuzgxgrLHFCfKXsUqdbZBn8clImDjt7k3BSUcvfpnvDEd+xslG8LYWLg0ghUp/7+8jdwCXF+Gr4OLOvm6xlliofVur0JbQwZ4rP1hvH1r2zdorBHVIDR+CyZql2FPFeYnh4Qqv4+zGr2nL+bJSrBd0Op0i3tQA50wVdkL4OteUptRDFPe69KSVPcDJQJzo5KCKIhrSZW9RSOxfvFYIcwR+PhtK1BL+6mwwJ92rQORq7r4o14UuN6hqdD3+j+X/yx/fDPYHGwoTvM+lH0JrLedTrB5Vsz2KIB6szNB7gC6glx7hn7FjIgucSebIwBIZ9RXerdCViiSF/pp7cuaNyGVgWeoiAdA/Ec8psJBYlIwKn5v2JL9F9iuJL6zCMQwjKVLKrs3mf48vBb+8amLfTtB9b+iLkbUeHiblNGqDVrWaiQsRbF2nuwovlWJuRG4odzzRNW0euqD2BTrXVpogNq4PqXI9IBW99b8BVyPo0Glit9QL10HnS21oNwwDhWD6HCekdm9z451AWUD99OvXPgSs0Ty7f0nfAWnog9Mms0wffFr8hFtoZdRIwaTOrYixtz6eGS39qWh5CU5R4conTheQjtjPUbOHX3BI6pFJsUQpVDEjEe8JCzArVovrYUYXwdzfvRQDT3tC8yZJQw18vQSQazDN4ven3v96tzrY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB8144.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(18002099003)(22082099003)(56012099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?S2Ve0f/d8dQHdx8KVGf3wHMMG7gQiYjL65QiShN1tnGdzOTfw/gwu2+NNRm/?=
 =?us-ascii?Q?MMAWw5y7TaZ5BFFu0Ptjndwh77oQpOmWSdOH5W5rN0eXz7dD7U5IsINuru9W?=
 =?us-ascii?Q?VNGnW5TSUxdRTPmkCqNHNxAmbShD4GFrFdIwRZcmxBNGtdHr8EcF27Sko1y0?=
 =?us-ascii?Q?MlGdALdaHIC7Mpq80e3xUi0i4+q6amus/ZFaoFscqRLzdRtw/SCKN3OoWFfW?=
 =?us-ascii?Q?iyBeOfcTGZ5wgL8iVSe/Bp45HuKmlrAnCidcMem8XZXBTOe23HYpvOp3PTAI?=
 =?us-ascii?Q?2NXbny4hj9mAy5nElx+Q/jRLpYWM9rbBSdYOo84J8K+pbI4hI/vAwpiMqRjz?=
 =?us-ascii?Q?NBu3Ht3NsS1+p9woffR04VSrfieu2BM7CGZ2uYpztub8CfSR/r0e9AEWqdoo?=
 =?us-ascii?Q?wxAtdRCAe5pzu8ErwmJ0VHGgyL/uoqSP9AE21xypF7iDSlszvhLiIZR8a6g9?=
 =?us-ascii?Q?ejm9xLdvlkIRvyWGv16XjknOcTMsh4dVd6Gh+XRoI25kMLIr/mzK2OXoZVkZ?=
 =?us-ascii?Q?wuPwPX7Bw61Xo9iekVG62dLQbywQxmWm3f71SARDZZyO+mmrFFuleQrZtM9L?=
 =?us-ascii?Q?wFCtgASJog/hy0sKI3ITNfD2vfvIbmodLJNqmjXkQEJuXZCA54ezhhi3snVM?=
 =?us-ascii?Q?b2f22/xi+KbrFeuzM2hG6bLdDII+OLtV1NRPBbMZCNPShWq1zijZVeIzD6LB?=
 =?us-ascii?Q?AuqcFaASyQUje/iwm7+JFfmYw0UZOQ6OI81zYGYnEueoBLSjRmAAGe6vVMHn?=
 =?us-ascii?Q?PuJTtUZp5g5NB2vpvlRLW1UKKEXM0C7nRiooh16+rsEM8MoB/vM4wRW30wyD?=
 =?us-ascii?Q?HXKd4txOB0UUbHCuTlhb83CNWztgFgmB8Hm4HwQuvuUDNb8KH1G3xH+oR28l?=
 =?us-ascii?Q?5pr/Yy2ZrrHZKhtsdxKKZKO5uDlr/hEfs4hFA64fHRP+skl65+cX+ilDkeiv?=
 =?us-ascii?Q?bSLu9IBvmr6/BIlIGUkY5uooSFe7EjMnSlOE8oAavbIzcSJ+f8Qk72FcAD0z?=
 =?us-ascii?Q?jOYDEMWhVKsLen3AqMsssxwYjI8Z5LgahiNAHLzJUB6Eg4NbFHtenpUFGfSx?=
 =?us-ascii?Q?MvDaTd7h4/eIdAMKBqjRNDil85SFTPnI7H4gyB3pUDYK1l0P9PwriMOsjQ2D?=
 =?us-ascii?Q?4r81U3oBJxcCD4AWuWANXTblzznC7dY4NgC6g/6lLayoMhY4EeiBIGoRmIcF?=
 =?us-ascii?Q?N8jy07j2tBxBHSBLcYXknhuCBtfNJnvwsFYeE6h3J72ZEiYf/+Ff+YQa57no?=
 =?us-ascii?Q?bDoXAoxfvgB0qZKMrQ6oSEHFjVv/q4ebVSBBKnABSyWDCKjoEIHvKizK8SHI?=
 =?us-ascii?Q?PxmcNVl+Jlg/s2IINJ7q0h4Rrpy+OewIpOobeG+asMm3LjRXFWv7QU6mJiuH?=
 =?us-ascii?Q?4XgeT2cHgEIlAzpxmAVSy+lVhZWJuijNnT0IJR3A5DHYJ0e2q2BcZotE9tj7?=
 =?us-ascii?Q?T8pNI+KzrhTuDaxKbU+yVpr5aj8dZAbVBAFmIjchn9UI8bNMZxtHM8a6Yt56?=
 =?us-ascii?Q?HaoBpfXZsR9rZUg1B4YItbl9V0AjDKDhFnkhMpFZfElpi8CLJx38osLEjGJj?=
 =?us-ascii?Q?VPQ7Tmwkhx2VGAmzl3VGW2G1oNgWwUWWUKXEB7Vif5AAjhamP14LN4dwGf00?=
 =?us-ascii?Q?dJ8reZyzK90+HqFa+RMkLgIaEjLPGptbFVzIaQzT+2la1pG7KCmdQ4TANlq2?=
 =?us-ascii?Q?k7Yvs1UYUrdHxZEVMiIFeU7ApAZV3Eo5kxp10KK432/cl0QY?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 00855fb2-7834-4dd2-0380-08de97184917
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Apr 2026 15:46:09.3620
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1B0G0wZDjtb63oJDmXnciFTtRTfurjaI4ncZJ/hY8wa+PC26ciYajwePZbnA2yCk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4346

Haven't tested with having a BO created / mapped, but since that code shoul=
d already be in from the dmabuf IPC work, it should work.

That's what I'm testing next.

David.

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, April 10, 2026 11:42 AM
To: Francis, David; criu@lists.linux.dev
Subject: Re: [PATCH 0/3] Patches to allow amdgpu restore without kfd file.



On 10/04/2026 15:45, David Francis wrote:
> These patches allow processes that have renderD device files open
> but not kfd device files to dump / restore.

The series allows the first/minimal test case from my IGT to pass?

Regards,

Tvrtko

>
> Mostly a proof-of-concept / baseline for future work since there's
> currently no way for such a process to dump / restore its queues.
>
> David Francis (3):
>    plugin/amdgpu: Add plugin to inventory even if there are no vmas
>    plugin/amdgpu: Add topology dump file
>    plugins/amdgpu: Make next_fd without kfd
>
>   plugins/amdgpu/amdgpu_plugin.c      | 113 ++++++++++++++++++++++++++--
>   plugins/amdgpu/amdgpu_plugin_drm.c  |  64 ++++++++++++++--
>   plugins/amdgpu/amdgpu_plugin_util.h |   9 +++
>   plugins/amdgpu/criu-amdgpu.proto    |   5 ++
>   4 files changed, 180 insertions(+), 11 deletions(-)
>

