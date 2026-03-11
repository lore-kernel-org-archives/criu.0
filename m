Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2913BC663
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223175; cv=none; b=R0wJawbVu6m/MBMv6Ieif3ZF6rGJ0MHTeSiioQKNcRnha6y9El6b+smvJsyY5X85SJZck6w3Vu9aDYF0UsBxKZWOOG+z2EhdYS15KeYgykb4LLgTh8aOA2dM2d3sQ3ZDnNxq3yW811y77PfgqFlvymFdauFQt/qPYzr9kt+YmNY=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223175; c=relaxed/simple;
	bh=Xa2iaeQ5XSAzxbiiIkmhV02o3uW4w7RyL5kd3U4gpSI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=kJDveqeIT7+Xe/S+tTuAqCnztEGNWDStdLHtYnW6fJXwaoZSYg189tNPvNnySH59IEwgNhcxekMhbJzkdzInS2xs+jPhx7Yy8m4E3pJFVmQ46jdxDSVbP86puivZwYoFapM4+4kL4QTz6zxiEm9ulEmZ00bYROLkYpK9scUMppo=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=MjzqOoJJ; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="MjzqOoJJ"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=OUP/Q1+o1rOnt2MfPG0DUTzzHbpSS9KMSq2QBUwHKuQ=; b=MjzqOoJJCmBEuplkFPQv3fApGJ
	l8Sl3DNe/Xqu5smX9ISRfbHUZjgDrmlGJUzdncIfU+pk1qabz4/QtXJ593gxJ0McIiPn/yfSu+c/7
	lQKzN+6hfereN62Z0e9QoHN8NkYKmTACbazy0KE9K0IjtHpwkZ/JUVRvG+lRZ9GxCE7gbSSacGT7h
	aTMJraR/fVY3S90p3KddyVIyNokyOWEI9DuvM3KUHUF4mZLfICPIWBS0rJzurtZxnHqS7j1iMfh6e
	XHf6/cXeIKxmRIsqrH6Fx9hoBXoZ2C/OYIHC72RX7CGDJfnn52ggzkfmh8K8k4C70/mKj7zBglBzs
	LnNhUavA==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLd-00DPu2-Pt; Wed, 11 Mar 2026 10:59:25 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 02/25] plugins/amdgpu: Remove unused current_pid global variable
Date: Wed, 11 Mar 2026 09:58:51 +0000
Message-ID: <20260311095914.69184-3-tvrtko.ursulin@igalia.com>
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

Remove unused current_pid global variable.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.c
index 8d14f1a8b21f..9174aeac0c56 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -80,7 +80,6 @@ struct shared_handle_ids *shared_memory = NULL;
 
 static mutex_t *shared_memory_mutex;
 
-int current_pid;
 /*
  * In the case of a single process (common case), this optimization can effectively
  * reduce the restore latency with parallel restore. In the case of multiple processes,
-- 
2.52.0

