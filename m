Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602D73CEB83
	for <criu@lists.linux.dev>; Thu, 16 Apr 2026 14:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1776351294; cv=none; b=Yk7n90649lxz3vUmIB+xTili8aiTI5hJwD4JwObTJJS0S7gr6i2WSgQ5mU3qs7zUsi1tv1KMLzMK9y0puTHXeRpPYT8EE5ixMrH8JEXDg28QN4g+WxCvqYTawV6WyXe7V/vdnJKxDb3cKsfXT9AlOdahMNDvWuMi76Qk/7seXgk=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1776351294; c=relaxed/simple;
	bh=QkyYOvbmUcxSlyOhKp+tgmcPKXbTJ+bN3NXyN9oczJU=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=I2QjzZMs3Dv2ZNdZ5tjfuCMocFqrLVpNrZuKsHvtk27rAAytFQBdBbxkDzuSsfCN/If3Hr5Ix10Sfg7mtSlZx0lckBc406XyfDmgW0Y9tIlvjd4XDwMYmWcoIdVqkbuNJIDXr4gMoPUsT2MC68FfbvQNZKMwNafL9dLXWwu6rdU=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=hj/vHd+P; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="hj/vHd+P"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=sqK3+HJ/6YngtscGoSH5WU8MO5INzM+rAL/DUkxFaj0=; b=hj/vHd+P3x4rqQClw+MgI5Zt2t
	k9k79pDMcpzqYexUzoFMUcjNTMNcr4CAJudcnyyokdikVTLhTRu+GeNVYcLXiYtQI03AqPFVCiNTV
	i3JsMXrKTvjtBN3H7Opr307ZqN6EOed6YBPhmmPGCMvlvmnfPpWgX4WxLOab9kY4+CWrXfYLItFKe
	i7SjGjoiNVBEO4/cBwDmXabxHgROaxiCVnSk9pRQQFDyc/W3OovmV3Rcgsf+xbTF5htc7H0iuNStb
	KGoUuEjbjkLZho1NyD4Q02AwMzeayvQD8/XS6+QJlhI6yUd71Yiq1hK/GT1udsWPKAB/JFpnrrSqi
	aE7DROHQ==;
Received: from [90.240.106.137] (helo=[192.168.0.101])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1wDO77-00H2Mn-9Q; Thu, 16 Apr 2026 16:54:41 +0200
Message-ID: <8bcbfa6f-3836-4db5-824a-51c95f7502e0@igalia.com>
Date: Thu, 16 Apr 2026 15:54:40 +0100
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] plugin/amdgpu: Add topology dump file
To: David Francis <David.Francis@amd.com>, criu@lists.linux.dev
References: <20260410144509.738903-1-David.Francis@amd.com>
 <20260410144509.738903-3-David.Francis@amd.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20260410144509.738903-3-David.Francis@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 10/04/2026 15:45, David Francis wrote:
> The state of the source topology (the GPUs, CPUs, and links
> between them) is saved by the plugin as part of kfd dump.
> 
> If there is no kfd dump, we need to save the topology anyways.
> 
> Do so in new file amdgpu-topology.img.

Ah neat, but I am guessing the data comes from kfd? At some point we 
will need to bite the bullet and start designing uapi for an amdgpu only 
world.

In the meantime, would you like me to review this in detail to perhaps 
have it merged in the interim? Although in that case backward 
compatibility gets more complicated.

Regards,

Tvrtko

