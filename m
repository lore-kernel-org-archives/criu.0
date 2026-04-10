Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011006.outbound.protection.outlook.com [40.107.208.6])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDD83D47CC
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 14:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=40.107.208.6
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775832327; cv=fail; b=AiW42FfPbVjGpfZ+bnLehsUWno1zgdLxV9LURW03VT05enai0y49NZMZmaGyQv4yZ2AZ/nd1zoxpsSWisdNXR3hE3bAni2yfzcohbbLgMFxYU2Ecf+U1q9t+I881+tsRcmElgTUQgOKHP+lWu/q8dORNMrqeWzKZuhqijIoxXG4=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775832327; c=relaxed/simple;
	bh=I+oKsRtvGBCii5ZOgyP856I8cS371jUgXYVdOtpshp0=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:Content-Type; b=MrcbnJ3V3gOqqJP7KYu76vFLpfpxr7m1SWXdnBhnHOojHa+u2UGpRg+T9nqHL2bQq2GPoz1WNh+FPp3IAbw7ukhpJEl+3atQFkOpKGpkKSCp5OdJsNk/DJXZh/lyk6aMcy2u0pdodCqUrRBF97tL/SxmOC59DVeuvLCWQiZIBHs=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; spf=fail smtp.mailfrom=amd.com; dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b=rjsNrrMD; arc=fail smtp.client-ip=40.107.208.6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amd.com header.i=@amd.com header.b="rjsNrrMD"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oEXrloBLfEHw9HOkFcB2wrR44Iz55wbihcNDQcTiHfvIPwhUfadlVpsPS8atbTfTQUks9jfPmLnnAZBhTU2Gj9yPeDtvWWtRWbrx1tiocGODvE7BxNfpegHpfuXsJn3oxfaxuFwfaaCm0wr0o3ZdMso0G76j6nY8L5SNcewKmJKw1XMxYqaoeeZ0T6ABzWF93j1ynZZM45VoibOJc1X7GsMottJkzNbNj2oBl9elBfR2VG6Q9zC0wfwZk1GOkwQxQiBKZVKKaUKOML18MhS2U7jBnjD05vIJDyqwUFVxYih5bs5dWe8l7DBp88Xq3d0lMvScghzUb/g6vB+SiM57dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2WJH4Ef19IxSGOap+sOOf2GtcnlCqUC8ZyjDlnHepZU=;
 b=R2Jx/kiwUxr/txHBnMstpBeytz62gkpGRSqhESMJX/xb8PwHuUsecdB99fHAWeyCCsSNGgVjPSLrAmdumaGRC4jT+yeo39lHic8hUAcq0UVwZeNFYGtkQ0gXAWCKXBYfyQCXiOA33M+WthPn4tRREyk1D6CCq7KtLQlyVWjSYdEJAwbQPcqb69m3nEFYdROJAxqDSgbkWvhmuRTLzNeG06O673DuaLkGKu3KaPb8zybpCoo+ht/+EoJd+6X/PAmMue2V1rZb4afQHjqM9RgY2Z2pPSYI4+T40+rHwx4Nmnan37yCMeg/jDzuPlajgYCVuWB578eQR6ZQLEo+U9fqbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2WJH4Ef19IxSGOap+sOOf2GtcnlCqUC8ZyjDlnHepZU=;
 b=rjsNrrMDazxR/HGEGoSrhv+FQSvaVxrKwS0qNthmTP+hcjFhMu0Kv0Xcm6D3jLXDn8cSZ0kvyhy7HZYtGOj8HowsvIgm1aEZXLBYTeuWrt3yfGOw8/MSSeN67J+ik2y2Be+RlpyWk/w25c3TB99wXTXv6XIixT5AFfX8kIa8Ewk=
