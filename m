Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021079.outbound.protection.outlook.com [52.101.65.79])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EDF364E95
	for <criu@lists.linux.dev>; Tue,  3 Mar 2026 17:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=52.101.65.79
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772559236; cv=fail; b=GioKla3J84LzG7A4SbH2QOWbd0g/NnyQkRJxUSiOdrpe6isEJsHjkBeuxVgp2Qr/4ysbHCpQMxzXETE6H/ap51OL9xwgbTBRUXH19oIxWLQlmPzIyuybZZdi3lUi5WqccJ2MaMJeYVhhD/VtJ/LFtX1Z6E9SSE3BHM04DuEkpyk=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772559236; c=relaxed/simple;
	bh=Vrbu4qPJAKVxjKzGxEVAcuJbINmrNwmLQ2sJmPLBezg=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=IcQRAc1PXHgLA3qX5SUPn+QqrzivAy+3t+NoD/W7+zzRT1M/Dwm9DfpFT5dlzBo5YWAHFSCJCwFDeQA+WytliKU9iXXMcKgjc8ZHAmZeE0IOPRk9XlhPjreJbBsSqM+J05iq0lS08fDNu7N+Rq9hg4KCwqnwpZFvJMmpKCfCr4Q=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com; spf=pass smtp.mailfrom=virtuozzo.com; dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.b=Adgye3hP; arc=fail smtp.client-ip=52.101.65.79
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.b="Adgye3hP"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vICPhJ8EciaY58SrN+D6e7+hOh5ZN/NTmJSJg59oKo5hwntiABRJGsNhYes5cvy48HSFhBAKJtVXIBbnwdRLvFM/rZcV6u6OAj8Gj36jFWgOvG1v84S0n56OtlZXQagEUs5rVmPMc1o+fkd+G8Dednv7MwrNs6wRUB1dJLBv+71iEfoRVftbocUIdmgWeXnSO4DQz0wAMYTUIknqLm5YiBDa7MKRFCjFZx4AEbC72WouMyZar3BTz7kb1IVClSWVExqpd2FRfQSKTTizZd0SX9mlDXSxzNNpfQy/FoaRvO+HqH03OlZviuQxPSSImxuPo6YwoT6hqjJKaWAPLSsJ8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xyKe+PG0f0wYh2p9kSYaN44esOIvC0oWnHEKdLmrSt8=;
 b=W93GUihlwRZrlGNS06P991VAg9s0s1yuGU+yv26DBIURcMUQ7QYzyOLwxz30+8njuaG/Tg44KLTiz2ptmAHu3O+RKw6PMGmjrL7s6M55cUk+I90SbTDcvCp/OUU1wm0rGusOM9Y/0os78NHyx+Sz/wc4H/yaFB1pMsvqOhKW7nOvkFnzWkmC/2CIhG06jsLEqEPlEiiVeGJ+cWwI8veJJ8+jGKq5IppZI2CULd+vDfDyv71rvuwy9lZCfdpuaE8sPFQMx/WwDxOd8OuyuEm3f6HkYtLW56lpnTjkj8zukLnqWF8exhfGADIloJN1+2JAE3hPtPrYi3LP7MdVmVUTCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xyKe+PG0f0wYh2p9kSYaN44esOIvC0oWnHEKdLmrSt8=;
 b=Adgye3hPxvt+aPtMpHvmp7jANRnEb+XLU/eVZlOcVxhlyIV7zTVY81n2QAkL1bMbhRByjIJK7gixBBMaPzRkOVD7tJoYVaaVIbRtfG/gqa6rEGrxJaEWEZ/OHcQYlT1X91YPmlOqFXzLpOz1GWtsc5OGJlkWYA2p4G59Db6e1bMxBzjHA0z24Wdkzqc0XAG/4CSUJ0JQZnciNnjcjkzvF5d+yX8wjIyCy7nnm6hzRCRWv6kNwKCI8Z8wyROmWCZ7HygyFS0g6KMJoQsAtwd0r/mIAu95ZKUS19HdSYcF9ytB3PmGMsmVL1ShnPhBrtL4PB1CsBh9ZRk/r6wBt7gCeQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from DU0PR08MB9003.eurprd08.prod.outlook.com (2603:10a6:10:471::13)
 by AS4PR08MB7530.eurprd08.prod.outlook.com (2603:10a6:20b:4f9::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9678.17; Tue, 3 Mar
 2026 17:33:51 +0000
Received: from DU0PR08MB9003.eurprd08.prod.outlook.com
 ([fe80::3470:51d7:36e4:36d2]) by DU0PR08MB9003.eurprd08.prod.outlook.com
 ([fe80::3470:51d7:36e4:36d2%4]) with mapi id 15.20.9654.022; Tue, 3 Mar 2026
 17:33:51 +0000
Message-ID: <b53f306a-2f9b-4a24-87aa-e07bea576866@virtuozzo.com>
Date: Tue, 3 Mar 2026 18:33:41 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: GSoC 2026: Interest in Files on Detach mounts project
To: Boluwatife Honour <boluwatifehonour@gmail.com>
Cc: criu@lists.linux.dev
References: <CAKko4919YMbnGE5e9VFE1twV577pc2RzyDDh+6wvGkGWWAHSTg@mail.gmail.com>
Content-Language: en-US
From: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
In-Reply-To: <CAKko4919YMbnGE5e9VFE1twV577pc2RzyDDh+6wvGkGWWAHSTg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BE1P281CA0175.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:66::8) To DU0PR08MB9003.eurprd08.prod.outlook.com
 (2603:10a6:10:471::13)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU0PR08MB9003:EE_|AS4PR08MB7530:EE_
