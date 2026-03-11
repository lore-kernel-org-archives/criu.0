Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5D83BE638
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223176; cv=none; b=ItT0fRh3YpmtsSMo/JAku7ji/De3FcO4UIyVU4XTXcuyfplEyyZKQKOq0z31isrDqe2+XsX39M4UEiwXJCvDNktqYx8e9zgvxceVFRdLpci7qtgbXGRzhTDPbp6twWjj8L/5XZ55WBuBsAPAxfLpR4jtbFOEpif03IfG3wqgNDs=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223176; c=relaxed/simple;
	bh=O7vHt9Vhh4MfRJ/5V3BSQJ1UaoDS5te0Nks34YI2CFw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=DOg4LsYGO1sveEsSh7mg8X9kaPI2vhNPi7gGenu5mH8XcbeiuK+6/n0nxaFyvwS4uOZ6ZkXGb7s+dy0y1lxI09I+Lzed8G+lee51w5rXyRveL6qcJu9oxpX6hwGsQ2oOfKgQtcQeVfrWbG5LwlFWaDXgL1rlNudZrO65th97PSw=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=Z4KvDzpb; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="Z4KvDzpb"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=C0aIvGc/BgNjc3B/ONporkZ1vFiSEGOAI1qOixO0SnE=; b=Z4KvDzpbHHL+Gn/Zh4JzkoGtcZ
	5ertVAXcK0afVaaKpBHdWngBz+NkQz9+kKEeS9ivJ+WQrBf7JgN4Rce83O60Dj/OSFq/UeAfNT5Tf
	Zt0cjSUAcEFtnJNzTBc+2liqu7ptX+7VyfoxvPdSy7ymaoT5AUT2zTmw+D6O5X3TTjx1YG4SXWtt2
	xQ/G7kAB/DAxWE0wek8EqrHKaGABZfJqq8rJtJ+iA+RNycCdUD+brm+nQ6soSQagx/mZKDs4crF2o
	1wSiqeueZultbrKOXXOh220GxzHSri1/cq/Ujc65oSubTzWEfrK898T2PLYjIoevewdStu141t0+I
	ANsJZZJQ==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLe-00DPu6-Hw; Wed, 11 Mar 2026 10:59:26 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 03/25] plugins/amdgpu: Remove unused new_minor from struct vma_metadata
Date: Wed, 11 Mar 2026 09:58:52 +0000
Message-ID: <20260311095914.69184-4-tvrtko.ursulin@igalia.com>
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

The new_minor field in struct vma_metadata is effectively unused.
Remove it.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.c
index 9174aeac0c56..65f3083cd597 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -54,7 +54,6 @@ struct vma_metadata {
 	uint64_t old_pgoff;
 	uint64_t new_pgoff;
 	uint64_t vma_entry;
-	uint32_t new_minor;
 	int fd;
 };
 
@@ -1691,13 +1690,12 @@ static int restore_bo_data(int id, struct kfd_criu_bo_bucket *bo_buckets, CriuKf
 				goto exit;
 			}
 
-			vma_md->new_minor = tp_node->drm_render_minor;
 			vma_md->new_pgoff = bo_bucket->restored_offset;
 			vma_md->fd = node_get_drm_render_device(tp_node);
 
 			plugin_log_msg("adding vma_entry:addr:0x%lx old-off:0x%lx "
 				       "new_off:0x%lx new_minor:%d\n",
-				       vma_md->vma_entry, vma_md->old_pgoff, vma_md->new_pgoff, vma_md->new_minor);
+				       vma_md->vma_entry, vma_md->old_pgoff, vma_md->new_pgoff, tp_node->drm_render_minor);
 
 			list_add_tail(&vma_md->list, &update_vma_info_list);
 		}
-- 
2.52.0

