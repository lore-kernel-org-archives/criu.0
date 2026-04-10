Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7111C2FFDE3
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 08:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775809853; cv=none; b=P9R0Tjp17rMRzW8hOCJJlsNJbICa8lHjCPGGBljqABnxFGnOPQSJpFJn6z/LZOc5fDdmGk2wwVdmknwREkcWRjp1dvTXosksu5B2o2YCFK+siRkybFcz2y8XRpYSIeD1etcZ5USDz5vFQaCj8yDaDugEZHubXKIOvzblQnaPBTY=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775809853; c=relaxed/simple;
	bh=M9VY47jTY6PHfAD6sUq/7B9I9HYaOaGHFOQfJRYIEaE=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=HudW5K5acoTsznzwwdKxno1W73tRoqNEn70gX+YMZyWcyJRTAjLsWQ26yU1NuIC0F5i+UWd17Kfkpvm/D5Gwopm1TJj0VOPR8xSCn4/ZJkMoIWe5CsN1a7nTXdmUivCx0TB5lPqEoH/Hx+uWsUhX2OrwsAwpyNEJjpzNKAfmDUo=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=ar0FzqZu; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="ar0FzqZu"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=vXEKArwz7/jiO2DcmT8+NRdkyprF7pxg9ccDL5lzojg=; b=ar0FzqZuQzJAXOkPYNZ7X9BxJh
	hV0I4e5t4o5sp2lfjsxtu32Y6i3zkHCJ21vmUKvLpIDchEXofYuK0G+Lt6BTtaEffaZDIEX3ux1LD
	aMHqJE0SblvWMjAJjm0Hjw/4bnGFTr+TIzA12r4HFwm3Hb0qLyyNnKFC5yjKhQNXK2Za+liGIQ4St
	487RnknnfSZKNTei5RgiKQab4lnQutegf/XoBmgEzUjM9eiEY2W1U7uA6j/81NSBAfKWTm+PSyYDa
	ZP3neym1Y7HI/DmpL66W0pjjJT0c1AMBEDCQfAbOebzmR7nfZSv7ARHuPjfCejku9WkiPoBstXwCi
	cyQ45GQw==;
Received: from [90.240.106.137] (helo=[192.168.0.101])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1wB7GI-00EHuc-JW; Fri, 10 Apr 2026 10:30:46 +0200
Message-ID: <5e99e181-6e19-4b7d-8c10-a846ed4e74a3@igalia.com>
Date: Fri, 10 Apr 2026 09:30:45 +0100
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/25] Amdgpu plugin cleanups and fixes
To: Andrei Vagin <avagin@gmail.com>
Cc: "Francis, David" <David.Francis@amd.com>, criu@lists.linux.dev,
 Radostin Stoyanov <rstoyanov@fedoraproject.org>
References: <20260311095914.69184-1-tvrtko.ursulin@igalia.com>
 <57983c34-1d53-42b7-9ed3-5747b1def8a9@igalia.com>
 <SA1PR12MB814439D69EDF9B934E501FFAEF582@SA1PR12MB8144.namprd12.prod.outlook.com>
 <52b33c4d-6365-441d-ba4e-697ea7dd2917@igalia.com>
 <CANaxB-wLRq9D4B777xY21hJp2kV37QsY6TdHZ4Uwh5=6dZGpAg@mail.gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <CANaxB-wLRq9D4B777xY21hJp2kV37QsY6TdHZ4Uwh5=6dZGpAg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 10/04/2026 09:18, Andrei Vagin wrote:
> On Fri, Apr 10, 2026, 4:45 PM Tvrtko Ursulin <tvrtko.ursulin@igalia.com 
> <mailto:tvrtko.ursulin@igalia.com>> wrote:
> 
> 
>     On 09/04/2026 14:40, Francis, David wrote:
>      > Sorry for the delay
>      >
>      > These five more patches are
>      >
>      > Reviewed-By: David Francis <David.Francis@amd.com
>     <mailto:David.Francis@amd.com>>
> 
>     Thank you!
> 
>     Radostin, Andrey - are you happy to pull the series in and you okay to
>     pull the series from the mailing list or you would prefer I use a
>     modern
>     workload?
> 
> 
> I can pull it in from the mailing list. Can I ask you to rebase it on 
> the criu-dev branch and resend?

Thank you, however it will take some time because there are now a lot of 
conflicts due some fixes getting merged while my series was under 
review. Some even for fixing the same bugs, which is kind of 
disappointing but it is what it is I guess.

Regards,

Tvrtko

