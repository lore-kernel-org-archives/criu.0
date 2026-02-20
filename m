Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C17342524
	for <criu@lists.linux.dev>; Fri, 20 Feb 2026 12:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771589145; cv=none; b=WQH01zdEiOZSo7TqfNtH5H9OXUiNrgeoR3lB9+l/W00Fzy5Vy2AKpjsG05oPndpMwbFnGhxALtHlCZUfc3TDGJyvE+y4gsaaZfYzF5j4WHPX99TZJoyO+W+hz8GXD2TB2qN2G2PW7jPYnsqyRSimOez1GVGk8HNXj8O05PM9FaA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771589145; c=relaxed/simple;
	bh=oAouu/r02diCe/R7g5F4sWTsiVAzaasDSx9MxzBJ79E=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=JVt/6OyIJPUkixwdmyhOaSTLpEpB/zw6sZA2QHK5+TvvRim68eww5pZdOHB8WPCeSbx3DcjbMquW5J3RkTGfTcrGOnBvAnw45bJa2J/ADJ7Gf4UhvnA+tYreLzFrwcLxLR48oP2qJbyqlcAIfzCl5ucaAdxJ/lT1ZPh95B2d6Ik=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=soolKv5M; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="soolKv5M"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=KbRbnwCft2fKqDDBi8309+xbDJkpbuvkK2AZDQ+1Fzc=; b=soolKv5MjP/7A1o9B1kNx1AdP1
	3dJEaKhuHZ384v9/Gm6m1zCpl0sW+8qvfFpKUxMlsSQuvpKzS55EOfySQISwAYB1wQgFCMuPTV3p/
	fIYcD1zJezydnTcgkR9FexbxzrN5Nuqg/QB35giTe/XVeES2wbHFZntO8nlNan2EZ3xD/gVNZ3lFS
	U/sYNsPxd90n5RDo9W+zJYh8mPvMpw2H8uwvjj4t/qVYqud1d2imcuUYvZsANXsq1unCN/mWWdwc2
	5sCZL++i3yGNAfeF+4RJUHwqdDr7at2nvpIG1y1NMy6J3wjNTKheKmsjm/YLC5NAqSFa8SKeOyZsS
	R0kmg91A==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1vtPGQ-002v1e-A5; Fri, 20 Feb 2026 13:05:42 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [RFC 24/26] plugins/amdgpu: Store VMA data in shared memory
Date: Fri, 20 Feb 2026 12:05:12 +0000
Message-ID: <20260220120514.4540-25-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

If a process mmap()'s a device VMA and then forks it will currently fail
to restore because the saved VMA metadata is populated after the target
processes are forked. That is, only one process will see the list of
struct vma_metadata needed to correctly restore. The other one will see an
empty list and fail the whole process.

Lets move the VMA metadata into the shared memory, protected by the
existing mutex. This enables both processes to see the full list.

