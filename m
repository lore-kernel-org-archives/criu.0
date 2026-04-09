Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8F339099F
	for <criu@lists.linux.dev>; Thu,  9 Apr 2026 09:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775727731; cv=none; b=c4JpI4RS+ph7hEprRlel8Z3cCcvcNsIz4UrpiyD1+L79yA7rvvfaVsWlIdcDOdubjnEQ72J6/2SWngEWktRIH9C8fyVZj/McLjOjO4zM6vlYgmU9R8/vCFaUb/kZCgwm5QPC/eonKOnIVZ6oHB3F4K/wZpkEBfshORQvtwYZvmY=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775727731; c=relaxed/simple;
	bh=WlOTdt/g5VzzDuIGQr5F67puCovyc4/zV8xkB+GUJh8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=Ol4mQ4+XvZNFITSq7gFyqlbMKN5Z/CMKIiAD7pJgn4ghWJwGBPJF8q2CcbaLT1CTtminl59SZs2atn3XJS/GjdH93v00H3v5XfrXYHpgwIicK5neB9W7Zayx7lP0PFcJsOQ7il90+3JRBmTG78I0OmSclWpCnVHpXkV4GIXPL/o=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=RDxMEuce; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="RDxMEuce"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=hEjMchekZyoiCMZknv3Nlyul54hXEvD1WnWP6HlLdJs=; b=RDxMEuceKfeYez4QhhDh3Gvi04
	fShvxsHI5KcBnYSn76CVPDKunOSR2EVSV+cVONT2Fhf9gkdXDiGMpCDmvRLp92KEAb4yM2A+DdbiL
	HG1+0UQCJr1/BiSsnaKFa7fDyH6TTMnLedAXSN45W6C22G0sQNMmELLmSpsNSxA9Wolr1jGhJXDRP
	avlGgIil/UocrXJbBRE8JqvhzDqbFbYMENAa+t7V4egxFn6U5q80Gn1RcR/+EKZv5l569yNIZDXvq
	QpHyQxJKmLKuj93vhA5FYuVL7thWvhZeqKKHFPsQM4yC1cCyVLB8nIsFJdCP9S6Hivsb7hTh8b864
	AeDZDJXw==;
Received: from [90.240.106.137] (helo=[192.168.0.101])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1wAlte-00DsTL-Nj; Thu, 09 Apr 2026 11:41:58 +0200
Message-ID: <57983c34-1d53-42b7-9ed3-5747b1def8a9@igalia.com>
Date: Thu, 9 Apr 2026 10:41:58 +0100
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/25] Amdgpu plugin cleanups and fixes
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>
References: <20260311095914.69184-1-tvrtko.ursulin@igalia.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20260311095914.69184-1-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 11/03/2026 09:58, Tvrtko Ursulin wrote:
> This series is a subset of previously posted:
> https://lore.kernel.org/criu/CAEWA0a4ghpPeQjg1ETiQysGj5agfWwJRvMbWzhrYL5r8WZ5H7Q@mail.gmail.com/T/#mfb4ab4866a0cb440961be7170d0e107fab7eedf2
> 
> It only contains the fixes and cleanups with the render node hacks removed.
> 
> Most of the patches have already been reviewed, with just five new ones, since I
> did find some more problems, mostly around incorrect usage of pr_perror and some
> helpers not using the errno correctly. One of the patches reduces the amount of
> pr_debug in normal operation as agreed during the review of the above linked
> series.
> 
> The new patches are these:
>    plugins/amdgpu: Reduce amount of debug logging a little bit
>    plugins/amdgpu: Do not eat the errno in kmtIoctl
>    plugins/amdgpu: Fix open_drm_render_device()
>    plugins/amdgpu: Check sdma operation type early and once
>    plugins/amdgpu: Fix remaining wrong usages of pr_perror
> 
> Intent is to hopefully get those remaining ones reviewed, merge the series, and
> then proceed with the more complicated design work for properly supporting pure
> render node applications.

Gentle ping on the above unreviewed patches.

Thanks,

Tvrtko

> Tvrtko Ursulin (25):
>    plugins/amgdpu: Fix one error message
>    plugins/amdgpu: Remove unused current_pid global variable
>    plugins/amdgpu: Remove unused new_minor from struct vma_metadata
>    plugins/amdgpu: Fix drm pages size header
>    plugins/amdgpu: Fix logging of failures to open files during restore
>      init
>    plugins/amdgpu: Propagate failure to save buffer object content
>    plugins/amdgpu: Close the directory when image probing fails
>    plugins/amdgpu: Close dma-buf image file if the read fails
>    plugins/amdgpu: Check images were opened successfully
>    plugins/amdgpu: Flatten amdgpu_restore_init a bit
>    plugins/amdgpu: Fix error handling in amdgpu_plugin_drm_restore_file()
>    plugins/amdgpu: Add error handling for seek operations
>    plugins/amdgpu: Consolidate vm_info collection
>    plugins/amdgpu: Remove plugin_log_msg()
>    plugins/amdgpu: Reduce amount of debug logging a little bit
>    plugins/amdgpu: Do not eat the errno in kmtIoctl
>    plugins/amdgpu: Fix open_drm_render_device()
>    plugins/amdgpu: Check sdma operation type early and once
>    plugins/amdgpu: Add plugin to inventory even if process has no vmas
>    plugins/amdgpu: Move drm file dump and restore into helpers
>    plugins/amdgpu: Use the load_img helper in drm file restore
>    plugins/amdgpu: Convert away from libc buffered file IO
>    plugins/amdgpu: Use save_vma_updates for all call sites
>    plugins/amdgpu: amdgpu_plugin_drm_restore_file() does not need to use
>      libdrm
>    plugins/amdgpu: Fix remaining wrong usages of pr_perror
> 
>   plugins/amdgpu/amdgpu_plugin.c          | 763 ++++++++++++------------
>   plugins/amdgpu/amdgpu_plugin_dmabuf.c   |  17 +-
>   plugins/amdgpu/amdgpu_plugin_drm.c      | 124 ++--
>   plugins/amdgpu/amdgpu_plugin_drm.h      |   3 +-
>   plugins/amdgpu/amdgpu_plugin_topology.c |  21 +-
>   plugins/amdgpu/amdgpu_plugin_util.c     | 106 ++--
>   plugins/amdgpu/amdgpu_plugin_util.h     |  17 +-
>   7 files changed, 540 insertions(+), 511 deletions(-)
> 

