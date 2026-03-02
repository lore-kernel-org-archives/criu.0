Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9DDB652
	for <criu@lists.linux.dev>; Mon,  2 Mar 2026 09:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772442376; cv=none; b=UncaOGsKc6wfYXTKshGT0B36qPNPqMg4qOYd1EsExNwfNFzU2eW5ShybkvdwSHtMk+DICDXobH2KKdcZK8YmSOnQrpdlEcbcsjUT+rUYXXi5UZb5nhb/IWSzjFw0D/x1Jxlde2J//BX4gQcQLrX2aB540sTf+iC7mtKvLqs3PUg=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772442376; c=relaxed/simple;
	bh=80espxitscQnQzFvI+NtPdmCrtgBLbLPjbZYqQwFWNk=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=nE+tI/zTuHmnULxJ624zLQX8zQAyS3lhZ7vWnO8H93z5i7RnU3XiWnT886DHvmvhA+eo08kcgeC4kulQtjHUjNXxAOYhDaxY9xt/Tt9qLdr5XAxHeGitlV+23BQ7sB/qp6rkG7z49nWlvRRyYklBLM+8wbPOIVhThNNKQUktexI=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=pzb2wi5d; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="pzb2wi5d"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=kLiNpU4qhWzqaMoJCpUuJoKjF1ZTGAm4lEyWkCuDZDk=; b=pzb2wi5dezOGAg21ti8JyIDXDz
	w2dzAuyazhA5j85prJvge13l2IJ/kgfjInGDlEKc5611j6gfndv0gNpisN06wqeuOTsMJlsKzl9dO
	8SH4YQkF55lrvPSa4hG4wgXiVNVWAB3b0/ZwizuxZ1Ojh2jJCsnvELUuwYSSF6dXWjckbIuGK/VK+
	r+LqoU9RQkAMFkYkOx0PTpc7geWSrp49kj6qTBUmeI+E2zBlifB+tsq3YsHvPeQfYXvYRuvUGIQxr
	YX7tCKX9RD3Q5HiJhGALtF8VNIM+IGZMHH8NSwTvoX8Jhi+bh97WBFxsSxCDcQF+ngBUQkfzLD5qj
	hpMTh1Yg==;
Received: from [90.240.106.137] (helo=[192.168.0.101])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1vwzE9-007oTW-DX; Mon, 02 Mar 2026 10:06:09 +0100
Message-ID: <30400787-0c5c-40ca-a448-0ded8298ce36@igalia.com>
Date: Mon, 2 Mar 2026 09:06:08 +0000
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 13/26] plugins/amdgpu: Consolidate vm_info collection
To: "Francis, David" <David.Francis@amd.com>,
 "criu@lists.linux.dev" <criu@lists.linux.dev>
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
 <20260220120514.4540-14-tvrtko.ursulin@igalia.com>
 <SA1PR12MB8144F8AF87C4A09C27114571EF73A@SA1PR12MB8144.namprd12.prod.outlook.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <SA1PR12MB8144F8AF87C4A09C27114571EF73A@SA1PR12MB8144.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 27/02/2026 20:11, Francis, David wrote:
> (Re-sending, hopefully without html content)
> 
> This ioctl shouldn't ever need more than two calls (the first call should give the right size for the second) but this is cleaner.

Right, I also thought it is cleaner to to repeat the args init block and 
all twice, glad you agree.

> Nitpick: criu seems to use "while (1)" more than "for (;;)". Could this be changed here?

Ack, I marked this as a todo for when it is clearer how things will proceed.

> With that change, this is
> 
> Reviewed-By: David Francis <David.Francis@amd.com>

Thank you!

Tvrtko

