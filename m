Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C703BD62F
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223177; cv=none; b=ZWf1IsCiCDmVJHTRTtVUVFQt5cPnJdm0C6INwVN7dRhdYh5EVkDAQ3msPfxBjcS2uRvxeGRV0wV+kT6qJaQK3gFrz/9hotO8dNvwJqUYst0nCCKNywcHIYOXLWk4iXpisdop3ivku8je47WZmfuKoc12/q3fwyegTAxn04zN4PQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223177; c=relaxed/simple;
	bh=2fM0v5qJ87wgGHDMrGkoyTshJRVEXsjbUesyjNg2A2A=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=uKDa8fYSnVfIv1OM4Zqc5tbzjZ+L7q3jB7rWM0MVa4xz07fC5eXycPDqVMzhBU/M5ZQrALbqpe5bACQl1iIt9vJcB+7lpHcjIZnyx7axVSGEd+DFrTCSUg4UY5KhG84UBl4Brw04qLt0RAzk2GI86+R9NbM73GMjU3Os1rv/RAA=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=X1d2X2+b; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="X1d2X2+b"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=TZEPk4//9KOrufLT1IEXzta+9vQpB8YNQ5nsLzGpVBk=; b=X1d2X2+bZLMUYITdtqtP9wujPc
	ooXeFLDIBz/JRbqSY5BPXCpA1wdOkn/s7mD8nIEUZzgLRLG4kh7YKO2oSlyHu7JSCTAW3VjcABcL3
	Ita1OPRtgmndvcdfJxFR2JsVE0nBm96RyK0LQrU4q+Xjhl9WTN3AGfl1FrUKLlatqxEW79/ANYvvL
	e1N8FEmrepRBB6Ups0/tBHD/dHFJUabfgFix2139/w3Wy/0dJKR5qBrSb98uB6oDpQyMxLL8l2Dx7
	W2GT897xQnSATkxbmPKQkECl7sZ8l76OmkczYAUwdr/LsAKAavJd3+LfMKuNXS8WHdxmoVXRDVr0u
	w2WUSDFA==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLk-00DPv9-Ik; Wed, 11 Mar 2026 10:59:32 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 11/25] plugins/amdgpu: Fix error handling in amdgpu_plugin_drm_restore_file()
Date: Wed, 11 Mar 2026 09:59:00 +0000
Message-ID: <20260311095914.69184-12-tvrtko.ursulin@igalia.com>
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

Add missing error checking for failure to allocate memory, plus, actually
free the memory on the failure exit path.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin_drm.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plugin_drm.c
index 06976a81ce1a..9df755450dc9 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.c
+++ b/plugins/amdgpu/amdgpu_plugin_drm.c
@@ -454,8 +454,13 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNode *rd)
 	bool retry_needed = false;
 	uint32_t major, minor;
 	amdgpu_device_handle h_dev;
-	int device_fd;
-	int *dmabufs = xzalloc(sizeof(int) * rd->num_of_bos);
+	int device_fd, *dmabufs;
+
+	dmabufs = xzalloc(sizeof(int) * rd->num_of_bos);
+	if (!dmabufs) {
+		pr_err("Failed allocate memory for drm restore\n");
+		return -ENOMEM;
+	}
 
 	ret = amdgpu_device_initialize(fd, &major, &minor, &h_dev);
 	if (ret) {
@@ -573,9 +578,9 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNode *rd)
 	}
 
 exit:
-	if (ret < 0)
-		return ret;
 	xfree(dmabufs);
+	if (ret < 0)
+		return ret;
 
 	return retry_needed;
 }
-- 
2.52.0

