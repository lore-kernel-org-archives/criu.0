Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E02382376
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 07:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775807145; cv=none; b=TByt+68Ytem5PySK0Ov9YMlA+XrILljMKWErqC8n/lQ1zkU86mB2mQ8GFg2j6m/1MxZiXVERBhEblyX0gM3uZ6VsE/pSeJ7Az5cGhMCjiYlWPHudHGuupOR9glpsKoMfAURF2vcoW5Gar7FygsIu2E3M9JELq0dqXYnnVp0uXVM=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775807145; c=relaxed/simple;
	bh=53wSYvO3yyvaKWHb2zkW6ZzXohuSblkoNE0dlTUojPk=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:Cc:From:
	 In-Reply-To:Content-Type; b=lRZ7d3TmjIFIcA6WWmBlLk6Z80OqBkiWBnj7Rwdua7s/REx2e52NO7+QN4VSgzA8AkZ8D1MoRNZ4zCW1ZexhwCo4DrP+4e9C5pkd3S25wRZuCIzsC+eRRUOLnmcuxQRNlv4wZ8waRaLG/PT3h7XnwtJXDOsFVvuO0mhe8ya6Fyc=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=YirA2MZB; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="YirA2MZB"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Cc:
	References:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID
	:Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
	Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe
	:List-Post:List-Owner:List-Archive;
	bh=aVReUjEtFpTQlfSK9qFyxYdlt6CWA8v9bYuN82FdWK8=; b=YirA2MZB+KxeecyAlinrizi2s8
	LYkfvIg+vMi+8vZxR+mNBwhAJNsGdTXULRzNKWQ7mA28ZNuZOQp7gcpdn7zEpW7oS+TZKJ2k5vmWG
	Emxi9LTfL3xFyL03gDA0JbEHFw0raI00vXxD8IpW6NuBD/5EbPJgE3562RedZv4FxSbfvYOO7dCHa
	hfprzAagmFJZWimnWpof3bGKDsieW/f81rAzPUzLmuUyFEUwOAy3cfjQMM+ikjvzXjtyXJnDlE+ys
	4NRJjmHVYSzqIDP+atP74R5N/ED0nPyEjy4lJRmlxwrAxqiI4cPlw+is/GAWg+Ot4Sp1GlOxRktuk
	qMV7855g==;
Received: from [90.240.106.137] (helo=[192.168.0.101])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1wB6Yc-00EH0F-P3; Fri, 10 Apr 2026 09:45:38 +0200
Message-ID: <52b33c4d-6365-441d-ba4e-697ea7dd2917@igalia.com>
Date: Fri, 10 Apr 2026 08:45:37 +0100
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/25] Amdgpu plugin cleanups and fixes
To: "Francis, David" <David.Francis@amd.com>,
 "criu@lists.linux.dev" <criu@lists.linux.dev>
References: <20260311095914.69184-1-tvrtko.ursulin@igalia.com>
 <57983c34-1d53-42b7-9ed3-5747b1def8a9@igalia.com>
 <SA1PR12MB814439D69EDF9B934E501FFAEF582@SA1PR12MB8144.namprd12.prod.outlook.com>
Content-Language: en-GB
Cc: Andrey Vagin <avagin@gmail.com>,
 Radostin Stoyanov <rstoyanov@fedoraproject.org>
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <SA1PR12MB814439D69EDF9B934E501FFAEF582@SA1PR12MB8144.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 09/04/2026 14:40, Francis, David wrote:
> Sorry for the delay
> 
> These five more patches are
> 
> Reviewed-By: David Francis <David.Francis@amd.com>

Thank you!

Radostin, Andrey - are you happy to pull the series in and you okay to 
pull the series from the mailing list or you would prefer I use a modern 
workload?

Regards,

Tvrtko

