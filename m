Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E053BB9E9
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223178; cv=none; b=gDhK01irsfVfEO/T/IaQId8eDF5t99fLjXKej8lGN6digybBaiH6eRzKBpJJBzxmPwBqxiq8ilfLLZYVB4WlG09k298DheVWUH0rvUVSJcmqbRsGdLe99VjzaWNNRO+wpA0sid9oc9/ZEPmkajrcSmHu7l3ZXYDyvMzBSqa7MTE=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223178; c=relaxed/simple;
	bh=isgPDWkQJukJfSlNgbGSqmZ4E3gX2D1EY1Ukc1wo1R4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=rixoZJA0KxnItpLZ2en3OFewDuwJc50ulxevXtJTCui2+pq5ZLQg+OwyY2xpcT/NpIIY9sef+c0hBDHiOkTmElAcH72lD062RBG15FgxT9/cj69ySMBquVeT1ZQPm+JPHFPi6AxTu5zdt75fc4bGz7vyhEREBEShD+DuXsEH+8w=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=LfjDWPOQ; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="LfjDWPOQ"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=SEeyUJk0+aOntNOgfjoWOZsNibFpzRdNdt31Yd5xmks=; b=LfjDWPOQPiY+WE3kBTwKVp+qmY
	BrUq2lFtmsSYT4eXiR1cLhsuzw0f0iTfYddGw+uAkOj/IjFeqHHNLjS/OjpPVJltK5XS5uDdmZRiX
	4h1/jaOWo7DRKyJuahhhRPPCS+PpYDZf1pYtvV4InWQuCwpCWJTj2UcLQtjQTGOSN3eQNgxI6PMXX
	zRIP9h3fNw6l3O1WwRMDkL2i8qvEDAtmV8ACEJs0aUhkH/D+btOkDICYpzM5TN21+FjcC86X/RNiD
	eTt1Nk7m577qN5SGszUPLYFPu058PGnkxu9VIadM42BEAFxODe0W1RuEznDQmv3ZTBO4BN6a06+EW
	LYqdQERA==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLm-00DPvN-2z; Wed, 11 Mar 2026 10:59:34 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 13/25] plugins/amdgpu: Consolidate vm_info collection
Date: Wed, 11 Mar 2026 09:59:02 +0000
Message-ID: <20260311095914.69184-14-tvrtko.ursulin@igalia.com>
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

Instead of open coding the same ioctl twice we can put it in a loop from
which we break out once we have allocated enough space for all objects.

While at it we add error handling for the memory allocation.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
v2:
 * s/for(;;)/while(1)/ (David)
---
 plugins/amdgpu/amdgpu_plugin_drm.c | 47 ++++++++++++++++--------------
 1 file changed, 25 insertions(+), 22 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plugin_drm.c
index 9df755450dc9..1e4380d1e9fb 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.c
+++ b/plugins/amdgpu/amdgpu_plugin_drm.c
@@ -302,8 +302,7 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, struct stat *drm)
 
 	for (int i = 0; i < num_bos; i++) {
 		int num_vm_entries = 8;
-		struct drm_amdgpu_gem_vm_entry *vm_info_entries;
-		struct drm_amdgpu_gem_op vm_info_args = { 0 };
+		struct drm_amdgpu_gem_vm_entry *vm_info_entries = NULL;
 		DrmBoEntry *boinfo = rd->bo_entries[i];
 		struct drm_amdgpu_gem_list_handles_entry handle_entry = list_handles_entries[i];
 		union drm_amdgpu_gem_mmap mmap_args = { 0 };
@@ -333,32 +332,36 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, struct stat *drm)
 
 		boinfo->offset = mmap_args.out.addr_ptr;
 
-		vm_info_entries = xzalloc(sizeof(struct drm_amdgpu_gem_vm_entry) * num_vm_entries);
-		vm_info_args.handle = handle_entry.gem_handle;
-		vm_info_args.num_entries = num_vm_entries;
-		vm_info_args.value = (uintptr_t)vm_info_entries;
-		vm_info_args.op = AMDGPU_GEM_OP_GET_MAPPING_INFO;
-		ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_OP, &vm_info_args);
-		if (ret) {
-			pr_perror("Failed to call vm info ioctl");
-			goto exit;
-		}
+		while (1) {
+			struct drm_amdgpu_gem_op vm_info_args = {
+				.handle = handle_entry.gem_handle,
+				.num_entries = num_vm_entries,
+				.op = AMDGPU_GEM_OP_GET_MAPPING_INFO,
+			};
+
+			if (vm_info_entries)
+				xfree(vm_info_entries);
+			vm_info_entries = xzalloc(sizeof(*vm_info_entries) *
+						  num_vm_entries);
+			if (!vm_info_entries) {
+				ret = -ENOMEM;
+				goto exit;
+			}
 
-		if (vm_info_args.num_entries > num_vm_entries) {
-			num_vm_entries = vm_info_args.num_entries;
-			xfree(vm_info_entries);
-			vm_info_entries = xzalloc(sizeof(struct drm_amdgpu_gem_vm_entry) * num_vm_entries);
-			vm_info_args.handle = handle_entry.gem_handle;
-			vm_info_args.num_entries = num_vm_entries;
 			vm_info_args.value = (uintptr_t)vm_info_entries;
-			vm_info_args.op = AMDGPU_GEM_OP_GET_MAPPING_INFO;
-			ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_OP, &vm_info_args);
+			ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_OP,
+				       &vm_info_args);
 			if (ret) {
 				pr_perror("Failed to call vm info ioctl");
 				goto exit;
 			}
-		} else {
-			num_vm_entries = vm_info_args.num_entries;
+
+			if (vm_info_args.num_entries <= num_vm_entries) {
+				num_vm_entries = vm_info_args.num_entries;
+				break;
+			} else {
+				num_vm_entries = vm_info_args.num_entries;
+			}
 		}
 
 		boinfo->num_of_vms = num_vm_entries;
-- 
2.52.0

