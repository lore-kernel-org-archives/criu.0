Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4414246782
	for <criu@lists.linux.dev>; Wed, 14 Jan 2026 21:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.128.42
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1768425917; cv=none; b=dwysZx7+SmwXCh5d7vj9R9UlOnoETG2lriJNZ06CsOMnaTRgSaSC3gSiqamC/NDjlTVtkydMlul7pMHfnXstxuCF9Cm60XJX5XPlkBRHwN4K49/38hZkVR9GrB00zc9RL6lKWVMjo1iEsPQhh4007GTgOoYSOjqWzV7iJVHQoMM=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1768425917; c=relaxed/simple;
	bh=rFssR9m6JmSEdLkwkhdloyBA1rXuH0CiSKtaJh/W87w=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=S+3alhott56XPRhsOvawhn6Vsso2+e+nmpDsJpYSLzXac8hEkf/klnSZyNp+pTvkKvDy8/cXbqJqdnEzwNCnnmlLn08KUUN0WUskdaXTntAVu972v4horeuwcFK07uRkomR4bkoApMcHhazBJ5qYN3/E4d/RBuQy1rqfznUPPW4=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com; spf=pass smtp.mailfrom=suse.com; dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.b=AgBp0PxP; arc=none smtp.client-ip=209.85.128.42
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.b="AgBp0PxP"
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-47ee07570deso2000285e9.1
        for <criu@lists.linux.dev>; Wed, 14 Jan 2026 13:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1768425914; x=1769030714; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to;
        bh=rFssR9m6JmSEdLkwkhdloyBA1rXuH0CiSKtaJh/W87w=;
        b=AgBp0PxPNNwXprCbq11dcL2rVyM3pjaSuL99izOUAcdo+7WuG623IDYxndJxcoM9PW
         uJsnoWJUsJHhHfqmRysQwi3WuxdEu/fOLnEC3f/7KwnsvIYNAkB4PXYjp7GnszZ9vu1C
         w9s2YDlob+B58IzjYb79CTm9XUUCD5QJU8OQRMHcqHbCkHvSzjoZZs6Y6pgs5A8qdomU
         UGwIhSksj0BAyDtvdpyJ4lD0aupA2WEK+0+B1XeEC8Cx4pO0PUhLHpRUivfTaDlSq26B
         iUljyxXn/v8bb5D/+hDtSrLkG2nPdy7RA5U4+l/X/WDgBc/Oi670mv22xgmi5p23alwl
         ZlZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1768425914; x=1769030714;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=rFssR9m6JmSEdLkwkhdloyBA1rXuH0CiSKtaJh/W87w=;
        b=fMV/SRXCmODm+qyVVxWbTk4SfYOR9bxYzYQegSoqxZMKnYNIdb+wjCM9/wm2eMUj5+
         bW4l5b3HWFKcRGGkUCNOeT5laR65mT9INh635qwQsZ0kK3AGzJn558o/QKl3fyrB3LtG
         hwIo9tuC0PIK4WKxMjhQdRvYOZU+pTRpWCHSzMwBZeppPCS1oJydbq5ZSQ7InN8P8jt7
         oryvK5F5RkB5VCJurtxMX1yJYVC93J8QxN45XxMxsGmcpA6QrFubryiQmqVSUZyLdKx9
         obtIF+HRgyppc2fVErsxZqGGtG9mRbCGI5tY4qDmZrWua+9Vz65UjhtcTqPop9HqLSja
         m6Bw==
X-Forwarded-Encrypted: i=1; AJvYcCXAeGPbwnR1bHoU6NDl6CV9NMq0aSfKW/eXWCMAF/Yy+tG4/hSmDElwraN2TZBkancaLpHh@lists.linux.dev
X-Gm-Message-State: AOJu0YxeLG6PLcHCud4fD9PIqd5UYxZoaOkLQt1K/hPl4DeUT1Ssb1XF
	zC/lZV2Ctnm2K0Bic4BSlkKjfa1T/sSUXhkZAub0O6kAudoY2O8aZm0nh0ZyhbH73gg=
