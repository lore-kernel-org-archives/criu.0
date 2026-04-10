Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211633D333C
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 15:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775835767; cv=none; b=YKOxhZsWmdlSZDQuFRoMwGelfCIsJndEkvOsGMGYuUmlYk/IMI6OJqc4ACMu1TGucRsaY0GcxFEJyEC0bebx7ugaJTPVVUXflPL2zFN/8waDbhsxov4cLrm+q7cXke8VQTPNzOzVKvjpZrHDRs7pI9lMByEDING5T9xhyH5nBVk=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775835767; c=relaxed/simple;
	bh=D5+xqD5YfXmb0BA5XulrpPKtT+kgihcu2jnfsiaxnAY=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=OyzkAjmsRHTanw/dKUGO20qnNqO4IKyndHe1ReFmKCWt6+6pZ3m7zqXCg0oJ/CvO7XMnzYo9TlFVgtPuv0y3Q+KDiXePL6h6v0HllaOLb0TBhKkFBMD1egvQ2VbZQStIpdLL0KrhYGScT6sEZALx8HnJbrG4zVxh2XGGJ18rqRg=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=C8VwmWms; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="C8VwmWms"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=mxwUny7nSz6Z+Y2E8vm/mx4Oti7gRYL1UoWr/NMyYWo=; b=C8VwmWmsN96qt7HttRp4X0AIxG
	MqO1HdFUW4FZcAsoG+tzQRh1eEm6Szgk3eUvutuq54lsQwdwOZScfCM/RKvy9Y2npGafEmKajyA1I
	fs1RgNAsOB8eoBUE17ouheIEuIf2XfoKGZdelFbQaS6mlhghV4UdxNN4ns+JfzhHf6r6acAv0Jn3n
	ZcHIHv5TVwwEuFIP8lxFHFXQZce+zp0+4MOtJuY4unY5wjolUhXNKxaDDpRi5wwZ6rJVEUwl2r/XS
	qEHXUHmi6Cnh5IkWEFf/8ZqT6+TP8gO1UP1+ZONhYmz9X2FpJ3wojc4XGZSX/vx2ckeCpLTI2s4c8
	tPs6BZjg==;
Received: from [90.240.106.137] (helo=[192.168.0.101])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1wBE0J-00ESI9-Ty; Fri, 10 Apr 2026 17:42:43 +0200
Message-ID: <6774cb52-1090-40a8-b860-feb19d8dc1bf@igalia.com>
Date: Fri, 10 Apr 2026 16:42:43 +0100
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] Patches to allow amdgpu restore without kfd file.
To: David Francis <David.Francis@amd.com>, criu@lists.linux.dev
References: <20260410144509.738903-1-David.Francis@amd.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20260410144509.738903-1-David.Francis@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10/04/2026 15:45, David Francis wrote:
> These patches allow processes that have renderD device files open
> but not kfd device files to dump / restore.

The series allows the first/minimal test case from my IGT to pass?

Regards,

Tvrtko

> 
> Mostly a proof-of-concept / baseline for future work since there's
> currently no way for such a process to dump / restore its queues.
> 
> David Francis (3):
>    plugin/amdgpu: Add plugin to inventory even if there are no vmas
>    plugin/amdgpu: Add topology dump file
>    plugins/amdgpu: Make next_fd without kfd
> 
>   plugins/amdgpu/amdgpu_plugin.c      | 113 ++++++++++++++++++++++++++--
>   plugins/amdgpu/amdgpu_plugin_drm.c  |  64 ++++++++++++++--
>   plugins/amdgpu/amdgpu_plugin_util.h |   9 +++
>   plugins/amdgpu/criu-amdgpu.proto    |   5 ++
>   4 files changed, 180 insertions(+), 11 deletions(-)
> 

