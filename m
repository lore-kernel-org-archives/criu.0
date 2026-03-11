Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544343C0603
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223177; cv=none; b=AY6poSa/D/6JjroJ+naKRFpIPG2xkLAfP9zy0uSQgsx8nEeDJdyJvXrEl8yevsJb9D2AjAHOjm0kBknyUYs01/fiUS5ObABI8WOqPDpGKW8XqhvbNX+5RBRFLUH8XZby5+x2WsGXm1ZeeQ9hwGVa4nw2b10HrKzG/sXT29BMx4o=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223177; c=relaxed/simple;
	bh=WRAF/VAL82KsAnGvOfq874jtDMsuSS4kT1iVsk4blgk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=c02DGbq+nBTm5iGLG/KtGC3GjCt0enSszfpwCvPmdqdGRXuwExJgr965AUCKJp1DfRLBJIq4tuUhe/xwRzKjiSp1FcXAuBaHpdkMbLLrXfqs4SzMZD7XljfJkK+7jVCiqJDhugtrefJzbxmlHQkYbODn+9zz2D4TxIiuAAWQvCo=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=UR+RFM/v; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="UR+RFM/v"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=6lW8khwAkmhndk6DS8Wa1AokMqomuV4NbQXSEaWBtvU=; b=UR+RFM/vrOTKRQgrY4z9DRd0SC
	6V1Tsrilj/f9O0GbEf32FDqKFabqY197vi83jT7Yo8WQ0dzuYQ7KRtjV1ZMAGm03n0OGTgoOGfySw
	GuqWzlptTIG2J+akVZl4rz+xj4ZARrpobb+p7PYDK9GASGmA9KMtY+5SZF9a9AZvgavD4a06DsvZk
	7zPXSUqppsmbfhnnwuX3Po7sP7sjxWyGtd5QRVMwd5+AgZDK6vTOMUMO6XRVvrvT+LnI0lYE1tOuk
	j2rtjnsQgEEJ7r1OygUDpvz9UZ5ml/K4iiFeWhw4FUs3qH9c+Hj2/8pRPTqo+FA90jjyCPsgbZ+XH
	ljqWfnAA==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLl-00DPvJ-Aq; Wed, 11 Mar 2026 10:59:33 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 12/25] plugins/amdgpu: Add error handling for seek operations
Date: Wed, 11 Mar 2026 09:59:01 +0000
Message-ID: <20260311095914.69184-13-tvrtko.ursulin@igalia.com>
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

Extra safety so the calls do not stick out as the only ones with no
error checking.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.c
index 3d59eb23bcb3..cfa6fda230f3 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -2298,6 +2298,11 @@ void *parallel_restore_bo_contents(void *_thread_data)
 		goto err_sdma;
 	}
 	offset = ftell(bo_contents_fp);
+	if (offset < 0) {
+		ret = -errno;
+		pr_perror("Failed to alloc aligned memory. Consider setting KFD_MAX_BUFFER_SIZE.");
+		goto err_sdma;
+	}
 
 	posix_memalign(&buffer, sysconf(_SC_PAGE_SIZE), buffer_size);
 	if (!buffer) {
@@ -2311,7 +2316,13 @@ void *parallel_restore_bo_contents(void *_thread_data)
 			continue;
 
 		entry = &restore_cmd->entries[i];
-		fseeko(bo_contents_fp, entry->read_offset + offset, SEEK_SET);
+		ret = fseeko(bo_contents_fp, entry->read_offset + offset,
+			     SEEK_SET);
+		if (ret < 0) {
+			ret = -errno;
+			pr_err("Failed to seek for BO using sDMA: bo_buckets[%d]\n", i);
+			goto err_sdma;
+		}
 		ret = sdma_copy_bo(restore_cmd->fds_write[entry->write_id], entry->size, bo_contents_fp,
 				   buffer, buffer_size, h_dev,
 				   max_copy_size, SDMA_OP_VRAM_WRITE, false);
-- 
2.52.0

