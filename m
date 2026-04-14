Received: from dispatch1-eu1.ppe-hosted.com (dispatch1-eu1.ppe-hosted.com [185.183.29.34])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B34F230B533
	for <criu@lists.linux.dev>; Tue, 14 Apr 2026 12:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=185.183.29.34
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1776169653; cv=fail; b=MIG4pOP2yKGjikEvX63DhcWCIj1kA5o9+WkUn/KQ4DQ+YejbJtOqav/YINWNLBibI0n84XRL0y4+afIHLse+Rn2KDTPQdoJdB/zwzmhk5NGbOYF3989nG3BFurLxwBWZiH019Aa0qqxYVaw0wXUJmjIboBNqvX3qVmOuIRYfvhA=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1776169653; c=relaxed/simple;
	bh=Rptge/RpkpWA722FkKPCfWeaNS0QBkNBJRd9KUa3lXM=;
	h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version; b=agzt1Gd3sQRzN9XLBScyDnSaN8m3/UnSL71oj17uF5p53ji8sLe40NfbwGfDXiVXrmmHFEUUwYtZXhi2GEWbHveBuXUzjcP4GzJuv3rL2umCmKcmZI8kNPoo3b0xSjyfA+OyA13phgVQK0oNnLhYjT08/q3pXrce3bfAgHayLy8=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=drivenets.com; spf=pass smtp.mailfrom=drivenets.com; dkim=pass (2048-bit key) header.d=drivenets.com header.i=@drivenets.com header.b=e40EzB0R; dkim=pass (1024-bit key) header.d=drivenets.com header.i=@drivenets.com header.b=DR5J1zyJ; arc=fail smtp.client-ip=185.183.29.34
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=drivenets.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=drivenets.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=drivenets.com header.i=@drivenets.com header.b="e40EzB0R";
	dkim=pass (1024-bit key) header.d=drivenets.com header.i=@drivenets.com header.b="DR5J1zyJ"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=drivenets.com;
 h=content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:message-id:message-id:mime-version:mime-version:subject:subject:to:to;
 s=selector-pp-1745926839; bh=Rptge/RpkpWA722FkKPCfWeaNS0QBkNBJRd9KUa3lXM=;
 b=e40EzB0REJSOA8vOOYhtHIu5oXLjNAs3h8C0JZqVCfQGD4NgmPEHnIrd1o8CqcL8/FLICdAqj3y3lHVH1U8TQix63mY3cXmWajNkloFoLyZkPkOfb2137Xoy5soL65UuG7KSeRVvLji/tE6+SkZo/6j4nYmkedO8QJMpecSouuGBPhhdTFRC5q/ag/18nJUdgSle7M65MumfzuK3xlg6yDuC73bu5xeiV0gqFJ0JUDYWhI2QfXyiQvmwVkstTEF0Nw7uKfYVCSjtwjTaWZsBT7HfvWYXODitW6WCqXHOVTieDJWuRCvT9jX2RH//KwIoihQ8HTDIpvIsWaaI+oLyUw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020103.outbound.protection.outlook.com [52.101.84.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-eu1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 04FD71C0069
	for <criu@lists.linux.dev>; Tue, 14 Apr 2026 12:27:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KxN0rV8cC17P5zVWVi0E7LPGYlHTCwiOB3Hdwjt6p3c4cirHCQdLaNVmjpYWMSXji2D7DESie80YSvyC4fvTq/IKidG6jFiIzMU+F6PlFX5fTHNTgjQvZlMjqWpNFnJVyF9ozMj6kMtZBBs6l2uq3VTL8QAXAdFak9wLjmXpehuCWPoxXNhJ+fesdL7k0d5NBVla+ufZGmmzuUBtbnGOPFb8kPmNqp2Q/ZQul8hvVrmuE964MDg6AoZo3cc2ehm/kjKVVIEXsuGv5xzjKQ8bC6p1PUAXaDw33JRaWSYfrzV/XNUmQttpjEdl/dTg+FNjSj2e5VbFUGsYw3hmMFz6Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rptge/RpkpWA722FkKPCfWeaNS0QBkNBJRd9KUa3lXM=;
 b=Xg3hVdxQ78FsqG5Hr7AAIK3EXRSjOm0a5X1DgOkzPtNfiqA/YCdWtBLu8DJEs85r+ta/90F4pVm8BrmkNgUJVVKZB6Y6HcKQJNESZIFiZ5FNIEP5KXeb2+KkBzW1dhdXg/vsWWmf4p7CkALxd8kWWFiBgAN7D/DsWr2gkBePl2KK+dbedElRBv+LlpxKXtbJ8k1GB5ULLgXCstu8AMdqUneHpS8FcVsKzT1kOuhmT/8FuUIYUsBWgNWNsY1K5Hu6zOR0SDslMnn7i5BAZvtK5wdobZvdAWaahmdrDZ1PPXc7lCdXzB3ybTsARYMiOhaPYo9aE6T3yYChfqPqMlxCRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=drivenets.com; dmarc=pass action=none
 header.from=drivenets.com; dkim=pass header.d=drivenets.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=drivenets.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rptge/RpkpWA722FkKPCfWeaNS0QBkNBJRd9KUa3lXM=;
 b=DR5J1zyJhKvKX5CydWUj1ZG/HlsziUM074/3RG79f/6u9A9Bvy/YUVx9g14lvqNLa23cThZ1zcJa5M+SaO+7BB3lt5ag9AJ3+zRCPQ4yMQ0pKNKRzVrOw2lbtRkiZL+HGmOWJDMccPEsJOW4x4egZuATIN6c+eb+R7pwMN61dfM=
