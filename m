Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD8635BDC9
	for <criu@lists.linux.dev>; Wed, 19 Nov 2025 13:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.45
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1763557794; cv=none; b=ZX5ZzXoYE64bxUVHlZJ1k/bgZBTGhacgSsNLxYTB0QgN2Blm6irMrffzgxriakHVBFF5R1wfYmHUBVBPZCpd44we6aKtc8jHwV4hEuW169+7ah0rsuLbKMFDEoryC9Vj1/wD9OxIFUeu3ZKj/fRqxJX3yr+5awgg7hvpn7dCXCg=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1763557794; c=relaxed/simple;
	bh=EaG85vAHTdWVSeElmg7dqvvzxpKeNrWU7qpyMrTnk2Q=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=XPWw9BPwa7ggqFpx/f7XRo07qfXhC6oi4Vl4OP0ABs75fJ6ECKSLW12p8Ls1Jv3+pFfe69IzQVlHGk2cbslOtQM5N4MaEPi9bAvjE2e4hEsPPZE5QqmZXMO09zd9H3z8cT5BivmXMFQcwKbMxGTTQ7A0y9DgNRsGQe6UXLAb1tg=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=TprWE4wj; arc=none smtp.client-ip=209.85.167.45
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="TprWE4wj"
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5957db5bdedso6306975e87.2
        for <criu@lists.linux.dev>; Wed, 19 Nov 2025 05:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1763557791; x=1764162591; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:mime-version:references
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to;
        bh=c8Xcv7L+0okxtsjikEPOcHfMR5tUDxOoJBYUzekVP4g=;
        b=TprWE4wjWevCqFC5ohNIQModGm6iQU5gbEcqoj9gW6CPQX8/1fE/MtRehDsfn+uMSq
         xBDNbddbuoi7eToGNTVqz2Ht6zXnCFKowcgB/m1Kvy1lvxTa2mLlpY3486OB6LsmC9if
         EZu3pFRL3h3U4y2HR8akmfLcuuj5nOGVqXmHqrwnGSpdTeIJc5eml2P1f2h6E8WcaIyk
         2DkhABPpxaVdWt7+Z9AS/Z8JHP9lwYt8XbMdL+xzh2XJZ3xJzzqs5bjKZz0k+WQ7jLm/
         jhlryJeQad85W+xU3tMbrssBbsPYtcOy6GSP8ytSJPnbWM0fMVdl3UGktfopBU8lvH1C
         PJdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1763557791; x=1764162591;
        h=user-agent:in-reply-to:content-disposition:mime-version:references
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=c8Xcv7L+0okxtsjikEPOcHfMR5tUDxOoJBYUzekVP4g=;
        b=sYO8jxeSD0jLlYHrTHJamSeZjiP1pKMsovY3JzFOMv25xbEwxJLQ+iqGU4pRy9ddtq
         /+YFLg+DlRtnDEVwVxoYHvkRn8aWQlPeENp62bzv8GOd4aTvy7mvyW5AKUAcaAELlxb7
         EXCC6IXTXj7+AgY89UfVmFW5042+TS4ySRYQDfaqAiGLt9zDNxVGKXQlQbf1zAIMvq/H
         rte9B9i6Gw6YCD8foKTybXXSeh/HUzP1v1YUvpKSKxkkJIadFBgDjsbadF8aypGO0mDp
         +x855w1EmfammGFHoulnHnc/Eo+wh6nc+hFcV2xFhT36/ZiyWl40fN2KkrWZIMzaAo/J
         kVcA==
X-Forwarded-Encrypted: i=1; AJvYcCULDJKZ92STNGtHa3xErnBKTRW4/nSVzk81sdwO3tkRM1yjvlEE+4fgR6YvXp4rakOZVsHa@lists.linux.dev
X-Gm-Message-State: AOJu0YwKLRGtpSGJYH2LTm/I10kzeo58RbCDYK03QtWj6L28OgwwPxe6
	LoRkeEsex7p6aNstrM6wxg7MEJTs+OsxIL/FX5D93LELZU4eB8KiWdM0