X-Gm-Gg: AY/fxX7bMd6d52rstUZjGuyDhFBSc3BNIqSFlVMLOwBXfEyfRaZqTn9qY1Sn5OHgGEF
	cnD/qO2Km8MWHqM5ZEDHI7jt/Br2JQVy6O7KwSxVL0Yfy0+H65u2k8nQYDL/ng2Mao+qK2MICC0
	xTAGLQfcSQ4iJstjaVmcoHbNIiP/KtGm/sWV4RirEMMsz6KAulQNxrygr0W8gqxjayfH1EGMk1n
	4C33QYlq6hYusL+ZRLHBFs5F5slPfI8QTra28f2liv6kKqZxiMiMxRr6kaUL08Neke7Bz9DGGA0
	cCeb/izQUWh9gYYAAyT7lywrPSlGjlHT7MXoMEw/geNO4bpYvbac/IHTN06tlytzAJnWioZ1+wv
	+r1QCQh60xvM9sWswSNmfZE59/qDkdYz9nYkq6f+vgD55PdvdLlIwmotgfgIYdL3qG26SW1dgFT
	oqEw==
X-Received: by 2002:a05:600c:444a:b0:477:2f7c:314f with SMTP id 5b1f17b1804b1-47ee32fd1a9mr50887305e9.10.1768425914375;
        Wed, 14 Jan 2026 13:25:14 -0800 (PST)
Received: from blackbook2 ([84.19.86.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-47f428bc400sm10109435e9.7.2026.01.14.13.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 14 Jan 2026 13:25:13 -0800 (PST)
Date: Wed, 14 Jan 2026 22:25:11 +0100
From: Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>
To: Andrei Vagin <avagin@google.com>
Cc: Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Chen Ridong <chenridong@huawei.com>, 
	Christian Brauner <brauner@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Eric Biederman <ebiederm@xmission.com>, Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Subject: Re: [PATCH 2/3] exec: inherit HWCAPs from the parent process
Message-ID: <sp5yxpqi62ymfhjysggmuvxxcwsxtz5kthu64h6kr2poymesbd@3tjqlq7z372p>
References: <20260108050748.520792-1-avagin@google.com>
 <20260108050748.520792-3-avagin@google.com>
 <wfl47fj3l4xhffrwuqfn5pgtrrn3s64lxxodnz5forx7d4x443@spsi3sx33lnf>
 <CAEWA0a4s+Uhm405CnvNsE61ed5_xJ8PUZqL74zfeZnivw1BChA@mail.gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <CAEWA0a4s+Uhm405CnvNsE61ed5_xJ8PUZqL74zfeZnivw1BChA@mail.gmail.com>

On Mon, Jan 12, 2026 at 02:18:18PM -0800, Andrei Vagin <avagin@google.com> =
wrote:
> It is true for all existing arch-es. I can't imagine why we would want to
> define ELF_HWCAP{n+1} without having ELF_HWCAP{n}. If you think we need
> to handle this case, I can address it in the next version.
>=20
> It is just a small optimization to stop iterating after handling all
> entries. The code will work correctly even when HWCAP n+1 exists but n
> doesn't.

Indeed (I accidentally ignored the AT_VECTOR_SIZE condition), it turns
out no big deal then.
I like that it's not needlessly searched (and copied altogether).

> The inherit_hwcap function is only called if MMF_USER_HWCAP is set (auxv =
was
> modified via prctl). However, even if mm->saved_auxv hasn't been
> modified, it still contains valid values.

Hm, bprm_mm_init/mm_alloc/mm_init would tranfser the flag from
current, I'm still unclear whether it is necessary here. (It should make
no harm though.)

saved_auxv validity seems OK then.

One more thing came up to my mind -- synchronization between prctl'ing
and exec'ing threads (I see de_thread() is relatively late after
bprm__mm_init()).

Thanks,
Michal