Received: from AM0PR08MB5489.eurprd08.prod.outlook.com (2603:10a6:208:18e::17)
 by VI0PR08MB10777.eurprd08.prod.outlook.com (2603:10a6:800:201::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9769.48; Tue, 14 Apr
 2026 12:27:20 +0000
Received: from AM0PR08MB5489.eurprd08.prod.outlook.com
 ([fe80::9d42:3c62:5555:cdaa]) by AM0PR08MB5489.eurprd08.prod.outlook.com
 ([fe80::9d42:3c62:5555:cdaa%4]) with mapi id 15.20.9769.046; Tue, 14 Apr 2026
 12:27:19 +0000
From: Tom Aviv <taviv@drivenets.com>
To: "criu@lists.linux.dev" <criu@lists.linux.dev>
Subject: Question about compatibility between major kernel upgrades
Thread-Topic: Question about compatibility between major kernel upgrades
Thread-Index: AQHcy/xIOcI4TPnSh0OojsvUNCEwRg==
Date: Tue, 14 Apr 2026 12:27:19 +0000
Message-ID:
 <AM0PR08MB5489AC9CED0FF00B9E9E1F37A9252@AM0PR08MB5489.eurprd08.prod.outlook.com>
Accept-Language: en-IL, en-US
Content-Language: aa
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=drivenets.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AM0PR08MB5489:EE_|VI0PR08MB10777:EE_
x-ms-office365-filtering-correlation-id: 9ffbf944-3a75-4010-5887-08de9a212c2c
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|38070700021|18002099003|56012099003|55112099003;
x-microsoft-antispam-message-info:
 JxRzKW9AG0ofBqiS2oHoxn32y+ocsUvAM39BkDx+oDdRAPb1YaDx9HnTD3qf5eA7SeUnBFR+vKooqYKD9tyATammzwXPzvyqE8YMrEBXrdyBlSc+v7gHimakyi8YF7Lsw6Fptkaj8oxrs4rpYsf+2ulhYxp4Ao8DzOQFGdV9zyeefTSMoZYYKEr4JW/AqaeWyg6SGVJ/HbFUoh8QCIs3+AKK27Gc41KnBICAdfjzvMlvX4dtIioItQY9GCH3sLnmN4jvAOezcwUyqoCEH871gXol1SnCcK6HeBwMgbcYBWGHAYKK3nSDjUmYZsXWWvBhyqjzSNYn4+OuUSW0bX+VprA0nI2wEFXX8KgoIdTTB9TJ18cEO+tJDV3T6t0d9JeuLA8xNblfCkvourMBgP3LMuqRFBaIR0DIpsRDtmjdV9UEMFf8iVfLtMLsZxOAcDczCsTkWG4bL9XB6CWesfFMtsitiRewIvaP5WxoBkkTczEowiNWeNeFeHK1bQSHGeZKSjs61NySjAfFx2DgL/MlVHNMV1NwiHCsnplEbHHNmlZEMwxhNHabHVxbSsTECmKiuMKUEJzGiMvfOuFK19TyiL+7XvCiLDfZCOTvAuSuoFhFh7OpPdgb46oWD5SISPN44zgWyykvPLiIy9ycr+GIyr6Xb2qKGA1x5wZKhpHTvvpjdEYOqfA545JskYVho1LD1+CFhX2zMSRJt4T1Y1ltG+ckNxixZsbZ4RLsv9KL5/UQ/0wXSu/3WxQnS0XP1g0FRADgvZbVtni6TlmVuGJM/yMkcKfzRL9vpUYHNOeW3Fc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM0PR08MB5489.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(38070700021)(18002099003)(56012099003)(55112099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Pd4EAy8r6vZKzmTNUSd3XwMWqRs9qL6tuWAI4xGOCRs0CUAxQFndg5zlKkcz?=
 =?us-ascii?Q?2E2+/8bypWWfCwJ3d/ob6/72oEeHuFKAFfQEgKJ6PNXohrcHEQJfYBn/KuX3?=
 =?us-ascii?Q?2sdEFWUPZnPkIcsoLthPDgZIbV2Oi8pqJ8p4YqHMWrjKp9LLZDkoM3REgujz?=
 =?us-ascii?Q?eSzdd0T2n9uIDQ+/v2Wmm/rcA3sLhRhfcszl+kKCwoZRpqGfgOxrHtjR6+p6?=
 =?us-ascii?Q?sxXllkUlF8Pn6nmYbqiSLdgopgLgvd7iS0jkC7u0SQzYJSMNj654i/9eJVc8?=
 =?us-ascii?Q?Gs2ZiITtVWvyJzKNEUp8zhRSyEPGTMhQ7S2knTadZ+h96i8nZ9SssfEB5KB5?=
 =?us-ascii?Q?JDtPS9bXcw3yH07cVjD7KNL0wnOPUxud3J2IlNFl/EiyV0J3aI8HSErkjyHQ?=
 =?us-ascii?Q?b/+r2mbEKDfj+VEqa5VbvRREk2fLaM31xJdyk1X4WFadyjSgN8JjqtbPPY81?=
 =?us-ascii?Q?LCkXGjubBAIlBwJsUQ2BI0gHyZlN4sIea+K8uPyJWBs/GzRo5lDyNTwF2v1M?=
 =?us-ascii?Q?APR+5V2+0OCsFskmDfNm7WzC3VEChzh35WsDJtprSc/eie4HgDm+0aqUzzVe?=
 =?us-ascii?Q?FPho6pYpNrx4yYss7jiVDf/wka0e3Ps1FSHJIvxO9bnn/UbsU10vkAXL0zvg?=
 =?us-ascii?Q?R1E2V95rQ9HAYoDOf6GIeu1HrFK24paGQwkt7A9DN+GWOSoTGT8SduNnNLtN?=
 =?us-ascii?Q?sA9Me3nchzEicgARCCqSK2X0E4tBpPcLg5EgTfZTDyAWuq/D4X3z4ZUgBmDW?=
 =?us-ascii?Q?2n9zMHGi/1hyfLvEMeYqdOfoebxjJO6Y9TPORj8FQuk20NwOxk6c//Kfmhj9?=
 =?us-ascii?Q?f8Kugj0U1Qcxi5VYsz3Otj3weTMW7GjtXdQoStHbzFZWdkz2MpBIx8e85e/I?=
 =?us-ascii?Q?7HUaqQQj3fDHgRP4E17g0bF2PExWTDOjhnTedKiCaw+97nCgAmVsvrpPzMlm?=
 =?us-ascii?Q?R+Z2yXnPBJAqxTWhggf2ksH/ByKkrLqSfrNPBWUA8nT6th0MRgzIU6Q9X7kN?=
 =?us-ascii?Q?cRLnrcKD7dD9zGS4Qqgd6a4hf87fLz369SPxbge1thm9NcBhE3vJ/fHTOXiG?=
 =?us-ascii?Q?TPauqL3BYofAIcvyAXEwjFeWlM7zdDZar9UaVLkMcrjtMVKhYp+6pFt8R3Gv?=
 =?us-ascii?Q?tP0n8n88V2SrI2FLkxmcD/cunZsUvMTIm7MuxqMa9snPkLbhSBRCtHpsrC1A?=
 =?us-ascii?Q?KlT9suSTZTR/A1FlsTGe8J+GmtYN9GR94E9SaBeXHCCiXF79pGbSSppl3gvV?=
 =?us-ascii?Q?7KddhOAYfG7VlZdhz5hM3drUfqJtaIvJN46geAIAm99KMULfAYgP2QGafBbs?=
 =?us-ascii?Q?drK2skj3/YOMmTUk9tbibYroKdLSd655ylpddUBuklraxqIPa/oVR8xxrk5a?=
 =?us-ascii?Q?tnmHXwfaVdrfOjeuESRcE+muJv89tYp3Bvsuzhs91T6gL7sjU3iZ/oJEZRWp?=
 =?us-ascii?Q?3W4J6NJYwWLNoJXKszJ/rEjXuSiVdddsheHiFOXG9SKphYcF04EYP0UfMuZW?=
 =?us-ascii?Q?KRbsSi7KmVGy4bnRG3+ZdJXlcLlDMQO2/fSrJOQ+TYIcrYX4zz6nvjOMYt7G?=
 =?us-ascii?Q?6RczdE2dLiv8Wxts+A1W5T47QWEwit4k9Eb1OHknC6H5rKbptLrDHPkYheqi?=
 =?us-ascii?Q?tMMHD0TuCNUgEBZi2bU2KrjUzmmTziOVHfWOb6fniGWAlYu4Nr12egMGQ7Q3?=
 =?us-ascii?Q?bQbRIun660YHE6f6nqZ+VOJs+glpft3eS/9cNmV4zhAXo5c5?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	Cl+0kCUZ5lS0XUxpbqh/zNXLxQRUyV0rSA6zNWM6oqajB23wMs0zu47zd6fCOsVmCJxNQ53hFqbPGFBY5hrmYfwd0kayIO4eqAVinA9isH3XWrCpZDyYjvoLtxHB7qurSvcqXXXXZZwXaewLKPWIFJ80fipXlcWBa70uzn/G3CLyXbDkmqatWJ3ciBMqvl+bXkOj7+9ksDRQw3fSBZi4/qqogWulyutnk8tJfr0tXyqXigHKXFyIaEwYqsDeSGzJ3UCAQ6ud5YoNKStTleNpAjlgmTSuN0IPgkWiCcYfXmgvQiGg58G9ZTBZgLHdBnIlOjVdSJuNW4Uk2MdW8kzqKQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	SUZYc4IsQPoE5N+aLI344JDkVCUUW0ZTzdyMn/JOp7WEuso1yBcOC9ej8GCgKCkDX/GPw/yc3u1xVIGzkHfP2q69Yo4aFBjFBDYo7qDBwge+UhgeZsQ87ZGtQP7CEaSO4fa8wO7sY44m5YRd5AkjDG6QZUg60bmw23/v8aY20uO2na3Y9nqQ+j3xpSgmIYCsa4cFYghjDEoTcT/nPfSGHaB+G3ahJQ/u0EHPCXxjHHE08+yTh1pXVm3ncdr1PY9Ghr7FdFM80qJy3/L6U0WyWLqnpH/cO5rExRNs2ESROLGvC5N3eQjJDnPuTOKPuZ1u9GicfpBtCAQ/GkAwqbRpE2GOaEe0y4u+mlQRJK2+46FC120bYRWv/JoC3TVux/YS8/ypmu3sRwleSWob3nuqJkLO0jwwaIXSXBa7nOuQ0T8V0eLptM/UzWqAR8QiU8VcNNDFP78tdapAHXmM7hBDn/n3+pXgdSOB7HRaAmg6N14oYFs6juZCFdBYT86ur0LX2fOjQB3GCj+2F+ybqN5Dwm0a4xuiRIy2thhARSDLmzulIgH1Su+ozsJLGIgemJto8sv7KGBaCurnXAUniTiq8OZTtZabHfYa1iZ6LggTZJULdcapwNgDbk1VqqFiN/XS
X-OriginatorOrg: drivenets.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM0PR08MB5489.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ffbf944-3a75-4010-5887-08de9a212c2c
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Apr 2026 12:27:19.8589
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 662f82da-cf45-4bdf-b295-33b083f5d229
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jpqeByRhAEBFen8Ctxa2xOubMs9VrRSena09q6AiX+u0yPDwsO6yvAEy05TAa26s6NHuh3G2r6I/essGX8zi/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR08MB10777
X-MDID: 1776169643-Apv2NLDBHJL9
X-PPE-STACK: {"stack":"eu1"}
X-MDID-O:
 eu1;ams;1776169643;Apv2NLDBHJL9;<taviv@drivenets.com>;0e6bcb1ac2cf8dc4c0c12f922d22a37a
X-PPE-TRUSTED: V=1;DIR=OUT;

Hi,=0A=
=0A=
First, I'd like to thank you for the amazing work all of the supporters did=
 for this important project=0A=
=0A=
I have a question about checkpoint/restore compatibility across major kerne=
l upgrades.=0A=
=0A=
My company is evaluating CRIU as part of an OS upgrade flow.=0A=
The idea is to run a container with the target userspace on the old host OS=
 (so still on the old kernel), prepare our main process in the desired post=
-upgrade state, and dump it to disk with CRIU.=0A=
After upgrading the host OS and kernel, we would restore that process on th=
e upgraded system.=0A=
=0A=
Our main concern is long upgrade gaps. Some users may upgrade only once eve=
ry 5-10 years.=0A=
In that case, how much can we rely on a CRIU dump created on the old system=
 being restorable on the newer kernel?=0A=
Is restore across major kernel upgrades something that is expected to work,=
 or is there no compatibility guarantee for that?=0A=
=0A=
As a fallback, we are considering running a VM with the target OS on the ol=
d system, creating the CRIU dump there, and then restoring after the host u=
pgrade.=0A=
Would that reduce the compatibility risk compared to using a container with=
 the target userspace on the old host?=0A=
=0A=
For context, the host is Ubuntu LTS, and the container image or guest OS wo=
uld also be based on Ubuntu LTS.=0A=
=0A=
Thank you,=0A=
Tom=
