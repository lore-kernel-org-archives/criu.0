Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4943BB9F1
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223175; cv=none; b=r/5cemTOr9bEg/s08iyB0lM3qTL/orkbSegnycSaJLAefhx1NHNF/WuzL4o7eXgYP934vXXnyfLnS2dZjY1kFcCoS01qg/KDi57VAqcoGVDtDTC6K3ifemGfzUs0/YZw7pSJpvGHFwYXMTXx2bTNeZtfA/hHCjQi8fGkHenvI3I=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223175; c=relaxed/simple;
	bh=XOfGa9feltvDMEYoyAdVbouVj/K7YUJrmMEkTSYjsHg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VXkm9nQ+clP/uI/rO8nFPdXQaDn1H+ODaUbW/5+mQND0ExjybAUWvwvahcAB7As9B8qkr/jMEFtdQKuXzfZ85LMGxCdDK6W0gQMiimMBXw9DyYiy8354SZxnNN35veVuIK3+wMMK+xPGQxdYCjsy0B8kpueHgrMgxIvP3pULZmY=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=nsu+NJoE; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="nsu+NJoE"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=gKI0pQ1VmAwPkJx+m4R9u5p3kptxrOGT+q3hOmJso6s=; b=nsu+NJoEWAfh3ngdcVJcbLIkw4
	vS8xd1SPrkP/Ftum0ADtZMC+q1pm/bNbykK1ZIU1yDqizFJAcfwUWAngJ0Nd04Ocx4Phk4KrRzSbY
	HJF0SxOd2CE6Bq/I6YrH0KQEEu4kYokGW9oghArhPQ2aMLhtixlSq8+VSFVkH7DTuTMUhzWP0mvXU
	c/UBMTw9/GamaLET23XI7LchbkLD5CqDZsUuLZ9QPZ3aQyc68LdoFHHD9cjMzL9KdnbkPCg5QMbQ9
	3dipC8bGoVtCrYoB/2nBQBIgWMTpl/uBXPWRZ75RK/OcggNnw1bc7c1jMexI7rsjLSFDSnPaITCpb
	+Ek6wncA==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLd-00DPtw-1R; Wed, 11 Mar 2026 10:59:25 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 01/25] plugins/amgdpu: Fix one error message
Date: Wed, 11 Mar 2026 09:58:50 +0000
Message-ID: <20260311095914.69184-2-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20260311095914.69184-1-tvrtko.ursulin@igalia.com>
References: <20260311095914.69184-1-tvrtko.ursulin@igalia.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Instead of logging a zero failure code lets log the actual GPU id which
was not found.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin_drm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plugin_drm.c
index 3520bca7a317..e2fe4bd8a823 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.c
+++ b/plugins/amdgpu/amdgpu_plugin_drm.c
@@ -416,7 +416,7 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, struct stat *drm)
 	/* Get the GPU_ID of the DRM device */
 	rd->gpu_id = maps_get_dest_gpu(&checkpoint_maps, tp_node->gpu_id);
 	if (!rd->gpu_id) {
-		pr_err("Failed to find valid gpu_id for the device = %d\n", rd->gpu_id);
+		pr_err("Failed to find valid gpu_id for the device = %d\n", tp_node->gpu_id);
 		return -ENODEV;
 	}
 
-- 
2.52.0