> ________________________________________
> From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Sent: Friday, February 20, 2026 7:05 AM
> To: criu@lists.linux.dev
> Cc: Francis, David; Tvrtko Ursulin
> Subject: [RFC 13/26] plugins/amdgpu: Consolidate vm_info collection
> 
> Instead of open coding the same ioctl twice we can put it in a loop from
> which we break out once we have allocated enough space for all objects.
> 
> While at it we add error handling for the memory allocation.
> 
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> ---
>   plugins/amdgpu/amdgpu_plugin_drm.c | 47 ++++++++++++++++--------------
>   1 file changed, 25 insertions(+), 22 deletions(-)
> 
> diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plugin_drm.c
> index 9df755450dc9..baa560537813 100644
> --- a/plugins/amdgpu/amdgpu_plugin_drm.c
> +++ b/plugins/amdgpu/amdgpu_plugin_drm.c
> @@ -302,8 +302,7 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, struct stat *drm)
> 
>          for (int i = 0; i < num_bos; i++) {
>                  int num_vm_entries = 8;
> -               struct drm_amdgpu_gem_vm_entry *vm_info_entries;
> -               struct drm_amdgpu_gem_op vm_info_args = { 0 };
> +               struct drm_amdgpu_gem_vm_entry *vm_info_entries = NULL;
>                  DrmBoEntry *boinfo = rd->bo_entries[i];
>                  struct drm_amdgpu_gem_list_handles_entry handle_entry = list_handles_entries[i];
>                  union drm_amdgpu_gem_mmap mmap_args = { 0 };
> @@ -333,32 +332,36 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, struct stat *drm)
> 
>                  boinfo->offset = mmap_args.out.addr_ptr;
> 
> -               vm_info_entries = xzalloc(sizeof(struct drm_amdgpu_gem_vm_entry) * num_vm_entries);
> -               vm_info_args.handle = handle_entry.gem_handle;
> -               vm_info_args.num_entries = num_vm_entries;
> -               vm_info_args.value = (uintptr_t)vm_info_entries;
> -               vm_info_args.op = AMDGPU_GEM_OP_GET_MAPPING_INFO;
> -               ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_OP, &vm_info_args);
> -               if (ret) {
> -                       pr_perror("Failed to call vm info ioctl");
> -                       goto exit;
> -               }
> +               for (;;) {
> +                       struct drm_amdgpu_gem_op vm_info_args = {
> +                               .handle = handle_entry.gem_handle,
> +                               .num_entries = num_vm_entries,
> +                               .op = AMDGPU_GEM_OP_GET_MAPPING_INFO,
> +                       };
> +
> +                       if (vm_info_entries)
> +                               xfree(vm_info_entries);
> +                       vm_info_entries = xzalloc(sizeof(*vm_info_entries) *
> +                                                 num_vm_entries);
> +                       if (!vm_info_entries) {
> +                               ret = -ENOMEM;
> +                               goto exit;
> +                       }
> 
> -               if (vm_info_args.num_entries > num_vm_entries) {
> -                       num_vm_entries = vm_info_args.num_entries;
> -                       xfree(vm_info_entries);
> -                       vm_info_entries = xzalloc(sizeof(struct drm_amdgpu_gem_vm_entry) * num_vm_entries);
> -                       vm_info_args.handle = handle_entry.gem_handle;
> -                       vm_info_args.num_entries = num_vm_entries;
>                          vm_info_args.value = (uintptr_t)vm_info_entries;
> -                       vm_info_args.op = AMDGPU_GEM_OP_GET_MAPPING_INFO;
> -                       ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_OP, &vm_info_args);
> +                       ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_OP,
> +                                      &vm_info_args);
>                          if (ret) {
>                                  pr_perror("Failed to call vm info ioctl");
>                                  goto exit;
>                          }
> -               } else {
> -                       num_vm_entries = vm_info_args.num_entries;
> +
> +                       if (vm_info_args.num_entries <= num_vm_entries) {
> +                               num_vm_entries = vm_info_args.num_entries;
> +                               break;
> +                       } else {
> +                               num_vm_entries = vm_info_args.num_entries;
> +                       }
>                  }
> 
>                  boinfo->num_of_vms = num_vm_entries;
> --
> 2.52.0
> 