> 
> Signed-off-by: David Francis <David.Francis@amd.com>
> ---
>   plugins/amdgpu/amdgpu_plugin.c      | 84 ++++++++++++++++++++++++++---
>   plugins/amdgpu/amdgpu_plugin_drm.c  | 64 ++++++++++++++++++++--
>   plugins/amdgpu/amdgpu_plugin_util.h |  9 ++++
>   plugins/amdgpu/criu-amdgpu.proto    |  5 ++
>   4 files changed, 151 insertions(+), 11 deletions(-)
> 
> diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.c
> index 89ab10dac..1e9785440 100644
> --- a/plugins/amdgpu/amdgpu_plugin.c
> +++ b/plugins/amdgpu/amdgpu_plugin.c
> @@ -91,6 +91,9 @@ int current_pid;
>    */
>   bool parallel_disabled = false;
>   
> +bool kfd_dump_complete = false;
> +bool amdgpu_topology_dump_complete = false;
> +
>   pthread_t parallel_thread = 0;
>   int parallel_thread_result = 0;
>   /**************************************************************************************************/
> @@ -189,9 +192,14 @@ int topology_to_devinfo(struct tp_system *sys, struct device_maps *maps, KfdDevi
>   		devinfo->node_id = node->id;
>   
>   		if (NODE_IS_GPU(node)) {
> -			devinfo->gpu_id = maps_get_dest_gpu(maps, node->gpu_id);
> -			if (!devinfo->gpu_id)
> -				continue;
> +			if (maps) {
> +				devinfo->gpu_id = maps_get_dest_gpu(maps, node->gpu_id);
> +				if (!devinfo->gpu_id)
> +					continue;
> +			} else {
> +				devinfo->gpu_id = node->gpu_id;
> +			}
> +
>   
>   			devinfo->simd_count = node->simd_count;
>   			devinfo->mem_banks_count = node->mem_banks_count;
> @@ -238,9 +246,13 @@ int topology_to_devinfo(struct tp_system *sys, struct device_maps *maps, KfdDevi
>   				if (!iolink->valid)
>   					continue;
>   
> -				list_for_each_entry(node2, &sys->nodes, listm_system)
> -					if (node2->id == iolink->node_to_id && maps_get_dest_gpu(maps, node2->gpu_id) != 0)
> -						link_to_present_node = true;
> +				if (maps) {
> +					list_for_each_entry(node2, &sys->nodes, listm_system)
> +						if (node2->id == iolink->node_to_id && maps_get_dest_gpu(maps, node2->gpu_id) != 0)
> +							link_to_present_node = true;
> +				} else {
> +					link_to_present_node = true;
> +				}
>   
>   				if (!link_to_present_node)
>   					continue;
> @@ -386,6 +398,11 @@ int amdgpu_plugin_init(int stage)
>   	maps_init(&checkpoint_maps);
>   	maps_init(&restore_maps);
>   
> +	if (stage == CR_PLUGIN_STAGE__DUMP) {
> +		kfd_dump_complete = false;
> +		amdgpu_topology_dump_complete = false;
> +	}
> +
>   	if (stage == CR_PLUGIN_STAGE__RESTORE) {
>   		if (has_children(root_item)) {
>   			pr_info("Parallel restore disabled\n");
> @@ -1552,6 +1569,7 @@ int amdgpu_plugin_dump_file(int fd, int id)
>   	if (ret)
>   		goto exit;
>   
> +	kfd_dump_complete = true;
>   	if (!plugin_added_to_inventory) {
>   		ret = add_inventory_plugin(CR_PLUGIN_DESC.name);
>   		if (ret) {
> @@ -1908,6 +1926,60 @@ int amdgpu_plugin_restore_file(int id, bool *retry_needed)
>   
>   		pr_info("render node gpu_id = 0x%04x\n", rd->gpu_id);
>   
> +		if (list_empty(&restore_maps.cpu_maps) && list_empty(&restore_maps.gpu_maps)) {
> +			AmdgpuDevinfo *ad;
> +
> +			pr_info("No restore maps found, making them from topology file\n");
> +
> +			img_fp = open_img_file(IMG_AMDGPU_TOPOLOGY_FILE, false, &img_size, true);
> +			if (!img_fp) {
> +				pr_err("Failed to find either kfd or amdgpu src topology information\n");
> +				ret = -EINVAL;
> +				goto exit;
> +			}
> +
> +			buf = xmalloc(img_size);
> +			if (!buf) {
> +				pr_err("Failed to allocate memory\n");
> +				return -ENOMEM;
> +			}
> +
> +			ret = read_fp(img_fp, buf, img_size);
> +			if (ret) {
> +				pr_err("Unable to read from %s\n", IMG_AMDGPU_TOPOLOGY_FILE);
> +				ret = -EINVAL;
> +				goto exit;
> +			}
> +
> +			ad = amdgpu_devinfo__unpack(NULL, img_size, buf);
> +			if (rd == NULL) {
> +				pr_perror("Unable to parse the amdgpu topology message\n");
> +				fclose(img_fp);
> +				ret = -EINVAL;
> +				goto exit;
> +			}
> +			fclose(img_fp);
> +
> +			ret = devinfo_to_topology(ad->device_entries, ad->num_of_devices, &src_topology);
> +			if (ret) {
> +				pr_err("Failed to convert amdgpu device information to topology\n");
> +				ret = -EINVAL;
> +				goto exit;
> +			}
> +
> +			ret = topology_parse(&dest_topology, "Local");
> +			if (ret) {
> +				pr_err("Failed to parse local system topology\n");
> +				goto exit;
> +			}
> +
> +			ret = set_restore_gpu_maps(&src_topology, &dest_topology, &restore_maps);
> +			if (ret) {
> +				pr_err("Failed to map GPUs\n");
> +				goto exit;
> +			}
> +		}
> +
>   		target_gpu_id = maps_get_dest_gpu(&restore_maps, rd->gpu_id);
>   		if (!target_gpu_id) {
>   			fd = -ENODEV;
> diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plugin_drm.c
> index c1dfb2dd4..a4c650753 100644
> --- a/plugins/amdgpu/amdgpu_plugin_drm.c
> +++ b/plugins/amdgpu/amdgpu_plugin_drm.c
> @@ -467,11 +467,65 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, struct stat *drm)
>   		return -ENODEV;
>   	}
>   
> -	/* Get the GPU_ID of the DRM device */
> -	rd->gpu_id = maps_get_dest_gpu(&checkpoint_maps, tp_node->gpu_id);
> -	if (!rd->gpu_id) {
> -		pr_err("Failed to find valid gpu_id for the device = %d\n", rd->gpu_id);
> -		return -ENODEV;
> +	if (kfd_dump_complete) {
> +		/* Get the GPU_ID of the DRM device */
> +		rd->gpu_id = maps_get_dest_gpu(&checkpoint_maps, tp_node->gpu_id);
> +		if (!rd->gpu_id) {
> +			pr_err("Failed to find valid gpu_id for the device = %d\n", rd->gpu_id);
> +			return -ENODEV;
> +		}
> +	} else {
> +		rd->gpu_id = tp_node->gpu_id;
> +
> +		if (!amdgpu_topology_dump_complete) {
> +			AmdgpuDevinfo *ad = NULL;
> +			unsigned char *buf;
> +
> +			ad = xmalloc(sizeof(*ad));
> +			amdgpu_devinfo__init(ad);
> +
> +			ad->num_of_devices = src_topology.num_nodes;
> +
> +			ad->device_entries = xmalloc(sizeof(KfdDeviceEntry *) * ad->num_of_devices);
> +			if (!ad->device_entries) {
> +				pr_err("Failed to allocate device_entries\n");
> +				return -ENOMEM;
> +			}
> +
> +			for (int i = 0; i < ad->num_of_devices; i++) {
> +				KfdDeviceEntry *entry = xzalloc(sizeof(*entry));
> +
> +				if (!entry) {
> +					pr_err("Failed to allocate entry\n");
> +					return -ENOMEM;
> +				}
> +
> +				kfd_device_entry__init(entry);
> +
> +				ad->device_entries[i] = entry;
> +				ad->n_device_entries++;
> +			}
> +
> +			topology_to_devinfo(&src_topology, NULL, ad->device_entries);
> +
> +			len = amdgpu_devinfo__get_packed_size(ad);
> +
> +			buf = xmalloc(len);
> +			if (!buf) {
> +				pr_perror("Failed to allocate memory to store protobuf");
> +				return -ENOMEM;
> +			}
> +
> +			amdgpu_devinfo__pack(ad, buf);
> +
> +			ret = write_img_file(IMG_AMDGPU_TOPOLOGY_FILE, buf, len);
> +			if (ret) {
> +				pr_err("Failed to write image file %s\n", IMG_AMDGPU_TOPOLOGY_FILE);
> +				return -EINVAL;
> +			}
> +
> +			amdgpu_topology_dump_complete = true;
> +		}
>   	}
>   
>   	len = criu_render_node__get_packed_size(rd);
> diff --git a/plugins/amdgpu/amdgpu_plugin_util.h b/plugins/amdgpu/amdgpu_plugin_util.h
> index 69b98a31c..ccfe30b49 100644
> --- a/plugins/amdgpu/amdgpu_plugin_util.h
> +++ b/plugins/amdgpu/amdgpu_plugin_util.h
> @@ -2,6 +2,7 @@
>   #define __AMDGPU_PLUGIN_UTIL_H__
>   
>   #include <libdrm/amdgpu.h>
> +#include "criu-amdgpu.pb-c.h"
>   
>   #ifndef _GNU_SOURCE
>   #define _GNU_SOURCE 1
> @@ -59,6 +60,9 @@
>   /* Name of file having serialized data of DRM device buffer objects (BOs) */
>   #define IMG_DRM_PAGES_FILE "amdgpu-drm-pages-%d-%d-%04x.img"
>   
> +/* Name of file containing the source device topology (generated only if IMG_KFD_FILE is not)*/
> +#define IMG_AMDGPU_TOPOLOGY_FILE "amdgpu-topology.img"
> +
>   /* Helper macros to Checkpoint and Restore a ROCm file */
>   #define HSAKMT_SHM_PATH			"/dev/shm/hsakmt_shared_mem"
>   #define HSAKMT_SHM				"/hsakmt_shared_mem"
> @@ -115,6 +119,9 @@ extern bool kfd_vram_size_check;
>   extern bool kfd_numa_check;
>   extern bool kfd_capability_check;
>   
> +extern bool kfd_dump_complete;
> +extern bool amdgpu_topology_dump_complete;
> +
>   int read_fp(FILE *fp, void *buf, const size_t buf_len);
>   int write_fp(FILE *fp, const void *buf, const size_t buf_len);
>   int read_file(const char *file_path, void *buf, const size_t buf_len);
> @@ -142,4 +149,6 @@ int sdma_copy_bo(int shared_fd, uint64_t size, FILE *storage_fp,
>   
>   int serve_out_dmabuf_fd(int handle, int fd);
>   
> +int topology_to_devinfo(struct tp_system *sys, struct device_maps *maps, KfdDeviceEntry **deviceEntries);
> +
>   #endif		/* __AMDGPU_PLUGIN_UTIL_H__ */
> diff --git a/plugins/amdgpu/criu-amdgpu.proto b/plugins/amdgpu/criu-amdgpu.proto
> index 7682a8f21..6e44e22aa 100644
> --- a/plugins/amdgpu/criu-amdgpu.proto
> +++ b/plugins/amdgpu/criu-amdgpu.proto
> @@ -93,3 +93,8 @@ message criu_render_node {
>   message criu_dmabuf_node {
>   	required uint32 gem_handle = 1;
>   }
> +
> +message amdgpu_devinfo {
> +	required uint32 num_of_devices = 1;
> +	repeated kfd_device_entry device_entries = 2;
> +}
> \ No newline at end of file

