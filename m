Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6594EAC7
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 18:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775847342; cv=none; b=aRYhkTt2AUIwBLQ6FLi3+PgURUnNSDUpsZWa7mB8NUHnwHyqRsP94Xg8iSL8SIJn8iTEjd7H1BXlBZB6K2gLnGftUgPhaK1d/0hdM5gub+cY4ckIUjKBNhE79iUtVaHNlmvIL3kGMeuRYAdOhW+KrPwSXq+idaltw2aNYXU1mVA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775847342; c=relaxed/simple;
	bh=An2oV5qpqaCrNmNMDxY4yVUF5sQW3pqQeVwRAjy+VqQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=aUdvII8ZZ5t7U3LyeI4I+mCbekElGPlmn6RQPIJ3U66imjDsBLTRKZwvvt+DinKM6ScTXQ0nCqzml93gItNac0gtvMTuNww+tte8qAnNoKFKgJbpP+mBSi6dxV/ymMKg9d4QSSIm5pskk7/r/oQUKkR6C/W2pQoNAZxRIjhW3RQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=hVva3GtH; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="hVva3GtH"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=5JE3XAnWogOq+yMj9IpE5tER70+98UcxoFHEHRgvCz4=; b=hVva3GtH5Qg9511w4k8EQ+sqGI
	ZnEbPY8e1T6QxgVbXrGfiO3YHA8CCAE2/MAr3g5H4WzrXQOesCQ78bBhcuMqWDPp1KW+vywEJ8L4+
	BhXHgLtLZurFFsC5A8mV0I8u4nHY6diK9HmIbX7ksH0xBoOvvkghroWtrTxqThut2RfOTTni8W9My
	iY8IYkYnT/W7D0o4CfgB85HqpHRj9WYTJTLfyBKLE3ckbARTIvoqy0V3Pt2L3eHJOpKogrP2th0Kl
	F1b9+6EDtH0FBEQ9oySR2B3ymeCHesqryHXFhaeJwutWE6FdFZ55X6JaUTug/MSKhn18bw6KN7Xlt
	4qdM4GEQ==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1wBH10-00EWUC-OI; Fri, 10 Apr 2026 20:55:38 +0200
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	David Francis <David.Francis@amd.com>
Subject: [PATCH v2 10/23] plugins/amdgpu: Add error handling for seek operations
Date: Fri, 10 Apr 2026 19:55:01 +0100
Message-ID: <20260410185514.51153-11-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20260410185514.51153-1-tvrtko.ursulin@igalia.com>
References: <20260410185514.51153-1-tvrtko.ursulin@igalia.com>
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
index 821881149d6c..e01fc4b88abe 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -2300,6 +2300,11 @@ void *parallel_restore_bo_contents(void *_thread_data)
 		goto err_sdma;
 	}
 	offset = ftell(bo_contents_fp);
+	if (offset < 0) {
+		ret = -errno;
+		pr_perror("Failed to alloc aligned memory. Consider setting KFD_MAX_BUFFER_SIZE.");
+		goto err_sdma;
+	}
 
 	ret = posix_memalign(&buffer, sysconf(_SC_PAGE_SIZE), buffer_size);
 	if (ret) {
@@ -2314,7 +2319,13 @@ void *parallel_restore_bo_contents(void *_thread_data)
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