X-Gm-Gg: ASbGncskzUf1uKwPVssyC5cKIL3vZtlAW9zSV2+0CF1cDCgV06DZ1UFnyn1dulelA1r
	a7o9w6+d/9FuxdVpaPvXWfDHQNga+wymSq3LDHDhQh1OKNqfD+HskPpSMjpU2pSA+OS4liO1aBZ
	l+o/Y5PdNL2nTREObdm0Ga4JDtV5IOu29VgVnR4wCQ4nSlSiyg4GZPA606W/old6yLVIGR05yMs
	+wbff71TDBpb2nBBQxR4IRmngIdRF+P04uBYZZ5SdH26SI5YkXG2SL4u5D3k5rSxar25bxN+5ga
	unalEOz7UySXIICrSjZ7PqTzHupqG1hFBrv69v2SzR6wzdYjDx4pNVXpa8FtBrVlijj84PFwdW/
	P+7YZG3MHhHbxWJHtNr3apwPybvghRxAPHR4MfZmYI9HW0cwgnSt2cOEqR83qOH6GosROb48MDt
	7rApmWiaVL5EJzdW6TxLgDBF78
X-Google-Smtp-Source: AGHT+IHfrwK81dHP0yx9TSq7f7mym39HNGjUSxDJsPi5IK+SsnvtAFvMBaKAw1yCcIbphLLGGjp4Rw==
X-Received: by 2002:a05:6512:1252:b0:595:8350:5824 with SMTP id 2adb3069b0e04-5960382873bmr1039341e87.7.1763557790245;
        Wed, 19 Nov 2025 05:09:50 -0800 (PST)
Received: from grain.localdomain ([5.18.255.97])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-595803ac90dsm4722497e87.22.2025.11.19.05.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 19 Nov 2025 05:09:49 -0800 (PST)
Received: by grain.localdomain (Postfix, from userid 1000)
	id 3A2A35A0033; Wed, 19 Nov 2025 16:09:49 +0300 (MSK)
Date: Wed, 19 Nov 2025 16:09:49 +0300
From: Cyrill Gorcunov <gorcunov@gmail.com>
To: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Cc: Andrei Vagin <avagin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <Liam.Howlett@oracle.com>,
	Vlastimil Babka <vbabka@suse.cz>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, criu@lists.linux.dev
Subject: Re: [PATCH 0/2] make VM_SOFTDIRTY a sticky VMA flag
Message-ID: <aR3BndGWuzf8vnku@grain>
References: <cover.1763142412.git.lorenzo.stoakes@oracle.com>
 <CANaxB-yqsphFXvY0diEaHL+Bg4eJ+z_mqezxen9xVyoyL+4NMw@mail.gmail.com>
 <1c20ec44-0775-47e0-aabb-e1cf1f38ce94@lucifer.local>
 <CANaxB-zPuxtbpt7wcjDE1X5nv4yWp=JTq_MqWSfDce2gx-WKiA@mail.gmail.com>
 <f00a062a-8941-4cdb-975e-c13aad860168@lucifer.local>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f00a062a-8941-4cdb-975e-c13aad860168@lucifer.local>
User-Agent: Mutt/2.2.14 (2025-02-20)

On Mon, Nov 17, 2025 at 07:57:30PM +0000, Lorenzo Stoakes wrote:
...
> > I recall correctly that initially, merging vma-s with different
> > VM_SORTDIRTY bit values was not allowed. It was a bit surprising that
> > this behavior was changed by Cyrill in 34228d473efe.  Cyrill was an
> > active CRIU contributor at the time, so we can't even blame anyone for
> > breaking CRIU :).
> 
> Well I think Cyrill is in the right here :) the problem described there -
> that of hitting the max_map_count simply due to failed VM_SOFTDIRTY merges
> - is very serious and clearly highlights the issue that arises from not
> merging these - that is VMA fragmentation.

Hi guys! Happen to miss this thread due to high message traffic, thanks
for CC'ing me ;) Yeah, disability to merge VMAs due to softdirty bit has
been a serious issue, so better criu to dump more (redundant) memory
than apps got broken. As to this patch series, I think it is good, thanks
a huge Lorenzo!

Acked-by: Cyrill Gorcunov <gorcunov@gmail.com>
