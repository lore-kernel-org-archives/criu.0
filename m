Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63857E0FF
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 18:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775847344; cv=none; b=YlWzTY0mrH2hqeWO4+HFqZAixrb6qWPOjmEtWjMW1DyNKOf01bq2XW6xvNfsv8Xe5LVOEbopc+wHFZE7Mn/MO6n3jNFSV47j5+ZTJOJmfcaXPLOztpfC469Ap8iFz6KQC8pXP+Ezbb+XLQnhszlV+mFph8bR4DlJVJWTXPzKDis=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775847344; c=relaxed/simple;
	bh=0mX7LDNjNk6HXmITKNpZ6Ubz4hXWuC5TCngrsvfOkp8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=EK6l5AdvOJF6GsVuuJRiRZvvIWyO9ZbW0WGZPB9R1doRO1EaFxSPqb9zeM8N/4oxjfyKnHm8u+/2wuxehaOiJi/BAVFkK6u+oGqNIcviCYuZvIcq3/0hOsZcfggJHTLoQeXDe08xS5Tt9GdnrO3MSC+YqXOreLR4aMFXNQInHb8=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=fVLSUAbb; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="fVLSUAbb"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=hrfiIkO+8u+rrNYhVGZgH7uXt+dWpzMoglUgeY+OXWQ=; b=fVLSUAbbNQrY6UxRRkik3uWzA8
	nien56uiqfCYAPulQRURvKIRcsxyADuAf2V1RUeFwu1CAaxShbZuGVTebc8D3g4eR/XL9LRjovP0p
	EA6xXrP+NDJQJrypr0MuDlV+HdoT0OmJF1KA0QcHUyMYmXA8d7Ajgo4w+4t7uCulL2GUK7syeyCSS
	kFsMMc3R48PNFLM8qO6T3NaM+jFY/s7JgxjwHkKWiFs7MpPI9w007TwAegJtY8LHC8a7OhmjTxk/E
	8Hpoe0uI52+1yt/DuUAVZjHB9mECK/F3EI+7+mNj5EuJ0pW2uoMGvl04M6elDDGmRT6ULz01KU3nk
	CRWN9cGQ==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1wBH12-00EWUd-UL; Fri, 10 Apr 2026 20:55:41 +0200
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	David Francis <David.Francis@amd.com>
Subject: [PATCH v2 13/23] plugins/amdgpu: Reduce amount of debug logging a little bit
Date: Fri, 10 Apr 2026 19:55:04 +0100
Message-ID: <20260410185514.51153-14-tvrtko.ursulin@igalia.com>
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

We remove some function entry and exit markers, some interim messages
which provide no real value, and only log virtual address allocation
failures on the failure path. For the last one we also fix incorrect
usage of pr_perror.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin.c     | 27 ++++++---------------------
 plugins/amdgpu/amdgpu_plugin_drm.c |  3 ---
 2 files changed, 6 insertions(+), 24 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.c
index 1bbd13f7396b..b1c063a857da 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -453,7 +453,6 @@ int amdgpu_plugin_handle_device_vma(int fd, const struct stat *st_buf)
 	struct stat st_kfd;
 	int ret = 0;
 