> ________________________________________
> From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Sent: Thursday, April 9, 2026 5:41 AM
> To: criu@lists.linux.dev
> Cc: Francis, David
> Subject: Re: [PATCH 00/25] Amdgpu plugin cleanups and fixes
> 
> 
> On 11/03/2026 09:58, Tvrtko Ursulin wrote:
>> This series is a subset of previously posted:
>> https://lore.kernel.org/criu/CAEWA0a4ghpPeQjg1ETiQysGj5agfWwJRvMbWzhrYL5r8WZ5H7Q@mail.gmail.com/T/#mfb4ab4866a0cb440961be7170d0e107fab7eedf2
>>
>> It only contains the fixes and cleanups with the render node hacks removed.
>>
>> Most of the patches have already been reviewed, with just five new ones, since I
>> did find some more problems, mostly around incorrect usage of pr_perror and some
>> helpers not using the errno correctly. One of the patches reduces the amount of
>> pr_debug in normal operation as agreed during the review of the above linked
>> series.
>>
>> The new patches are these:
>>     plugins/amdgpu: Reduce amount of debug logging a little bit
>>     plugins/amdgpu: Do not eat the errno in kmtIoctl
>>     plugins/amdgpu: Fix open_drm_render_device()
>>     plugins/amdgpu: Check sdma operation type early and once
>>     plugins/amdgpu: Fix remaining wrong usages of pr_perror
>>
>> Intent is to hopefully get those remaining ones reviewed, merge the series, and
>> then proceed with the more complicated design work for properly supporting pure
>> render node applications.
> 
> Gentle ping on the above unreviewed patches.
> 
> Thanks,
> 
> Tvrtko
> 
>> Tvrtko Ursulin (25):
>>     plugins/amgdpu: Fix one error message
>>     plugins/amdgpu: Remove unused current_pid global variable
>>     plugins/amdgpu: Remove unused new_minor from struct vma_metadata
>>     plugins/amdgpu: Fix drm pages size header
>>     plugins/amdgpu: Fix logging of failures to open files during restore
>>       init
>>     plugins/amdgpu: Propagate failure to save buffer object content
>>     plugins/amdgpu: Close the directory when image probing fails
>>     plugins/amdgpu: Close dma-buf image file if the read fails
>>     plugins/amdgpu: Check images were opened successfully
>>     plugins/amdgpu: Flatten amdgpu_restore_init a bit
>>     plugins/amdgpu: Fix error handling in amdgpu_plugin_drm_restore_file()
>>     plugins/amdgpu: Add error handling for seek operations
>>     plugins/amdgpu: Consolidate vm_info collection
>>     plugins/amdgpu: Remove plugin_log_msg()
>>     plugins/amdgpu: Reduce amount of debug logging a little bit
>>     plugins/amdgpu: Do not eat the errno in kmtIoctl
>>     plugins/amdgpu: Fix open_drm_render_device()
>>     plugins/amdgpu: Check sdma operation type early and once
>>     plugins/amdgpu: Add plugin to inventory even if process has no vmas
>>     plugins/amdgpu: Move drm file dump and restore into helpers
>>     plugins/amdgpu: Use the load_img helper in drm file restore
>>     plugins/amdgpu: Convert away from libc buffered file IO
>>     plugins/amdgpu: Use save_vma_updates for all call sites
>>     plugins/amdgpu: amdgpu_plugin_drm_restore_file() does not need to use
>>       libdrm
>>     plugins/amdgpu: Fix remaining wrong usages of pr_perror
>>
>>    plugins/amdgpu/amdgpu_plugin.c          | 763 ++++++++++++------------
>>    plugins/amdgpu/amdgpu_plugin_dmabuf.c   |  17 +-
>>    plugins/amdgpu/amdgpu_plugin_drm.c      | 124 ++--
>>    plugins/amdgpu/amdgpu_plugin_drm.h      |   3 +-
>>    plugins/amdgpu/amdgpu_plugin_topology.c |  21 +-
>>    plugins/amdgpu/amdgpu_plugin_util.c     | 106 ++--
>>    plugins/amdgpu/amdgpu_plugin_util.h     |  17 +-
>>    7 files changed, 540 insertions(+), 511 deletions(-)
>>
> 