X-MS-Office365-Filtering-Correlation-Id: 876e3917-2e61-4e2c-c4a3-08de794b08e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|10070799003;
X-Microsoft-Antispam-Message-Info:
	s8oSwkFpu9IQXVJhPa0VRx6EsxLjLGkykN8cZ06dbR1tmCAUuBz4AsCHqfRxOSUdksEM/4Twc/yBgFLxjroASgcrD77BL+nVgYZJVACHEobWCAXapbESf6Jn9cW2vl22qCDZj/8BnWup42Od9vVaRMBAaU3P59OS5iBW0ngxeLDHKJuGJ9NgQC3LXpCBjk19oLuBLGX8B8+oQps2UVY0choUa1io0FqgnGJqG4Le1KM8vZPUv1YWOwwQPOaA3GANT0PaW7AU7eKJvqzjT837x9HLCM45DA40i+lUwYXb/Q7rTQBDtPvb81P1dJivR+MOmM2vF5r1RZ5YfE2/n1fCOm4lLdRRVmw8x6ooXwQZK4AqKBp11ngfxcEuVCzSM5xWB4kMJUzjFRCtvm7f8IcR0Rq2TbuODFMaCyBaZIB68jLNkD7E7Gh5X1yci1vQYUV65srsMfGBsakRSWqjjDhEFzjM+WCWkhOSYcRItg9BSYo6KYK92V1MwjKu60l+vrbA8YrcyhIPxr1viBpV2cOo+e8GkqtiVaIzYQoQVVvTkJOh9abrTHCJXNy42EmBK1zDYZ/WKDKCIJnwMgeIVyWVdBc8QZ6iv2ZdhSFbFXPO6Yo34WU86hs/Pe7T7/fZXTl+PPQRswVpCF590gLmqz/XcyRXVkoCBMSYJJbhW5nAYfrcGoEmukPpaCnGJ7XBSnOz
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DU0PR08MB9003.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(10070799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K1pNMTFFNWQ2M2RjNGl1Y2hFUTFRWFU1enZ3dVJ5UThhL3FlRmtuZjFVSmNs?=
 =?utf-8?B?SjNDNlpVazlKTE5QRFl5NUFNcDVtT0Q1dm5LOThJUVJ2VjFYckwya2dxWmNV?=
 =?utf-8?B?ay9uNXpXVjk4ZWFmaDU2M1lLRkV3WXgwZkRVcU40N1pIVHVPT1dnbzZVdXVp?=
 =?utf-8?B?SExvOWRxUWFWc05Bc3V1Z2o5RkplbU9HTk8vdWljd3N1OXRVNVFOQ291UGc1?=
 =?utf-8?B?VEtwMGk1OWpwT0VUZHZQQU05Q2R2UlBzWEVaMDErLzJYd3JnbmY2dDBoRERk?=
 =?utf-8?B?Qzc1RDZQUWxyOTJSWm8xWDN3bkxiWUV0YzVXK2dLN1AxWStYQXpOdTdyYzBi?=
 =?utf-8?B?Nk9LUFl0QnhuWkVvd1ZjVkdZZzBlR1Jzd052elE3YmcxditWMDh6akdvclZE?=
 =?utf-8?B?THZ5RWp1VzFxVndNN1g3KzdnTHNtT0R5akRCczNmSU9WMFJWa1lQY3h4R05n?=
 =?utf-8?B?NjJmSDJmczlLUlJhYUJBUWJUMTh5Mm9Zc2E3R3oxeU82eXFZTGY5VmEvSS9L?=
 =?utf-8?B?enNXVUZZUTR2K2lSbGhaSzNzUm9LblU2R2pBVGtJajlDdGNVSUhRUGQ0U1Yr?=
 =?utf-8?B?SUZqNUtJSWNkeXV1UTI1KzBOU1NaK25WT291Y2E3c2kwZENQQjhYTkpHT1Rj?=
 =?utf-8?B?Y3hvd09rUE5EQXVOZ2ZTRnVBVkZZWUR0czhTVE4vQUlrbnozMkV2cjFSVita?=
 =?utf-8?B?V1JkSXI2Vjhwb1puazkrYUlGTlN5a0ptYnFBZWhtRXpQNkdZMHBrSnpobXgz?=
 =?utf-8?B?aUcxMnl2dFNBeXBRUTVwZ0xQbEtERGsvQ0IzT1FHUWFrKzF1Nk5oUkhYSll4?=
 =?utf-8?B?cUd2M1pJVHdVQnhLMXJOaUQ5VlhoTm9tQWlNSnJHNC9yNVkrdlo1eU1jczB3?=
 =?utf-8?B?T0NMQndKSnRqdXArRHFMSWhxbmo4Qk56VXIzMEFwQ1NqV0ppMXlHVmhZejhY?=
 =?utf-8?B?NEg2dVpyTkdjV0JIMzlPYnlIb0h4aHREbDRVVnRPZFQ2eDN4Qmc1WHJ1ZXhF?=
 =?utf-8?B?bFJJTFIyb1VpSlZwUGpESUE0cUNiOENUc1BnWnFtUE0xNnJraHowOEFldmFs?=
 =?utf-8?B?QkF2blpWR0FuSVdmUlBXV3o1eWlUSmZ6ZHNOUTdnUXF3a2NZV1ZNZTRLQ1BT?=
 =?utf-8?B?RDlnVXZ1c3R3ejhFOUlxUGVxVjJCaU5CbEVuV3pMQmI0TFpZTFk2bWRtZGdv?=
 =?utf-8?B?TkJqQjFpQkpSK3ZWMFdjb2pVVWxPbVFkMTUxNytyZ0dhUVJwTVJ3RGdXWE1W?=
 =?utf-8?B?NUE3Q3NHeUt4b0xMcE16RHlrZTA0QXNkeW5oV0Zpd1g4Q29NY3d3NGxRTDBV?=
 =?utf-8?B?TEVKSitnVTFYU0ZReCsxY3cxTitZSHR4aFA0cEYxRFEzaDYrZGs3b0xONURh?=
 =?utf-8?B?WVk1SXUrNDAzTS83ZEYxMmh6QnU1aWxrMkUyTnBMZ1ZpQmxHVEZwdnlFMkxB?=
 =?utf-8?B?VUxaVVkwRjFLYzBSOGoyeDluM2dJWC9BRlZUS0l5QThNOGpBc1dCOGV5RnpZ?=
 =?utf-8?B?NWFTeEN5cG8wTnFXaHZrMFVrR1hpSHhFcDdJODNhWkZOYUVvZUFNc0NNZzZV?=
 =?utf-8?B?SERqMjJLenY1a3hkRk5SRVZabWNveng5M2pZK0xMME9xQWxyT2NKVVU1Nm9B?=
 =?utf-8?B?bGcvUkJGNjZYK2J5bVJVWlZVdXcwN3dqRUhyeFZMS3RZQ3BNZzhvZzFWSWht?=
 =?utf-8?B?cG5iNnNsa1pXNWg1RG5oQlNmb3ZMNE9YU0RVdEJtYXIydDR3RFhiLzFER0c0?=
 =?utf-8?B?aGh3TVppU05rRnAwa05peFZGbWVSV2hJR1BQbGdGaElNNDdmQm14b25VeCs4?=
 =?utf-8?B?RS9icHA2V2JTR2ZSQStnc2Ztb3g2VEtpYTR4b0NzbjlMNjNHVndGOUdVTkUr?=
 =?utf-8?B?ZU03SG1vTFBPRWtJY2FRcVlEbTVLN1lqNElmc20zVk1hSElrNmJHd3RGQ1Bl?=
 =?utf-8?B?ZUVBem1Fc2xqdHM3V1NtTENwb1BkalFvamR6V05tWnRaN3BSQWdHMHFwaTZG?=
 =?utf-8?B?aXp2ekh2ZFlRVWFuQWhlcmNCU0djcFYvOEMxNk02RHBPQm4rSFFTTnpoeFlF?=
 =?utf-8?B?RnVkTllUcDN2VXpXMnNWaWtIZ2pKRGNSWFdqbFVoVjlIUVh3Rk1lY0NJY0I5?=
 =?utf-8?B?bFhhY1FxTXByRWhKejAvUlZ1dDFxcC9aSCt3YmNnb053QVIwTnEyb0lWMFhT?=
 =?utf-8?B?elJoTUcwK01EZnl2Y1BBWi94NkNLcWQxa1dzckdhZWJ6ZmlHMVdrWmMvaUVI?=
 =?utf-8?B?Z1drbSt5UUthK09VU1pkQll4bVNTY1lmVkNpY1VmOXlrN0NISHpEYjdocjlI?=
 =?utf-8?B?b1FBYmV0NjF4NXR0VHFPZyttVzVEaFR4blZMN0haSUJML1hzNGhqSHVPL0NE?=
 =?utf-8?Q?9/Qs3RGPEEVIMZkUG2tooTKjW2rALfHYfGYg5ZfTjwmvz?=
X-MS-Exchange-AntiSpam-MessageData-1: Rqlfw7dDOAzIpC5LvFLZKPPnsmxLvg7tVHY=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 876e3917-2e61-4e2c-c4a3-08de794b08e4
X-MS-Exchange-CrossTenant-AuthSource: DU0PR08MB9003.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Mar 2026 17:33:51.3207
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7miNvcV1+ngDBCH1I6TCD+c3FvnUwmGv+eXVea0UzEor2qJEfVpWjfGqTdwynqYbGodk9hdpqwqIC5UZJiZGauX2BHOCcwb5Rj8aBiCeNsE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR08MB7530

Hello Boluwatife,

This project is in done stage already.

Sorry, it was removed from "Google Summer of Code Ideas" page only yesterday, that might've lead to confusion.

Please consider other project ideas at https://criu.org/index.php?title=Google_Summer_of_Code_Ideas.

Pavel.

On 3/3/26 18:19, Boluwatife Honour wrote:
> *  * 	
> 
> 
>       This is the first email you've received from this external sender.
> 
> Do not click links or open attachments unless it is an email you expected to receive.
> 
> Hi Pavel,
> 
> 
> My name is Boluwatife and I am interested in applying for the "Files on detached mounts" GSoC 2026 project with CRIU. I have spent the past few days setting up the development environment on Ubuntu 24.04, successfully built CRIU v4.2 from source on the criu-dev branch, and performed my first checkpoint/restore of a basic process.
> 
> I have been reading through the project idea and studying the proposed solution involving fstat for major/minor resolution, name_to_handle_at to get filesystem handles, and open_by_handle_at to reopen files on an available mount from the same superblock. I have also started reading through criu/files-reg.c and criu/mount.c to understand how file descriptors and mounts are currently handled.
> 
> I have a background in C and Linux systems programming which I believe is directly relevant to this project. Before I start drafting my proposal I have a few questions:
> 
> 1. Is this project still available for GSoC 2026?
> 
> 2. Are there existing issues or prior attempts in the repo I should study before proposing my implementation approach?
> 
> 3. How should I handle the known btrfs major/minor issue in my proposal — is that considered in scope or explicitly out of scope for the GSoC deliverable?
> 
> 4. Would you be open to reviewing a draft proposal before the March 31st deadline?
> 
> 
> Thank you for your time.
> 
> Ojo Boluwatife Fiyinfoluwa
> 
> GitHub <https://github.com/fiyinfoluwa001>
> 
> 

-- 
Best regards, Pavel Tikhomirov
Senior Software Developer, Virtuozzo.