-	pr_debug("Enter %s\n", __func__);
 	ret = stat(AMDGPU_KFD_DEVICE, &st_kfd);
 	if (ret == -1) {
 		pr_perror("stat error for /dev/kfd");
@@ -570,8 +569,6 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *storage_fp,
 	src_bo_size = (type == SDMA_OP_VRAM_WRITE) ? buffer_bo_size : size;
 	dst_bo_size = (type == SDMA_OP_VRAM_READ) ? buffer_bo_size : size;
 
-	pr_debug("Enter %s\n", __func__);
-
 	/* prepare src buffer */
 	switch (type) {
 	case SDMA_OP_VRAM_WRITE:
@@ -602,11 +599,10 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *storage_fp,
 	}
 	err = amdgpu_bo_va_op(h_bo_src, 0, src_bo_size, gpu_addr_src, 0, AMDGPU_VA_OP_MAP);
 	if (err) {
-		pr_perror("failed to GPU map the src BO");
+		pr_err("failed to GPU map the source BO (VA: %lx, size: %lx) - %s",
+		       gpu_addr_src, src_bo_size, strerror(-err));
 		goto err_src_bo_map;
 	}
-	pr_debug("Source BO: GPU VA: %lx, size: %lx\n",
-		 gpu_addr_src, src_bo_size);
 
 	/* prepare dest buffer */
 	switch (type) {
@@ -638,11 +634,10 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *storage_fp,
 	}
 	err = amdgpu_bo_va_op(h_bo_dst, 0, dst_bo_size, gpu_addr_dst, 0, AMDGPU_VA_OP_MAP);
 	if (err) {
-		pr_perror("failed to GPU map the dest BO");
+		pr_err("failed to GPU map the destination BO (VA: %lx, size: %lx) - %s",
+		       gpu_addr_dst, dst_bo_size, strerror(-err));
 		goto err_dst_bo_map;
 	}
-	pr_debug("Dest BO: GPU VA: %lx, size: %lx\n",
-		 gpu_addr_dst, dst_bo_size);
 
 	/* prepare ring buffer/indirect buffer for command submission
 	 * each copy packet is 7 dwords so we need to alloc 28x size for ib
@@ -653,8 +648,6 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *storage_fp,
 		pr_perror("failed to allocate and map ib/rb");
 		goto err_ib_gpu_alloc;
 	}
-	pr_debug("Indirect BO: GPU VA: %" PRIx64 ", size: %d\n",
-		 gpu_addr_ib, packets_per_buffer * 28);
 
 	resources[0] = h_bo_src;
 	resources[1] = h_bo_dst;
@@ -732,7 +725,8 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *storage_fp,
 		}
 		err = amdgpu_cs_submit(h_ctx, 0, &cs_req, 1);
 		if (err) {
-			pr_perror("failed to submit command for SDMA IB");
+			pr_perror("failed to submit command for SDMA IB GPU VA: %" PRIx64 ", size: %d",
+				  gpu_addr_ib, packets_per_buffer * 28);
 			goto err_cs_submit_ib;
 		}
 
@@ -795,7 +789,6 @@ err_src_va:
 	err2 = amdgpu_bo_free(h_bo_src);
 	if (err2)
 		pr_perror("src bo free failed");
-	pr_debug("Leaving sdma_copy_bo, err = %d\n", err);
 	return err;
 }
 
@@ -821,7 +814,6 @@ void *dump_bo_contents(void *_thread_data)
 		pr_perror("failed to initialize device");
 		goto exit;
 	}
-	pr_debug("libdrm initialized successfully\n");
 
 	ret = amdgpu_query_gpu_info(h_dev, &gpu_info);
 	if (ret) {
@@ -914,7 +906,6 @@ void *restore_bo_contents(void *_thread_data)
 		pr_perror("failed to initialize device");
 		goto exit;
 	}
-	pr_debug("libdrm initialized successfully\n");
 
 	ret = amdgpu_query_gpu_info(h_dev, &gpu_info);
 	if (ret) {
@@ -975,8 +966,6 @@ void *restore_bo_contents(void *_thread_data)
 			pr_err("Failed to fill the BO using sDMA: bo_buckets[%d]\n", i);
 			break;
 		}
-		pr_debug("** Successfully filled the BO using sDMA: bo_buckets[%d] **\n",
-			 i);
 	}
 
 exit:
@@ -1995,8 +1984,6 @@ int amdgpu_plugin_restore_file(int id, bool *retry_needed)
 		return -1;
 	}
 
-	pr_debug("read image file data\n");
-
 	/*
 	 * Initialize fd_next to be 1 greater than the biggest file descriptor in use by the target restore process.
 	 * This way, we know that the file descriptors we store will not conflict with file descriptors inside core
@@ -2102,8 +2089,6 @@ int amdgpu_plugin_update_vmamap(const char *in_path, const uint64_t addr, const
 	if (plugin_disabled)
 		return -ENOTSUP;
 
-	pr_debug("Enter %s\n", __func__);
-
 	strncpy(path, in_path, sizeof(path));
 
 	p_begin = path;
diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plugin_drm.c
index 6dddc4beeb48..e80bc5489d65 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.c
+++ b/plugins/amdgpu/amdgpu_plugin_drm.c
@@ -173,7 +173,6 @@ static int restore_bo_contents_drm(int drm_render_minor, CriuRenderNode *rd, int
 		pr_perror("failed to initialize device");
 		goto exit;
 	}
-	pr_debug("libdrm initialized successfully\n");
 
 	ret = amdgpu_query_gpu_info(h_dev, &gpu_info);
 	if (ret) {
@@ -222,8 +221,6 @@ static int restore_bo_contents_drm(int drm_render_minor, CriuRenderNode *rd, int
 			pr_err("Failed to fill the BO using sDMA: bo_buckets[%d]\n", i);
 			break;
 		}
-		pr_debug("** Successfully filled the BO using sDMA: bo_buckets[%d] **\n",
-			 i);
 
 		if (bo_contents_fp)
 			fclose(bo_contents_fp);
-- 
2.52.0

