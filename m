Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185F03BB9FA
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223180; cv=none; b=PLclsJ6N0+IXHW6hc9ABKiHrHQN1o3DRK0PDF+m2wGE1kd7bAsbKzHs7RVg6VVM3sAxPYJO5B6cwjOIh6yQOtlSL4X/4fbF61Mw7iYKZPh46KEXrhPVmC4payAJGM3s9XVkjzzVqBhF6GzLgwzsvxAUo3TTvJFruoHGJdzNbor4=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223180; c=relaxed/simple;
	bh=HAfTE4HZn0wwNW8nELtMF3WmvSrdARbMsVJG5e/xNtI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=lZOgycwwxuTWcV/fbHhIDz5Eib/zHRDIltCbx6hh/1ZfwhGkXbnTyCnwFHhzVoctu3c720ULUBr9jjW8RhfxpnILnCDB89GuOoTqf9ysYCUJ1DnGHa6L8dZsLfIvVtqVUr+oV4iscF7/ZqihOrYjnhe8FLumzRl26D2NuC0QTFs=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=irGemsK2; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="irGemsK2"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=WyMPpk8jcTno9jSYpdE4aMBYkCbbmwTPokwy2HkvknE=; b=irGemsK2+q2gb0/4+CoF5+39yJ
	Th3ToXqcUSa4e/3gIMPUugEzZ3qN6WkE4bOOwA9D76A5TPOzXE6xnYvjo9xwzfoa3ostUeESifmkk
	sPm7zfKgNTNOMaNEGRyFsINIoUm2p9TAZJ5A0xOeGxyWXfkqFpWaZv6fEbqKQH1ptgh0lotMq0Ffz
	KvywhFhKRHS1EE+UgrfT+RetSj+LIUMPUeA7xCs6w1ROtxStXoIglgoEsCmyMXXS7xQjhK5ffZR8D
	XeGtsl2uow5I8+sMqDI/2SVbKyClnTn5lgS80B7Zsd7zmS6535s4z+p8rUySvIRHf5ZJNU+0KhkhI
	pLsgz51A==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLp-00DPvn-2X; Wed, 11 Mar 2026 10:59:37 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 17/25] plugins/amdgpu: Fix open_drm_render_device()
Date: Wed, 11 Mar 2026 09:59:06 +0000
Message-ID: <20260311095914.69184-18-tvrtko.ursulin@igalia.com>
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

Open_drm_render_device() is a little bit confused. It can log confusing
errors using errno which hasn't been set, or it has been overwritten. It
can also inspect errno after it had reset it creating effectively
unreachable code. And finally it sometimes returns the negative errno, and
sometimes a plain -1. Fix it all up and make it consistent, while at the
same time correcting two calls site incorrectly using pr_perror(), while
the function does not guarantee a valid errno.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 plugins/amdgpu/amdgpu_plugin.c          |  9 +++++----
 plugins/amdgpu/amdgpu_plugin_topology.c | 21 ++++++++++-----------
 2 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.c
index dec393324be5..77419e3ce9ff 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -1597,7 +1597,8 @@ static int restore_devices(struct kfd_ioctl_criu_args *args, CriuKfd *e)
 
 		drm_fd = node_get_drm_render_device(tp_node);
 		if (drm_fd < 0) {
-			pr_perror("Can't open drm render fd %d", tp_node->drm_render_minor);
+			pr_err("Can't open drm render fd for minor %d - %s",
+			       tp_node->drm_render_minor, strerror(-drm_fd));
 			goto exit;
 		} else {
 			pr_info("passing drm render fd = %d to driver\n", drm_fd);
@@ -1905,7 +1906,8 @@ int amdgpu_plugin_restore_file(int id, bool *retry_needed)
 
 		fd = node_get_drm_render_device(tp_node);
 		if (fd < 0) {
-			pr_err("Failed to open render device (minor:%d)\n", tp_node->drm_render_minor);
+			pr_err("Failed to open render device (minor:%d) - %s\n",
+			       tp_node->drm_render_minor, strerror(-fd));
 			return -1;
 		}
 
@@ -2199,9 +2201,8 @@ int init_dev(int dev_minor, amdgpu_device_handle *h_dev, uint64_t *max_copy_size
 	struct amdgpu_gpu_info gpu_info = { 0 };
 
 	drm_fd = open_drm_render_device(dev_minor);
-	if (drm_fd < 0) {
+	if (drm_fd < 0)
 		return drm_fd;
-	}
 
 	ret = amdgpu_device_initialize(drm_fd, &major, &minor, h_dev);
 	if (ret) {
diff --git a/plugins/amdgpu/amdgpu_plugin_topology.c b/plugins/amdgpu/amdgpu_plugin_topology.c
index 730f2e028430..da6dc4cab91a 100644
--- a/plugins/amdgpu/amdgpu_plugin_topology.c
+++ b/plugins/amdgpu/amdgpu_plugin_topology.c
@@ -51,31 +51,30 @@ int open_drm_render_device(int minor)
 	int fd, ret_fd;
 
 	if (minor < DRM_FIRST_RENDER_NODE || minor > DRM_LAST_RENDER_NODE) {
-		pr_perror("DRM render minor %d out of range [%d, %d]", minor, DRM_FIRST_RENDER_NODE,
-			  DRM_LAST_RENDER_NODE);
+		pr_err("DRM render minor %d out of range [%d, %d]",
+			   minor, DRM_FIRST_RENDER_NODE, DRM_LAST_RENDER_NODE);
 		return -EINVAL;
 	}
 
 	snprintf(path, sizeof(path), "/dev/dri/renderD%d", minor);
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0) {
-		if (errno != ENOENT && errno != EPERM) {
-			pr_err("Failed to open %s: %s\n", path, strerror(errno));
-			if (errno == EACCES)
-				pr_err("Check user is in \"video\" group\n");
-		}
-		return -EBADFD;
+		fd = -errno;
+		pr_perror("Failed to open %s\n", path);
+		return fd;
 	}
 
 	if (fd_next < 0)
 		return fd;
 
 	ret_fd = fcntl(fd, F_DUPFD, fd_next++);
+	if (ret_fd < 0) {
+		ret_fd = -errno;
+		pr_perror("Failed to duplicate fd for minor:%d (fd_next:%d)",
+				  minor, fd_next);
+	}
 	close(fd);
 
-	if (ret_fd < 0)
-		pr_perror("Failed to duplicate fd for minor:%d (fd_next:%d)", minor, fd_next);
-
 	return ret_fd;
 }
 
-- 
2.52.0

