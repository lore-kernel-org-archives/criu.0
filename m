Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023087.outbound.protection.outlook.com [40.107.159.87])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40489320A34
	for <criu@lists.linux.dev>; Fri, 12 Jun 2026 13:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=40.107.159.87
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781272350; cv=fail; b=ScVtFwNUOhR+c+Dps+mJNYIzvSs1kXhNCoOyuQ/uGvKbbc20ObD14HFRulT8TjhIGd7ERWVFVFOnxgl4wtTJDWlzeHSDCTn6QhpPKDWocHUWXYh7Wu/EXVFNCZuLB4vtSOM8EWVaEsD+9JmfLgeZqg23eFYuNKy8kCuASYeGN/0=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781272350; c=relaxed/simple;
	bh=UQI83pFuqkdSyMrs0T6Uzr5oqb6PGm/RWQc60cpQBDc=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=c0oJK8vxzrkAevVAE6OvI45KNJgp3lU9ZjVKR9cw1IqxoNUiNQa5RL/BByYKRGnfAqkhJ6mFXxb/kBIZdlOwHY/3ho1gUWBKaW4scelKQ8LWhUSNIMdjjmDxQJwyT8bIzCYPutNzYsB49s77QcPEmsZ8KwGuYCjFQU2Q3zMbVEk=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com; spf=pass smtp.mailfrom=virtuozzo.com; dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.b=QCSEGolT; arc=fail smtp.client-ip=40.107.159.87
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.b="QCSEGolT"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XZ61++JmLk7YLlhwYwYk188XvHSOSAXz0usXgzsrH9wMsrhlFF2XqHizMp2/pDqAOiiPnudoWD5c5EL4kJbQauZurm5O3kCseEBuytqECHSz48+d4dNYYxBP8jloZT+LMPZFZWR/RDpD5sXL+Rk/wsdGhdl8D84onQZBg41UtLLs+WR0AUZ3Y1tg/UuBwpLQGi7ReT2xhwjIT8/1QBmlyfCQl0D6c3EM7x7r75nV9l/5eGd7mPQpQ00booIUBP9QF1DIFPj2mktWyn4ahsPuuNvZO8vEPDlZRoJLlCbEaaIDYiE4GuVA/LpTL8G1z/ykF6wucHkcH9aEKKAwr6+eUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dao0n+Nt7XZZS116fkOQQFTWNwsfZQlMedFiP8ZLC1A=;
 b=S0qNN0hv/GHRdGop1ghx8JXSr8Fbsso1cTtyyqmtcnqGlli1iC5TehPV553k0AuPbRkaVs9sJHhklP5FDXaxWVSZiCGu7ClgWl2PosQh/AsXzd37g2d0A53ctZaOVOvRSHUepzOifCADJBj0jjCqBSAcixWiYmx7wKjRBhjITa8bnx6z+YBTMMgj8+oDFS/PIoWNu38dxuJuriXWwixteCNoG5fi4M7JOFqiGFrB0eSUPD1STHbmFM6uVShko0xQPcj//p2kSYI0dLmGyiiAqF+dIJxGaa62vY6/r6YVRyGaCczlQ5Naw2MYjrvHHuggRNjjZeu4roM6SAlZlPKRqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dao0n+Nt7XZZS116fkOQQFTWNwsfZQlMedFiP8ZLC1A=;
 b=QCSEGolT4eaffyc2qq4kaUkRvdo5U5lONDjmd4Y67zdz8FJhyGyYOqIpFPhMhRK2EZONzVks7j7SmZf1CuNyh/YCnx196EnjIAPeiKQm3rp1K4RUizvAMCcQud3k66QprjTtz2+mSJDDUDKu4nAwnnu7yDBFw9Gg/gneULZGcdvT35jrvRZGdo4T9eYzA0rofuzQeUkST6vXS63pTjNIZ04qoib7gycuNQtbVF31nMcL2h0SKFbcM9lM2LtNhJsHjzUUdk6G+PPu/cs7vHh6Il0kf85rucwZYnZ6YZSxhQ/7X93A8gLsflBGKJubS+fZCGTOXw+xWtLux5NBvDtq2g==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM0PR08MB11804.eurprd08.prod.outlook.com
 (2603:10a6:20b:747::14) by AM8PR08MB6356.eurprd08.prod.outlook.com
 (2603:10a6:20b:36b::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.113.14; Fri, 12 Jun
 2026 13:52:25 +0000
Received: from AM0PR08MB11804.eurprd08.prod.outlook.com
 ([fe80::bf46:f137:f6d2:5b3a]) by AM0PR08MB11804.eurprd08.prod.outlook.com
 ([fe80::bf46:f137:f6d2:5b3a%6]) with mapi id 15.21.0113.013; Fri, 12 Jun 2026
 13:52:15 +0000
Message-ID: <c6bcebf4-670f-48c0-ae20-686bfd6e087f@virtuozzo.com>
Date: Fri, 12 Jun 2026 15:52:14 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/4] IPC: Added two new system call mq_recvmmsg() and
 mq_sendmmsg()
