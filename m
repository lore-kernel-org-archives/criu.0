Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3F83BB9E9
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223175; cv=none; b=DHHZJGY2oDrbifsY+p5XOZrLSd75AfWV7pgnAfmmV2DKtnQxMYbfI2V7IM2H+WpF4Nt02QgnuknsFqDIHqsC5FAWBM2XJJF8vXiipPf4gWtip9OjGCxaVF8Hti1+o5QMvbW89ZCeN44resMJ3ak4NRo91mzcygS9wrlKCC186BE=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223175; c=relaxed/simple;
	bh=yo3mA0PtAhoqwwDVh/1jXKzjOOhWeEpuAVPOZRdM7PQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Lh/BxA4mC90DeY16qn1VmCm/lzPfEKTYB1AxhS+OXNSMbgG89PlgfVSZ/c9jGP7dxT4EpkdmnwcupxC2SNMn74xlcRu8RtOjSlUkRK2II2IcAi3JIFZ2gzbnRNJfsJPEGqjzJO0s4BGytfQkkDphHvANUKWNqVAPP/7vtDdZOE0=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=KnWlqk3z; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="KnWlqk3z"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=c4GzAlrBcKbGkVp52//21xovSYUjAlL/LPNHrQRlgm4=; b=KnWlqk3zZkWfre2Vh7ZXJXDyPv
	TB7d/h644mj10ZTDPEP81xp1U51u5AKtu3u9PnwLN6NWOaFhFq4y72YX8mjtqK/+FLLtole83QJF3
	tkuj+0Xzb5kXBXm3RZkHESQCgBVrkYNxpFfUFzpPvDoPSWk+gTyt465cBVGVTo4rWpCuD5IGSG+9w
	0QY8pOkg2gFSGVxzvjlZbU1KxEG3iAt8r4tfRT2Isa6IZJxV05nshXBbpVOAsKHoiOSyF3KQw8Azr
	1JDOwoviCUZMJvUU8drmqMA8a90H8l0DCZXv2g/nsbuotHAwAJZw7DIQxjhp1GVn1silY7hNiHP54
	fu2+NT5Q==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLc-00DPtu-9Z; Wed, 11 Mar 2026 10:59:24 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 00/25] Amdgpu plugin cleanups and fixes
Date: Wed, 11 Mar 2026 09:58:49 +0000
Message-ID: <20260311095914.69184-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.52.0
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series is a subset of previously posted:
https://lore.kernel.org/criu/CAEWA0a4ghpPeQjg1ETiQysGj5agfWwJRvMbWzhrYL5r8WZ5H7Q@mail.gmail.com/T/#mfb4ab4866a0cb440961be7170d0e107fab7eedf2

It only contains the fixes and cleanups with the render node hacks removed.

Most of the patches have already been reviewed, with just five new ones, since I
did find some more problems, mostly around incorrect usage of pr_perror and some
helpers not using the errno correctly. One of the patches reduces the amount of
pr_debug in normal operation as agreed during the review of the above linked
series.

The new patches are these:
  plugins/amdgpu: Reduce amount of debug logging a little bit
  plugins/amdgpu: Do not eat the errno in kmtIoctl
  plugins/amdgpu: Fix open_drm_render_device()
  plugins/amdgpu: Check sdma operation type early and once
  plugins/amdgpu: Fix remaining wrong usages of pr_perror

Intent is to hopefully get those remaining ones reviewed, merge the series, and
then proceed with the more complicated design work for properly supporting pure
render node applications.

Regards,

Tvrtko

Tvrtko Ursulin (25):
  plugins/amgdpu: Fix one error message
  plugins/amdgpu: Remove unused current_pid global variable
  plugins/amdgpu: Remove unused new_minor from struct vma_metadata
  plugins/amdgpu: Fix drm pages size header
  plugins/amdgpu: Fix logging of failures to open files during restore
    init
  plugins/amdgpu: Propagate failure to save buffer object content
  plugins/amdgpu: Close the directory when image probing fails
  plugins/amdgpu: Close dma-buf image file if the read fails
  plugins/amdgpu: Check images were opened successfully
  plugins/amdgpu: Flatten amdgpu_restore_init a bit
  plugins/amdgpu: Fix error handling in amdgpu_plugin_drm_restore_file()
  plugins/amdgpu: Add error handling for seek operations
  plugins/amdgpu: Consolidate vm_info collection
  plugins/amdgpu: Remove plugin_log_msg()
  plugins/amdgpu: Reduce amount of debug logging a little bit
  plugins/amdgpu: Do not eat the errno in kmtIoctl
  plugins/amdgpu: Fix open_drm_render_device()
  plugins/amdgpu: Check sdma operation type early and once
  plugins/amdgpu: Add plugin to inventory even if process has no vmas
  plugins/amdgpu: Move drm file dump and restore into helpers
  plugins/amdgpu: Use the load_img helper in drm file restore
  plugins/amdgpu: Convert away from libc buffered file IO
  plugins/amdgpu: Use save_vma_updates for all call sites
  plugins/amdgpu: amdgpu_plugin_drm_restore_file() does not need to use
    libdrm
  plugins/amdgpu: Fix remaining wrong usages of pr_perror

 plugins/amdgpu/amdgpu_plugin.c          | 763 ++++++++++++------------
 plugins/amdgpu/amdgpu_plugin_dmabuf.c   |  17 +-
 plugins/amdgpu/amdgpu_plugin_drm.c      | 124 ++--
 plugins/amdgpu/amdgpu_plugin_drm.h      |   3 +-
 plugins/amdgpu/amdgpu_plugin_topology.c |  21 +-
 plugins/amdgpu/amdgpu_plugin_util.c     | 106 ++--
 plugins/amdgpu/amdgpu_plugin_util.h     |  17 +-
 7 files changed, 540 insertions(+), 511 deletions(-)

-- 
2.52.0

