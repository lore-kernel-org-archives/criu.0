Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9FCEAC7
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 18:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775847350; cv=none; b=eHJGA2YbmoESSCTPzvg5sTzezvRzpV+Aktm2pMCEK/Bx9SUa8qjFDT/lyaAe1Pmg54DuUA0KiwBloOhsAOQj1xbXXFzy+JGt7mIH4CrNyTe1Ni6S2zNWdDQIFeZT21ffahcpP2X3bNUyKVyqkjps06/CrehHypYLp57sQv/0Gfw=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775847350; c=relaxed/simple;
	bh=gCPQkXYx/jqtbrUTQtN8dM2GA32lX4mBy73ga2JrOd8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=mXEWCzebJbMaIZCCoYMb+A6yVyR8JLZ5EbacgS6hj8FkhkBoR5E9nVVswLCzgQ/Hg7qxaJgjLmRvz6UuqaBcVgTxR6f1PWDLC2+9UBTLg5JueRKCIkj/B+sBaRlTdivBSRMMrLo8X03J51si196Ti/6fMFPhttFLDzYdllodc18=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=euE+7WZD; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="euE+7WZD"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=MxYxXZG7OORTrAqv8v7eDCF8m1ouIL3XCw/Be1vGUgk=; b=euE+7WZDccPjdB/jjhhRwPqRIh
	DICINJW1vxyRhBafXRUKUCkCVkGQAJvzH8iId2+0xYTc3/+UtQEqZcAMck66ztRxSyunQvozdk945
	rU81H8pz8haULQnA1Ep45WBpyp5oaG/fR4iidKBht7C8+glfA60E7kp7vMrw7DjfajJeRlsKbFpF3
	sio0isp7M+bd3k3L8gn0A2sAt01/LIne4EIiAhkM7SfCyxvUpoxwz79BjDj+miwLGYXR8mkBj59F7
	rK7h+68fKnMQ7QyZ6+mCinwP62lAorfwLy1o4lWz4rtUAH/17mhtnj2n9RJdty2gFZAkYcMG8sCdu
	jasIsyog==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1wBH19-00EWVt-Im; Fri, 10 Apr 2026 20:55:47 +0200
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	David Francis <David.Francis@amd.com>
Subject: [PATCH v2 22/23] plugins/amdgpu: amdgpu_plugin_drm_restore_file() does not need to use libdrm
Date: Fri, 10 Apr 2026 19:55:13 +0100
Message-ID: <20260410185514.51153-23-tvrtko.ursulin@igalia.com>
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

There is no need to initialize and de-initialize libdrm only to use the
duplicated fd for calls to drmPrimeFDToHandle(). From the kernel's
perspective it is exactly the same file so operation is identical to just
using the passed in file descriptor.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin_drm.c | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plugin_drm.c
index e1e9e23c643f..c6945ced82d2 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.c
+++ b/plugins/amdgpu/amdgpu_plugin_drm.c
@@ -489,25 +489,12 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNode *rd)
 {
 	int ret = 0;
 	bool retry_needed = false;
-	bool dev_initialized = false;
 	bool bo_restore_called = false;
-	uint32_t major, minor;
-	amdgpu_device_handle h_dev;
-	int device_fd;
 	int *dmabufs = xmalloc(sizeof(int) * rd->num_of_bos);
 	if (!dmabufs)
 		return -ENOMEM;
 	memset(dmabufs, 0xff, sizeof(int) * rd->num_of_bos);
 
-	ret = amdgpu_device_initialize(fd, &major, &minor, &h_dev);
-	if (ret) {
-		pr_info("Error in init amdgpu device\n");
-		goto exit;
-	}
-	dev_initialized = true;
-
-	device_fd = amdgpu_device_get_fd(h_dev);
-
 	for (int i = 0; i < rd->num_of_bos; i++) {
 		DrmBoEntry *boinfo = rd->bo_entries[i];
 		int dmabuf_fd = -1;
@@ -535,7 +522,7 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNode *rd)
 				retry_needed = true;
 				continue;
 			}
-			ret = drmPrimeFDToHandle(device_fd, dmabuf_fd, &handle);
+			ret = drmPrimeFDToHandle(fd, dmabuf_fd, &handle);
 			if (ret) {
 				pr_perror("Failed to get handle from dmabuf fd");
 				close(dmabuf_fd);
@@ -556,7 +543,7 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNode *rd)
 			}
 			handle = create_args.out.handle;
 
-			ret = drmPrimeHandleToFD(device_fd, handle, 0, &dmabuf_fd);
+			ret = drmPrimeHandleToFD(fd, handle, 0, &dmabuf_fd);
 			if (ret) {
 				pr_perror("Failed to get dmabuf fd from handle");
 				goto exit;
@@ -632,8 +619,6 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNode *rd)
 	}
 
 exit:
-	if (dev_initialized)
-		amdgpu_device_deinitialize(h_dev);
 	if (ret < 0 && !bo_restore_called) {
 		for (int i = 0; i < rd->num_of_bos; i++) {
 			if (dmabufs[i] != KFD_INVALID_FD)
-- 
2.52.0

