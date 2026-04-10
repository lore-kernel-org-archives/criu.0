Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD5A3A453B
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 16:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775837046; cv=none; b=tpur/8dSqta0nvfn6jP4C5BhTn0yAK84LZAoVcJY2/1lzaOiBjv8LqGZ3F9SVQrHMNaR2UQYS+6RaZqiiRJiaAgJzpaibRowO4sdmA/s2eYsfukZXhlzzc0Si2FxzF8MklPpb7PJIIqKbnT7IK71URKvlNmkB4DepUiPWHoI4h0=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775837046; c=relaxed/simple;
	bh=vEy6TxTnmrNkUljyzjUbw4zvsQYxIEcL3kjZToqzjzw=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=t0PvgfNmgsvxj5kw5vaUECKOjW5kntwVRdqyRmk96dcgeO0g8S1uG/F6R7BaN8jtfrysKHUXG3hL8tXXDXxvmQYCPWoQHw+Vug83CXlJQy9L13LiHw+x3PC+sywczyccAALbBeQjtCuaPadIXOdyfezYLEwLG1JRX+4DTnTZSoQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=jK8CXU3v; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="jK8CXU3v"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=ZWZ3KhKGCeAiLjZSQNrFxAWlD4h478fYjHNlr02cx9Q=; b=jK8CXU3vObqM6cNYjg5XMwBwzH
	HDcCQRFDsVNtkrBw46lzIYjEdlB4s0gUNtkqtHO6r9KVbMK92sYArACKihoSxk1xy35UQ7Tm3t3VQ
	PFgCTM4wl4xtn4r01agZ9XnKXSg3ttXk/twE174ZqEAKBRo/vd9rC9KgUSq1FMbDVq7ppmT7x2sit
	89zDy/ZhvQpvqXFV17Kt5XLBpG4SJhojiUdge6RvG/DdJhrKhvYYU3OLwKF/dCxpyfY8yULwJszNs
	v0LeRPUZJroJvSKNse2tL8R1O6bk522G5S9zVzY9ax/Bvjjnr7PlLjR2gw9jzj3HJhqZKqspOhiMT
	SytUc7Vg==;
Received: from [90.240.106.137] (helo=[192.168.0.101])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1wBEKw-00ESn5-8p; Fri, 10 Apr 2026 18:04:02 +0200
Message-ID: <409eaf5b-1fe6-4195-93b8-7188026fa17b@igalia.com>
Date: Fri, 10 Apr 2026 17:04:01 +0100
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] Patches to allow amdgpu restore without kfd file.
To: "Francis, David" <David.Francis@amd.com>,
 "criu@lists.linux.dev" <criu@lists.linux.dev>
References: <20260410144509.738903-1-David.Francis@amd.com>
 <6774cb52-1090-40a8-b860-feb19d8dc1bf@igalia.com>
 <SA1PR12MB8144C2D74F85BD4C825B8F0AEF592@SA1PR12MB8144.namprd12.prod.outlook.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <SA1PR12MB8144C2D74F85BD4C825B8F0AEF592@SA1PR12MB8144.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 10/04/2026 16:46, Francis, David wrote:
> Haven't tested with having a BO created / mapped, but since that code should already be in from the dmabuf IPC work, it should work.
> 
> That's what I'm testing next.

I meant the first test case from 
https://cgit.freedesktop.org/~tursulin/intel-gpu-tools/commit/?h=amd-criu&id=24487611e08c753e73b3fc650ca85793bf053f4d 
ie. igt_subtest("open")?

Regards,

Tvrtko

> 
> David.
> 
> ________________________________________
> From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Sent: Friday, April 10, 2026 11:42 AM
> To: Francis, David; criu@lists.linux.dev
> Subject: Re: [PATCH 0/3] Patches to allow amdgpu restore without kfd file.
> 
> 
> 
> On 10/04/2026 15:45, David Francis wrote:
>> These patches allow processes that have renderD device files open
>> but not kfd device files to dump / restore.
> 
> The series allows the first/minimal test case from my IGT to pass?
> 
> Regards,
> 
> Tvrtko
> 
>>
>> Mostly a proof-of-concept / baseline for future work since there's
>> currently no way for such a process to dump / restore its queues.
>>
>> David Francis (3):
>>     plugin/amdgpu: Add plugin to inventory even if there are no vmas
>>     plugin/amdgpu: Add topology dump file
>>     plugins/amdgpu: Make next_fd without kfd
>>
>>    plugins/amdgpu/amdgpu_plugin.c      | 113 ++++++++++++++++++++++++++--
>>    plugins/amdgpu/amdgpu_plugin_drm.c  |  64 ++++++++++++++--
>>    plugins/amdgpu/amdgpu_plugin_util.h |   9 +++
>>    plugins/amdgpu/criu-amdgpu.proto    |   5 ++
>>    4 files changed, 180 insertions(+), 11 deletions(-)
>>
> 