Received: from BN1PR13CA0013.namprd13.prod.outlook.com (2603:10b6:408:e2::18)
 by DSSPR12MB999238.namprd12.prod.outlook.com (2603:10b6:8:374::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9769.20; Fri, 10 Apr
 2026 14:45:24 +0000
Received: from BN2PEPF00004FBF.namprd04.prod.outlook.com
 (2603:10b6:408:e2:cafe::a8) by BN1PR13CA0013.outlook.office365.com
 (2603:10b6:408:e2::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.20.9769.44 via Frontend Transport; Fri,
 10 Apr 2026 14:45:24 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 165.204.84.17)
 smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF00004FBF.mail.protection.outlook.com (10.167.243.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.9769.17 via Frontend Transport; Fri, 10 Apr 2026 14:45:24 +0000
Received: from fdavid-dev.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 10 Apr
 2026 09:45:23 -0500
From: David Francis <David.Francis@amd.com>
To: <criu@lists.linux.dev>
CC: <tvrtko.ursulin@igalia.com>, David Francis <David.Francis@amd.com>
Subject: [PATCH 0/3] Patches to allow amdgpu restore without kfd file.
Date: Fri, 10 Apr 2026 10:45:06 -0400
Message-ID: <20260410144509.738903-1-David.Francis@amd.com>
X-Mailer: git-send-email 2.34.1
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF00004FBF:EE_|DSSPR12MB999238:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c86f2a6-a775-4018-751f-08de970fccae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|1800799024|36860700016|56012099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	I4OOByw+psIP5SuN+oxxKOKK97wTwbjf41GUs/BLfvg1GUz8Zx96RNMPCcTyCwUSnMDoZWG84/XlqxYIOIuvYSLopnAEtraRBv26OZeqErEkGijfRXxq+eJoIsNXnJnnw64t460iHMM2wFAieqx+7Eh6ETVxEItTP4eX6NtOLNiJAITUr4QqMWSS7QXhhUYHeWEvt0vQLTfrDPqb3W9GBcXFjsQTJYGvbKfYbsSY8ar8EsNb6HwJGNiMJw8BUcnMhTW/dZNEl6eeHUkNJO/3yyLT28bSPfrEVctmIweR8iUPprVIKg+VrE6y996S3rghUW7Aqq5Yn/kRgA3ja2NK4muwl2WfvmoEEVniZccko/LP5K/3haaZir8PxA+ed6+mR0w5AYIkmLKrp9VQVqdkSWjYVttRNXKAaGbzvtLG2nZMnzXCpTvsDUSi2MTn9tI4LaNJhX75dkNBT9AdV4Eq7Y3/MTJn8QtkfZbyCOfT/Ggo4efW5bPh4G1WDdjiAdvo/JfqsgtIGWyvmv5RW7XD08AgiG9L7J9fMEBmN08zlz+GXpcijIZkIWBhW2iV3zN0YCtOY6I5AwkOm0BhcNNds8B+0jbKzMYh59rO7HfsL9UBHybCpDU+H/8zvrhnx2N4GdjYBI7SJvbeglYhzbxCs3LiABglfWNjEFXik/EL1Td1BIp3JESufvtEUCgdVPy/6e7qBi/V6kwemREOdIcjWiSRTq+piqGKwa0EhIbI6OI6ucvqO86L75rWc/ILJ/ezdjgnlzgVxMkaLxlEYEphcQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(56012099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sL9i3e96oMo5C+w/DRLNVg9WtzPAOv46627t2ueS2dZEprjmm4GNyH42zh8/Z4vnAt6KqS3lJ2C6ys6IGSzEagFN8sn5FFJdpa+I5JWJgqyE+aFmom/iosRcYa6wcMzKQe3tFijk415rYHSkW9r4XdASpdYTmKSaHLffbE/thH46PFBSRGIDOXLNN2PN0eSuBKwL4/m7H6OIJFF8xmtpnFOYKVmeRmSphstcIIPQ2F1dGdGj5bRWkAfaV0ii2YMLsZC2lbXEFI4h+djA+WGI2uXfC8NgIa9mF7+SxyFOXCXn9CVsbjlDXQFyHDJjq2agNeTisQ4t/v5XWgWPYKIAq2Qusp6i1p8pQSvSUjf4SBFLrmM63NLm1EmJJzzRq2iASIg1QKouYF+zd8OfgkqxbrG7uLDQkjEG0mJSkS/vF5Lm4fP/DJnUKutCV7keBwVx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Apr 2026 14:45:24.7041
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c86f2a6-a775-4018-751f-08de970fccae
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF00004FBF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSSPR12MB999238

These patches allow processes that have renderD device files open
but not kfd device files to dump / restore.

Mostly a proof-of-concept / baseline for future work since there's
currently no way for such a process to dump / restore its queues.

David Francis (3):
  plugin/amdgpu: Add plugin to inventory even if there are no vmas
  plugin/amdgpu: Add topology dump file
  plugins/amdgpu: Make next_fd without kfd

 plugins/amdgpu/amdgpu_plugin.c      | 113 ++++++++++++++++++++++++++--
 plugins/amdgpu/amdgpu_plugin_drm.c  |  64 ++++++++++++++--
 plugins/amdgpu/amdgpu_plugin_util.h |   9 +++
 plugins/amdgpu/criu-amdgpu.proto    |   5 ++
 4 files changed, 180 insertions(+), 11 deletions(-)

-- 
2.34.1