Caveat is that at the moment we only allow for 128 total VMAs. Problem
being is how to allocate a dynamicly size shared memory area at this stage
of the restore process. Shmalloc() helper is out of reach, being already
marked as private, and allocating anonymous shared memory appears to mess
up the process state leading to crashes during restore.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 plugins/amdgpu/amdgpu_plugin.c | 41 +++++++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 13 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.c
index f4bda11b3de5..83d16272237f 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -50,7 +50,6 @@
 #include "util.h"
 
 struct vma_metadata {
-	struct list_head list;
 	uint64_t old_pgoff;
 	uint64_t new_pgoff;
 	uint64_t vma_entry;
@@ -59,8 +58,6 @@ struct vma_metadata {
 
 /************************************ Global Variables ********************************************/
 
-static LIST_HEAD(update_vma_info_list);
-
 size_t kfd_max_buffer_size;
 
 bool plugin_added_to_inventory = false;
@@ -76,6 +73,8 @@ static struct shared_memory {
 	mutex_t			mutex;
 	int 			num_handles;
 	struct handle_id	*handles;
+	int			num_vmas;
+	struct vma_metadata	vma[128];
 } *shared_memory;
 
 /*
@@ -1245,6 +1244,7 @@ int amdgpu_restore_init(void)
 	mutex_init(&shared_memory->mutex);
 
 	shared_memory->num_handles = num_handles;
+	shared_memory->num_vmas = 0;
 
 	return 0;
 }
@@ -1686,12 +1686,19 @@ int save_vma_updates(uint64_t offset, uint64_t addr, uint64_t restored_offset,
 		     int fd)
 {
 	struct vma_metadata *vma_md;
+	int ret = 0;
 
-	vma_md = xmalloc(sizeof(*vma_md));
-	if (!vma_md) {
-		return -ENOMEM;
+	if (!shared_memory)
+		return -ENXIO;
+
+	mutex_lock(&shared_memory->mutex);
+
+	if (shared_memory->num_vmas == ARRAY_SIZE(shared_memory->vma)) {
+		ret = -E2BIG;
+		goto out;
 	}
 
+	vma_md = &shared_memory->vma[shared_memory->num_vmas++];
 	vma_md->old_pgoff = offset;
 	vma_md->vma_entry = addr;
 	vma_md->new_pgoff = restored_offset;
@@ -1701,9 +1708,10 @@ int save_vma_updates(uint64_t offset, uint64_t addr, uint64_t restored_offset,
 		 vma_md->vma_entry, vma_md->old_pgoff, vma_md->new_pgoff,
 		 vma_md->fd);
 
-	list_add_tail(&vma_md->list, &update_vma_info_list);
+out:
+	mutex_unlock(&shared_memory->mutex);
 
-	return 0;
+	return ret;
 }
 
 static int restore_bo_data(int id, struct kfd_criu_bo_bucket *bo_buckets, CriuKfd *e)
@@ -2144,15 +2152,17 @@ CR_PLUGIN_REGISTER_HOOK(CR_PLUGIN_HOOK__RESTORE_EXT_FILE, amdgpu_plugin_restore_
 int amdgpu_plugin_update_vmamap(const char *in_path, const uint64_t addr, const uint64_t old_offset,
 				uint64_t *new_offset, int *updated_fd)
 {
-	struct vma_metadata *vma_md;
-	char path[PATH_MAX];
-	char *p_begin;
-	char *p_end;
 	bool is_kfd = false, is_renderD = false;
+	char *p_begin, *p_end;
+	char path[PATH_MAX];
+	int i;
 
 	if (plugin_disabled)
 		return -ENOTSUP;
 
+	if (!shared_memory)
+		return -ENXIO;
+
 	pr_debug("Enter %s\n", __func__);
 
 	strncpy(path, in_path, sizeof(path));
@@ -2182,7 +2192,10 @@ int amdgpu_plugin_update_vmamap(const char *in_path, const uint64_t addr, const
 		return 0;
 	}
 
-	list_for_each_entry(vma_md, &update_vma_info_list, list) {
+	mutex_lock(&shared_memory->mutex);
+	for (i = 0; i < shared_memory->num_vmas; i++) {
+		struct vma_metadata *vma_md = &shared_memory->vma[i];
+
 		if (old_offset != vma_md->old_pgoff)
 			continue;
 		if (is_kfd && addr != vma_md->vma_entry)
@@ -2201,11 +2214,13 @@ int amdgpu_plugin_update_vmamap(const char *in_path, const uint64_t addr, const
 			*updated_fd = -1;
 		}
 
+		mutex_unlock(&shared_memory->mutex);
 		pr_debug("old_pgoff=0x%lx new_pgoff=0x%lx fd=%d\n",
 			 vma_md->old_pgoff, vma_md->new_pgoff, *updated_fd);
 
 		return 1;
 	}
+	mutex_unlock(&shared_memory->mutex);
 	pr_info("No match for addr:0x%lx offset:%lx\n", addr, old_offset);
 	return 0;
 }
-- 
2.52.0

