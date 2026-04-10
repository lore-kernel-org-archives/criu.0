Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E7331B80D
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 18:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775847336; cv=none; b=peDIDP6qSrCEA3VsIOanAod8CLNWwP6SdjKXr+vPl5DvIYcWeDGcL34shlanWzRak8X/0zFHbAUyoirtzZ/Lsol90pCNX4WPUbzQPVF6ExVHctUwM26t+C1yhUuXCfd5jPaS42kJLcn4vvM3dqkrsJhPbNpT0RmxgjoBfbyYNeo=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775847336; c=relaxed/simple;
	bh=XvQoFwgvjiL5vbY+T0JZ3bF1vlmxLN4BQBcinuZtzak=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=GH5njZ77JoV6efNbFC7+CmIOWoWpKw9uah4U8SM14YS6VI5Iv0msYXDIr3PixVwaerDX9ALWmyjKOX4ZnlHlmK+5WClRMtmia/hsd2XRcQNgYbJYeIDSUEX4tSQl+DT12Gc43d+W3fCkEsuwSMS+ty1wGsq2f7Fd79tzJUzMixo=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=WaIhiS8K; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="WaIhiS8K"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=01xDsfX3j8JDgUYRr9rvqPnkqCZz0xo3DkGPfbyK74o=; b=WaIhiS8KeODJesczT23rhA/fxF
	SLB5w7Mhv74BxiUWw1RNlqyE+tshjDoUpVX+wCy0/FPnKCoWakAKvgIA+HvLrSt3lR8/K8zuSlcZq
	YipLmSu9OUONjNMBSzJZVqPpmIUZqLIgJ/IG4TKYIjyvcI/Hs/5r1d9mNRnsjn68iRsKgN944O9U7
	kdrLhkMUyn/p1oIkp5y6olhwb23u7Ymm9lCGRtU77pEtu5Ly50hbOqT2+UnWwln47901l/vC9A/2S
	M2fWnLFDnfs3MydAOkuJWn5kuUTbWf+p8/SeSuz8eVvaZk1FDcBSwIQSc0YP1FCNLqEj076LqfOIQ
	krDBFUyw==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1wBH0v-00EWTV-Kv; Fri, 10 Apr 2026 20:55:33 +0200
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	David Francis <David.Francis@amd.com>
Subject: [PATCH v2 03/23] plugins/amdgpu: Remove unused new_minor from struct vma_metadata
Date: Fri, 10 Apr 2026 19:54:54 +0100
Message-ID: <20260410185514.51153-4-tvrtko.ursulin@igalia.com>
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

The new_minor field in struct vma_metadata is effectively unused.
Remove it.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.c
index 63c8ecd947af..1a029049173c 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -54,7 +54,6 @@ struct vma_metadata {
 	uint64_t old_pgoff;
 	uint64_t new_pgoff;
 	uint64_t vma_entry;
-	uint32_t new_minor;
 	int fd;
 };
 
@@ -1699,13 +1698,12 @@ static int restore_bo_data(int id, struct kfd_criu_bo_bucket *bo_buckets, CriuKf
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