To: Mathura <academic1mathura@gmail.com>
Cc: criu@lists.linux.dev, avagin@gmail.com
References: <20260612052044.8856-1-academic1mathura@gmail.com>
 <20260612052044.8856-2-academic1mathura@gmail.com>
 <d86a4657-2742-4a8f-9984-ac4bd2d79e42@virtuozzo.com>
 <CA+QNo20DfeHOVYq4XgyCaUU4-3AYxh+tDyymjCD1DLkw7zytrA@mail.gmail.com>
 <CA+QNo227VE0j0eNxDwxYQz1GReq3fXmOxgM_PJ7rX7LBDQTCow@mail.gmail.com>
Content-Language: en-US
From: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
In-Reply-To: <CA+QNo227VE0j0eNxDwxYQz1GReq3fXmOxgM_PJ7rX7LBDQTCow@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BE1P281CA0180.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:66::12) To AM0PR08MB11804.eurprd08.prod.outlook.com
 (2603:10a6:20b:747::14)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM0PR08MB11804:EE_|AM8PR08MB6356:EE_
X-MS-Office365-Filtering-Correlation-Id: de3aa19a-c7ea-41b8-a845-08dec889cfa9
X-LD-Processed: 0bc7f26d-0264-416e-a6fc-8352af79c58f,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|18002099003|22082099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	oJFUnSKW5KgyWsiDWhuQ4y8ZfaHaVQ54rdQiBWhv+VUvy5hL1yLmn2xu/6YRDN9FRMtNCfuEDilXXmiw1xJc+pqMv0RiBQjomRgxa61aFqTj99iYva/xgKuQsJMvZtrVcG8tSveyNQgl7qM6KT9SGtZJoe3LCTzFABDKZFetpBg5+WyC1kmA1WaHGpPHWHY6OQsTOPtLNM3CNFuS5O5VrWWNRkRVzx/6NBE1YXTg6YvlhcrP++qJH2p+f1piYoBc7i9E9CYrTp9DFiFJpM6KJR+FbFRBnUfD0tAVXfYQZIGdOh3GV0hHONr9O6SHwZJlwqxo4k6czTiVGmdzhCtad981g/uBneJ4KxIT29qwcQAfnNpOXNJ04P0coG5SNZf67keGoL5o+LZg+2nzKkGWaMVA+1qgzeex5Q4K8WtqT0UcjzfMZrV5anf/VHee2kzHFKZnUqvEEXh7ZWzZRBSWtn3oqlPGAEhW0+7HRYKI152lyapBXlr0P3elMFMAmxR6h+BGfheKmni1wNqfCdAdt5gZzfRSnxM/tfYCQ3BPWT+b5dw7iSrYphy7b/UBpONf/GaBtRzSpmofmdXmj9pONsNzqWTP3F3qsd/MA+WwZCKUKnTBWYXrGupSG79JMjKWLLPADMgErxrcrgqIOnfyNylqJYML4qOWy6GMwQS4j1mdRl8bTky8BfrG+SMN6Bdc
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM0PR08MB11804.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(18002099003)(22082099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K0JORFRqZjE5QWtCZHVBM0RNNE5TaDZUYVhyaXEzbms4L1ZrSSt1K2JvdEM0?=
 =?utf-8?B?RVF5b3VLQkpCMVZZYXBlZE9qSFNQTklYWXovV3YyMmZUQzVOWU95Q1I3eEdy?=
 =?utf-8?B?KzFVMzBBV2tlUkM1MGRlOUZ4TlA5VGwvUlVuL012TGttRDR1SDhVTE9wK0ZJ?=
 =?utf-8?B?UGpVUlpjWlVPaENxaE5rak1UcC9wVGNsWFdBLzVudGNtK2lKUTdkMU1nOHZB?=
 =?utf-8?B?WGo0QXN4WGhvU0IzU204TmlCVnJ4QlVQa0xVN2FXak1vaTFJenV0WWF4N1Bt?=
 =?utf-8?B?ME5ldkUrT1VHY0pybXFPYzExOWs1NElXaTgyWlQ0WXcrUlpxbm9oay9CVjlm?=
 =?utf-8?B?OHJNY0cxbmZHT0FFakg5cUtSYzliYzl1L21VZ0sveWxCbXF0NGw4Znp3MXZD?=
 =?utf-8?B?V3BjNFhIVDdZLy9QL2o2cDNHV0ovZUplMTdFV1NpZUsxNEtiR1k0OEppOHcy?=
 =?utf-8?B?N2NqQ01QRzlaMDB6Zlo4T2d6aGRFc0M3NUMzM0lzVHhhRkxadmgyQWJkUzk5?=
 =?utf-8?B?SytIVU1lWkNzci9CVjREVGFNNFBibVBpTElBQWNlQWU4V0NEUmZVYUR0aWky?=
 =?utf-8?B?S3BsRU9rYnlaS0VJN0JHUXl3RGhPOVFBaUlVbDFZbDllVnN1MndzNzlsYU9S?=
 =?utf-8?B?eVYyUy9RQVlaRFE1ZDliU0JqUXlSTndKcnBUbGNTb1g1dWxCQlRHQXkveExB?=
 =?utf-8?B?WjZjNjYrbGV6dkpBVnV1dnkrNU0vRUo4WXlYQ0JhbmE3a3pLNEU5cnI2ZGFx?=
 =?utf-8?B?SHVXWFB3VHlob0wxRWtvYTMxRElxT1o2N1J1eDZsS1dXOFE5UHhDYnFmYlI1?=
 =?utf-8?B?SlBxYS9qZHk1MWxFR2NEa0ZaczNGb0VrbXU0bVRCUlR1RzVTcTZHZEhmR1kr?=
 =?utf-8?B?aGJ2NVdEcGN4T1FLQUtPN1A2anc4SHdSeWFGaXFUME1oMVltdFFwRmdNc2pI?=
 =?utf-8?B?YjNBUVc2ZUFPaUs4K0dHNGxUWjVaYlBTNUpiVDlvOXIyd3ZYTEJRTGF3U2tS?=
 =?utf-8?B?M25FRytyU0VRcE1INENrSEZoemhwVjllSFhuS2V5YXlMNm0vZ3hCSjVuSEta?=
 =?utf-8?B?bUNLQWRxWnJhVDVJNnVWS1d2SER5Wm5pMEZFYzNKdXNxSFo0WUZGWHpOaDRC?=
 =?utf-8?B?MXJybHlvYzZTQlQ3Tk93VzdBMUZGK3VnNjlvTzlzdEVTUDBib2psQjZ5T0hC?=
 =?utf-8?B?dHQ4VWNJMlB2ZlF2TmJ2ZXhnbGcxNGc3Q2V4L0l4Y3Fkd3BkSVBlNnNuYmFE?=
 =?utf-8?B?TWdLbFhaSUhDNjUwWnVZZ1dIK3dzLzM2T2J5VXlGSnNRV0lFR25uRjdna3FX?=
 =?utf-8?B?OGZ2bmQxb01NK2lUVG5kOUg3S2NoYzNxa3Z5dFpWeVdQU0pkY0lLL0FQTnBS?=
 =?utf-8?B?NjRWWkU4QTZZbjVDTSt4UUJUdHFzTnM2OGhnY3pnUlc2dzRhZkJWQ3VMRmI0?=
 =?utf-8?B?dTIreit6dzBYTFpCVWpWZjhHb0wwQXlhUkR6cEEvQjljNnNpVzNYaWQyb05O?=
 =?utf-8?B?R09naEZIQ2V6YVhzZ1FxVUw2UjZ3MGJ6K0w2TTJ3THlrTXprbVBVNU9sRW5i?=
 =?utf-8?B?RzJXV091STlxVVlvWkQzL0w0LzQ2NGI5ZkFOd2ZNNU1aajBxMHk0d09nSzdn?=
 =?utf-8?B?STZFRnhIdDNJTjQyTW94c0FURzJuS2orMzZXMUZkM3ZROEptKzZvZHdjVno3?=
 =?utf-8?B?VjR3WnlsYU9nUmEzaC83R0d2UHBGSHF2bStCRzJ1K1pKRDZwT2lHNFphV3FZ?=
 =?utf-8?B?Qkx2MTIzOWJKSENoUzFpVktrbHp0WkM2SGxXOWMrd2xwQy9vclFVN21pVVpo?=
 =?utf-8?B?SFBxTkpva2NIemV3TnZqa2huK2xtL015VmNnU1ZsbUt2YzZLbVpzczV0NXEw?=
 =?utf-8?B?bWxSWlIzSEQ1Rmw3eGRUVlUrYThITEpweE9FZi9HR1M1eGFOYTd4UVpka2xW?=
 =?utf-8?B?ZlJBeVV3QzJVU3dVVHZYQ0QyajdMRzdoSlRxekNTQlZwK2tLNHZyZStjNXhq?=
 =?utf-8?B?QlU0Ym5hSytGcFVBc1J2dFMva1Q2Rk5pVGZaYnY3R1luS0lVbktCdHh1TEpY?=
 =?utf-8?B?MGhZSURmaTZOZGhoVytQVUlENStVVEUwaDl0Y2N4cUF4eXppdjZNSXBqMW50?=
 =?utf-8?B?T015SHBTSy9wMUZCeHlxS1A1anZNQzROalN2OTlWOTNpMmN6OG41ZVB5TDFR?=
 =?utf-8?B?YVNpT256NWxnZTI3V0hJN1pYamN2d29vNjJxbVNUZ2cvdWprK0wwUVpxajlP?=
 =?utf-8?B?dUxsVHkrakFlMVRKa0xhSldSWGlVTTZobkJkczV4cXV1WXdVc3JPbzlhMThK?=
 =?utf-8?B?OTNjZDdXWWhnOUtGYnh4NlNEc2RIOHk5eEZ3Y0FTZjZBZWdXeHBIWDAzZ0Z3?=
 =?utf-8?Q?eBXNvRScu7PfKKMLAGmDv6dgUNHK9wz+Xngkyc3lobZLh?=
X-MS-Exchange-AntiSpam-MessageData-1: hhksFKMoMxrBE8nGTe7CSfqPLr/Xu+Qikh0=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de3aa19a-c7ea-41b8-a845-08dec889cfa9
X-MS-Exchange-CrossTenant-AuthSource: AM0PR08MB11804.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Jun 2026 13:52:15.3922
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q7bTDtpB2G1JEp0iATn3DEdYE+DNYQNzgr+k8CwEDMUVOFGweF9eHzXIak0LmCdRz/jqTV5lQR1ackvJUJSp1XePgegOsRqPz3AHnwAolwM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR08MB6356



On 6/12/26 14:35, Mathura wrote:
> Hi,
> 
> I am resending this due to a mail server error.

Sorry, I accidentally replied with html and broke the formating.

> 
> I never tested in compat mode. I will do and look at all the points
> mentioned above.
> I will insist you to please do a complete review and kindly tell me if
> any more such or any architecture specific issue exists.
> 
> Regarding optimization on target retrieval from tree, can you provide
> any suggestion how we can minimize complete traversal required for
> each time. if we maintain state how we know the current cache or
> stored efficient node belongs to which system calls from userspace if
> we assume many concurrent processes calling it.

My idea was to basically just have `struct rb_node **last = NULL;`
in do_mq_recvmmsg() and pass it down to mq_peek_index(), so that we can
start the walk from last instead of rb_last, just doing `node = rb_prev(last)`
instead of full tree walk. You should set node back to last after that.
Only thing we should be careful about is that info->msg_tree
should be sufficiently locked to avoid removal of last from the tree.

> 
> Thanks,
> Mathura

-- 
Best regards, Pavel Tikhomirov
Senior Software Developer, Virtuozzo.

